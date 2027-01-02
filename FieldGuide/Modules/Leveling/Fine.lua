-- Precise walking paths: the coarse search (Path.lua) finds the way from cell to cell, then the path is drawn again on the
-- fine walking maps along that way (each floor of each cell cut in 32 x 32 squares of about 50 cm, a bit for each square
-- standing on that floor's ground), and pulled straight wherever the ground lets the player walk straight. Streets, doors,
-- bridges and caves are then followed as they are. The maps are packed by blocks of 32 x 32 cells, unpacked when needed.
local ns = select(2, ...).Leveling.module
local floor, sqrt, abs, max, min, huge = math.floor, math.sqrt, math.abs, math.max, math.min, math.huge
local byte, sub = string.byte, string.sub

local Mesh = {}
ns.Mesh = Mesh

local CELL = ns.CELL
local G = 32                        -- squares along a cell
local SQ = CELL / G                 -- yards of a square
local LIMIT = 300                   -- blocks kept unpacked at most (about 15 MB); the oldest go
local SEARCH = 120000               -- squares looked at in one search at most
local RINGS = { 1, 3, 8 }           -- cells around the coarse way the precise one may use, tried in turn
local HOP_RINGS, HOP_SEARCH = { 1, 2 }, 20000  -- the same between two cell points out of sight of each other
local GREED = 1.15                  -- weight of the straight distance: faster search, paths a little longer at most
-- Cost of a yard by kind of ground of the cell (as Path.lua): road, normal, slope, indoors, steep, water
local COST = { [1] = 0.6, 1.25, 1.7, 1.8, 3.2, 3.6 }
local TOWN, OPEN = 2, 1             -- kinds of a floor: town ground, all walkable

local Link, Ground = function(...) return ns.Path.Link(...) end, function(...) return ns.Path.Ground(...) end

------------------------------------------------------------------------
-- Blocks
------------------------------------------------------------------------
local blocks, used, kept, clock = {}, {}, 0, 0

local function Unzip(s)
    local E = C_EncodingUtil
    if not (E and E.DecompressString) then return nil end
    local method = Enum and Enum.CompressionMethod and Enum.CompressionMethod.Zlib or 0
    local ok, raw = pcall(E.DecompressString, s, method)
    return ok and raw or nil
end

-- One block: for each floor (key: cell * 8 + floor) its kind K, its height Z and, when not all walkable, its map M
local function Decode(m, bk, tick)
    local s = ns.FINE and ns.FINE[m] and ns.FINE[m][bk]
    if not s then return false end
    local raw = Unzip(s)
    if not raw then return false end
    local cnt, keys, n = {}, {}, 0
    for c = 0, 1023 do
        local k = byte(raw, c + 1)
        cnt[c] = k
        for _ = 1, k do n = n + 1 keys[n] = c end
    end
    local p = 1025
    local K, Z, M = {}, {}, {}
    local las, kinds = p, p + n
    local zp = p + 2 * n
    local bits = zp + 2 * n
    local z = 0
    for i = 1, n do
        local la, kind = byte(raw, las + i - 1), byte(raw, kinds + i - 1)
        local hi, lo = byte(raw, zp + 2 * i - 2, zp + 2 * i - 1)
        local d = hi * 256 + lo
        if d >= 32768 then d = d - 65536 end
        z = z + d
        local key = keys[i] * 8 + la
        K[key], Z[key] = kind, z / 4 - 2000
        if kind % 2 ~= OPEN then
            M[key] = sub(raw, bits, bits + 127)
            bits = bits + 128
        end
        if tick and i % 400 == 0 then tick() end
    end
    return { K = K, Z = Z, M = M, m = m, bk = bk }
end

local function Block(m, bk, tick)
    blocks[m] = blocks[m] or {}
    local b = blocks[m][bk]
    clock = clock + 1
    if b ~= nil then
        if b then used[b] = clock end
        return b or nil
    end
    b = Decode(m, bk, tick)
    blocks[m][bk] = b
    if not b then return nil end
    used[b], kept = clock, kept + 1
    while kept > LIMIT do
        local old, at = nil, huge
        for o, t in pairs(used) do if t < at and o ~= b then old, at = o, t end end
        if not old then break end
        used[old], kept = nil, kept - 1
        blocks[old.m][old.bk] = nil
    end
    return b
end

function Mesh.Has(m) return ns.FINE and ns.FINE[m] ~= nil and ns.NAV and ns.NAV[m] ~= nil end
function Mesh.Forget() blocks, used, kept = {}, {}, 0 end

------------------------------------------------------------------------
-- Squares
------------------------------------------------------------------------
-- Square of a point (counted from the walking map's corner) and its cell
local function SquareOf(nav, x, y)
    local FX, FY = floor((x - nav.off) / SQ) - nav.i0 * G, floor((y - nav.off) / SQ) - nav.j0 * G
    return FX, FY
end
local function Middle(nav, FX, FY) return (FX + nav.i0 * G + 0.5) * SQ + nav.off, (FY + nav.j0 * G + 0.5) * SQ + nav.off end

-- A floor of a cell: its block and key (nil when the cell is outside the map)
local function Node(m, nav, I, J, l, tick, cached)
    if I < 0 or J < 0 or J >= nav.w * 32 then return nil end
    local bk = floor(I / 32) * nav.w + floor(J / 32)
    local b
    if cached then
        b = blocks[m] and blocks[m][bk]
        if b == nil then return nil, true end
        b = b or nil
    else
        b = Block(m, bk, tick)
    end
    if not b then return nil end
    local key = ((I % 32) * 32 + J % 32) * 8 + l
    if not b.K[key] then return nil end
    return b, key
end

local function Bit(b, key, u, w)
    if b.K[key] % 2 == OPEN then return true end
    local map = b.M[key]
    local bit = u * G + w
    local v = byte(map, floor(bit / 8) + 1)
    return floor(v / 2 ^ (bit % 8)) % 2 == 1
end

-- Is a square walkable on a floor of its cell
local function Walkable(m, nav, FX, FY, l, tick)
    local I, J = floor(FX / G), floor(FY / G)
    local b, key = Node(m, nav, I, J, l, tick)
    if not b then return false end
    return Bit(b, key, FX - I * G, FY - J * G)
end

-- The floors under a point: { { z, I, J, floor, town }, ... } from the lowest. Ground of another kind lying under town
-- ground is the hidden terrain below a town, never walked on. cached: only blocks already unpacked (nil when one is missing)
local function Surfaces(m, nav, x, y, tick, cached)
    local FX, FY = SquareOf(nav, x, y)
    local I, J = floor(FX / G), floor(FY / G)
    local out = {}
    for l = 1, 7 do
        local b, key = Node(m, nav, I, J, l, tick, cached)
        if key == true then return nil end
        if b and Bit(b, key, FX - I * G, FY - J * G) then
            out[#out + 1] = { b.Z[key], I, J, l, floor(b.K[key] / TOWN) % 2 == 1 }
        end
    end
    table.sort(out, function(p, q) return p[1] < q[1] end)
    local top
    for _, o in ipairs(out) do if o[5] then top = o[1] end end
    if top then
        local keep = {}
        for _, o in ipairs(out) do if o[5] or o[1] > top + 2 then keep[#keep + 1] = o end end
        out = keep
    end
    return out
end
Mesh.Surfaces = function(m, x, y)
    local nav = ns.NAV and ns.NAV[m]
    return nav and Mesh.Has(m) and Surfaces(m, nav, x, y) or {}
end

-- Stepping from a square to the one beside it along an axis: the floor there (nil: no way)
local function Step(m, nav, FX, FY, l, du, dv, tick)
    local FX2, FY2 = FX + du, FY + dv
    local I, J = floor(FX / G), floor(FY / G)
    local I2, J2 = floor(FX2 / G), floor(FY2 / G)
    local l2 = l
    if I2 ~= I or J2 ~= J then
        l2 = Link(m, I, J, l, I2 - I, J2 - J)
        if not l2 or l2 == 0 then return nil end
    end
    if Walkable(m, nav, FX2, FY2, l2, tick) then return l2 end
    return nil
end

-- Walking straight between two points from a floor: square after square along the line (each square it crosses), from
-- cell to cell through their links. The floor reached, or nil
local function Sight(m, nav, x1, y1, l, x2, y2, tick)
    local FX, FY = SquareOf(nav, x1, y1)
    local TX, TY = SquareOf(nav, x2, y2)
    local ox, oy = nav.off + nav.i0 * G * SQ, nav.off + nav.j0 * G * SQ
    local px, py = (x1 - ox) / SQ, (y1 - oy) / SQ
    local dx, dy = (x2 - x1) / SQ, (y2 - y1) / SQ
    local su, sv = dx > 0 and 1 or -1, dy > 0 and 1 or -1
    local tdx, tdy = dx ~= 0 and abs(1 / dx) or huge, dy ~= 0 and abs(1 / dy) or huge
    local tx = dx ~= 0 and ((su > 0 and (FX + 1 - px) or (px - FX)) * tdx) or huge
    local ty = dy ~= 0 and ((sv > 0 and (FY + 1 - py) or (py - FY)) * tdy) or huge
    local guard = abs(TX - FX) + abs(TY - FY) + 2
    while (FX ~= TX or FY ~= TY) and guard > 0 do
        guard = guard - 1
        local l2
        if abs(tx - ty) < 1e-9 then
            -- Through a corner: both ways round must be open
            local a = Step(m, nav, FX, FY, l, su, 0, tick)
            local b = Step(m, nav, FX, FY, l, 0, sv, tick)
            if not (a and b) then return nil end
            l2 = Step(m, nav, FX + su, FY, a, 0, sv, tick)
            if not l2 then return nil end
            FX, FY, tx, ty = FX + su, FY + sv, tx + tdx, ty + tdy
        elseif tx < ty then
            l2 = Step(m, nav, FX, FY, l, su, 0, tick)
            if not l2 then return nil end
            FX, tx = FX + su, tx + tdx
        else
            l2 = Step(m, nav, FX, FY, l, 0, sv, tick)
            if not l2 then return nil end
            FY, ty = FY + sv, ty + tdy
        end
        l = l2
    end
    return l
end

------------------------------------------------------------------------
-- The player's floor: the game gives no height, so the floor under the player is followed as he moves
------------------------------------------------------------------------
local RISE, DROP, ZTOL = 4, 60, 10
local floorZ, floorX, floorY, floorM

-- A first guess with nothing to follow: floors all close together, the lowest; indoors, the lowest; outdoors, the highest
local function Seed(list)
    if #list == 0 then return nil end
    if list[#list][1] - list[1][1] <= ZTOL then return list[1][1] end
    if IsIndoors and IsIndoors() then return list[1][1] end
    return list[#list][1]
end

function Mesh.Track(m, x, y)
    local nav = ns.NAV and ns.NAV[m]
    if not (nav and Mesh.Has(m) and x and y) then return end
    local moved = floorX and floorM == m and sqrt((x - floorX) ^ 2 + (y - floorY) ^ 2) or huge
    if moved < 1 then return end
    -- Blocks are unpacked over several frames, never here
    local list = Surfaces(m, nav, x, y, nil, true)
    if not list then
        if not ns.Path.Busy("fine") then
            local FX, FY = SquareOf(nav, x, y)
            local I, J = floor(FX / G), floor(FY / G)
            ns.Path.Job("fine", function(tick) Node(m, nav, I, J, 1, tick) return true end, function() end)
        end
        return
    end
    if #list == 0 then return end
    if moved > 30 or not floorZ then
        floorZ = Seed(list)
    else
        local best, gap = nil, huge
        for _, o in ipairs(list) do
            local z = o[1]
            if z <= floorZ + RISE and z >= floorZ - DROP and abs(z - floorZ) < gap then best, gap = z, abs(z - floorZ) end
        end
        if best then floorZ = best end
    end
    floorX, floorY, floorM = x, y, m
end

-- The floor followed, when it was read close to that point
function Mesh.FloorAt(m, x, y)
    if floorZ and floorM == m and floorX and sqrt((x - floorX) ^ 2 + (y - floorY) ^ 2) < 12 then return floorZ end
    return nil
end

------------------------------------------------------------------------
-- Search on the squares, kept within the cells of the coarse way
------------------------------------------------------------------------
local function Key(FX, FY, l) return (FX * 131072 + FY) * 8 + l end

-- Squares to start or end on: under the point on the floor nearest the height z when it is known, all floors otherwise
-- (or the floor l given); with nothing walkable there, the nearest walkable square within 3 yards in the corridor
local function Ends(m, nav, x, y, z, l, ok, tick)
    local FX, FY = SquareOf(nav, x, y)
    local out = {}
    local list = Surfaces(m, nav, x, y, tick)
    if l then
        -- A floor given: that one, even under town ground
        if Walkable(m, nav, FX, FY, l, tick) then out[1] = { FX, FY, l } end
    elseif z then
        local best, gap = nil, huge
        for _, o in ipairs(list) do if abs(o[1] - z) < gap then best, gap = o, abs(o[1] - z) end end
        if best and gap < 12 then out[1] = { FX, FY, best[4] } end
    else
        for _, o in ipairs(list) do out[#out + 1] = { FX, FY, o[4] } end
    end
    if #out > 0 then return out end
    for r = 1, 6 do
        for du = -r, r do
            for dv = -r, r do
                if max(abs(du), abs(dv)) == r then
                    local I, J = floor((FX + du) / G), floor((FY + dv) / G)
                    if ok(I, J) then
                        for fl = 1, 7 do
                            if (not l or fl == l) and Walkable(m, nav, FX + du, FY + dv, fl, tick) then
                                local b, key = Node(m, nav, I, J, fl, tick)
                                if not z or abs(b.Z[key] - z) < 12 then out[#out + 1] = { FX + du, FY + dv, fl } end
                            end
                        end
                    end
                end
            end
        end
        if #out > 0 then return out end
    end
    return out
end

local DIRS = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } }
local function Way(m, nav, x1, y1, z1, l1, x2, y2, z2, l2, corridor, tick, limit)
    local function Allowed(I, J) return corridor[I * 65536 + J] end
    local starts = Ends(m, nav, x1, y1, z1, l1, Allowed, tick)
    local goals = Ends(m, nav, x2, y2, z2, l2, Allowed, tick)
    if #starts == 0 or #goals == 0 then return nil end
    local gx, gy = SquareOf(nav, x2, y2)
    local goal = {}
    for _, e in ipairs(goals) do goal[Key(e[1], e[2], e[3])] = true end
    local G_, from, shut, pos = {}, {}, {}, {}
    local hk, hf, hn = {}, {}, 0
    local function Push(k, f)
        hn = hn + 1
        local i = hn
        while i > 1 do
            local p = floor(i / 2)
            if hf[p] <= f then break end
            hk[i], hf[i] = hk[p], hf[p]
            i = p
        end
        hk[i], hf[i] = k, f
    end
    local function Pop()
        local k = hk[1]
        local lk, lf = hk[hn], hf[hn]
        hk[hn], hf[hn] = nil, nil
        hn = hn - 1
        if hn > 0 then
            local i = 1
            while true do
                local c = i * 2
                if c > hn then break end
                if c < hn and hf[c + 1] < hf[c] then c = c + 1 end
                if hf[c] >= lf then break end
                hk[i], hf[i] = hk[c], hf[c]
                i = c
            end
            hk[i], hf[i] = lk, lf
        end
        return k
    end
    local function H(FX, FY)
        local dx, dy = abs(FX - gx), abs(FY - gy)
        return (max(dx, dy) + 0.414 * min(dx, dy)) * SQ * GREED
    end
    for _, e in ipairs(starts) do
        local k = Key(e[1], e[2], e[3])
        G_[k], pos[k] = 0, e
        Push(k, H(e[1], e[2]))
    end
    -- Cost of a yard on a floor of a cell, kept for the search
    local costs = {}
    local function Cost(I, J, l)
        local ck = (I * 65536 + J) * 8 + l
        local c = costs[ck]
        if not c then c = COST[Ground(m, I, J, l) or 2] or 1.25 costs[ck] = c end
        return c
    end
    local steps, found = 0, nil
    while hn > 0 do
        local k = Pop()
        if not shut[k] then
            shut[k] = true
            if goal[k] then found = k break end
            steps = steps + 1
            if steps > (limit or SEARCH) then return nil end
            if tick and steps % 200 == 0 then tick() end
            local e = pos[k]
            local FX, FY, l = e[1], e[2], e[3]
            local g = G_[k]
            for d = 1, 8 do
                local du, dv = DIRS[d][1], DIRS[d][2]
                local FX2, FY2 = FX + du, FY + dv
                local I2, J2 = floor(FX2 / G), floor(FY2 / G)
                if Allowed(I2, J2) then
                    local l2
                    if d <= 4 then
                        l2 = Step(m, nav, FX, FY, l, du, dv, tick)
                    else
                        -- Diagonal: both squares beside must be open
                        local a = Step(m, nav, FX, FY, l, du, 0, tick)
                        local b = a and Step(m, nav, FX, FY, l, 0, dv, tick)
                        l2 = b and Step(m, nav, FX + du, FY, a, 0, dv, tick)
                    end
                    if l2 then
                        local k2 = Key(FX2, FY2, l2)
                        if not shut[k2] then
                            local v = g + (d <= 4 and SQ or SQ * 1.414) * Cost(I2, J2, l2)
                            if v < (G_[k2] or huge) then
                                G_[k2], from[k2], pos[k2] = v, k, { FX2, FY2, l2 }
                                Push(k2, v + H(FX2, FY2))
                            end
                        end
                    end
                end
            end
        end
    end
    if not found then return nil end
    -- Squares of the way, then pulled straight: from each point, as far along as the ground can be walked straight
    local chain = {}
    local k = found
    while k do table.insert(chain, 1, pos[k]) k = from[k] end
    local n = #chain
    local X, Y, L = {}, {}, {}
    for i = 1, n do X[i], Y[i] = Middle(nav, chain[i][1], chain[i][2]) L[i] = chain[i][3] end
    X[1], Y[1], X[n], Y[n] = x1, y1, x2, y2
    local pts, fls = { x1, y1 }, { L[1] }
    local i = 1
    while i < n do
        local j = i + 1
        local far = min(n, i + 400)
        for t = i + 2, far do
            if Sight(m, nav, X[i], Y[i], L[i], X[t], Y[t], tick) == L[t] then j = t
            elseif t > j + 40 then break end
        end
        pts[#pts + 1], pts[#pts + 2] = X[j], Y[j]
        fls[#fls + 1] = L[j]
        i = j
        if tick then tick() end
    end
    return pts, fls
end

-- A polyline with its nearly straight points taken out (Douglas-Peucker)
local function Simplify(pts, tol)
    local n = #pts / 2
    if n <= 2 then return pts end
    local keep = { [1] = true, [n] = true }
    local stack = { { 1, n } }
    while #stack > 0 do
        local s0 = table.remove(stack)
        local i, j = s0[1], s0[2]
        local ax, ay, bx, by = pts[2 * i - 1], pts[2 * i], pts[2 * j - 1], pts[2 * j]
        local dx, dy = bx - ax, by - ay
        local L = sqrt(dx * dx + dy * dy)
        local far, at = 0, nil
        for k = i + 1, j - 1 do
            local px, py = pts[2 * k - 1] - ax, pts[2 * k] - ay
            local d = L > 0.01 and abs(dx * py - dy * px) / L or sqrt(px * px + py * py)
            if d > far then far, at = d, k end
        end
        if at and far > tol then
            keep[at] = true
            stack[#stack + 1] = { i, at }
            stack[#stack + 1] = { at, j }
        end
    end
    local out = {}
    for k = 1, n do if keep[k] then out[#out + 1], out[#out + 2] = pts[2 * k - 1], pts[2 * k] end end
    return out
end

-- Precise path along the coarse cells keys (Path.lua); nil when the fine maps cannot give one (the coarse path is used)
-- cell(k): I, J, height, x, y of a key, true on a road, its floor
-- A road the coarse way followed out of the way (a side track beside the main road): where the way between two of its
-- points is much longer than the straight line, and that line keeps to the ground, the straight line is taken
local function Cut(m, nav, pts, tick)
    local n = #pts / 2
    if n < 4 then return pts end
    local fl, run = {}, { 0 }
    for i = 1, n do
        local list = Surfaces(m, nav, pts[2 * i - 1], pts[2 * i], tick)
        fl[i] = list and #list == 1 and list[1][4] or nil
        if i > 1 then run[i] = run[i - 1] + sqrt((pts[2 * i - 1] - pts[2 * i - 3]) ^ 2 + (pts[2 * i] - pts[2 * i - 2]) ^ 2) end
    end
    local out, i = { pts[1], pts[2] }, 1
    while i < n do
        local nxt = i + 1
        if fl[i] then
            local j = n
            while j > i + 1 and run[j] - run[i] > 500 do j = j - 1 end
            while j > i + 1 do
                local d = sqrt((pts[2 * j - 1] - pts[2 * i - 1]) ^ 2 + (pts[2 * j] - pts[2 * i]) ^ 2)
                if fl[j] and run[j] - run[i] > d * 1.3 + 15 and Sight(m, nav, pts[2 * i - 1], pts[2 * i], fl[i], pts[2 * j - 1], pts[2 * j], tick) == fl[j] then
                    nxt = j
                    break
                end
                j = j - 1
            end
        end
        out[#out + 1], out[#out + 2] = pts[2 * nxt - 1], pts[2 * nxt]
        i = nxt
    end
    return out
end

function Mesh.Path(m, keys, x1, y1, z1, x2, y2, z2, cell, tick)
    local nav = ns.NAV and ns.NAV[m]
    if not (nav and Mesh.Has(m)) or #keys == 0 then return nil end
    local E = {}
    for n, k in ipairs(keys) do
        local I, J, h, x, y, road, l = cell(k)
        E[n] = { I, J, h, k, x, y, road, l }
    end
    local n = #E
    -- Straight from a road point to the next one keeps to the ground (no house corner in a street)
    local function Clear(a, b) return Sight(m, nav, a[5], a[6], a[8], b[5], b[6], tick) == b[8] end
    -- Roads are followed as the coarse way found them (their cells' points lie on the road): three road cells in a row
    -- at least, on foot and in sight of each other
    local onroad = {}
    local i = 1
    while i <= n do
        if E[i][7] then
            local j = i
            while j < n and E[j + 1][7] and abs(E[j + 1][1] - E[j][1]) <= 1 and abs(E[j + 1][2] - E[j][2]) <= 1 and Clear(E[j], E[j + 1]) do j = j + 1 end
            if j - i >= 2 then for k = i, j do onroad[k] = i end end
            i = j + 1
        else
            i = i + 1
        end
    end
    local function Length(pts)
        local len = 0
        for k = 3, #pts, 2 do len = len + sqrt((pts[k] - pts[k - 2]) ^ 2 + (pts[k + 1] - pts[k - 1]) ^ 2) end
        return len
    end
    local out
    local function Build(roads)
        out = {}
        local onroad = roads and onroad or {}
        local function Add(pts)
            local s = #out > 0 and 3 or 1
            for k = s, #pts do out[#out + 1] = pts[k] end
        end
        -- Precise way between two points along some entries: from cell point to cell point in a straight line where the
        -- ground allows it, a search on the squares of the few cells around where it does not, then pulled straight
        local function Corridor(from, to, ring)
            local c = {}
            for q = max(1, from - 1), min(n, to + 1) do
                local e = E[q]
                for a = -ring, ring do for b = -ring, ring do c[(e[1] + a) * 65536 + e[2] + b] = true end end
            end
            return c
        end
        -- Point of an entry moved onto a walkable square of its floor when it is not on one
        local function Snap(e)
            local FX, FY = SquareOf(nav, e[5], e[6])
            if Walkable(m, nav, FX, FY, e[8], tick) then return e[5], e[6] end
            for r = 1, 10 do
                for du = -r, r do
                    for dv = -r, r do
                        if max(abs(du), abs(dv)) == r and floor((FX + du) / G) == e[1] and floor((FY + dv) / G) == e[2]
                            and Walkable(m, nav, FX + du, FY + dv, e[8], tick) then
                            return Middle(nav, FX + du, FY + dv)
                        end
                    end
                end
            end
            return nil
        end
        local function Free(ax, ay, az, al, bx, by, bz, bl, from, to)
            -- Hops: the start, the entries' points, the end
            -- (counted by hand: a floor not known is a nil, which # would not count)
            local hx, hy, hl, he, nh = { ax }, { ay }, { [1] = al }, { from }, 1
            for q = from, to do
                local x, y = Snap(E[q])
                if x then nh = nh + 1 hx[nh], hy[nh], hl[nh], he[nh] = x, y, E[q][8], q end
            end
            nh = nh + 1
            hx[nh], hy[nh], hl[nh], he[nh] = bx, by, bl, to
            -- A lift or a link between two entries: the way is cut there, each side walked on its own
            local X, Y, L, nx = { ax }, { ay }, { [1] = al }, 1
            local cz, cl = az, al
            local gaps = 0
            for h = 2, nh do
                local q0, q1 = he[h - 1], he[h]
                local jump = q0 and q1 and q1 > q0 and (abs(E[q1][1] - E[q0][1]) > 1 or abs(E[q1][2] - E[q0][2]) > 1)
                local x0, y0 = X[nx], Y[nx]
                if jump then
                    nx = nx + 1 X[nx], Y[nx], L[nx] = hx[h], hy[h], hl[h]
                    cl = hl[h]
                else
                    local ok = cl and Sight(m, nav, x0, y0, cl, hx[h], hy[h], tick)
                    if ok and (not hl[h] or ok == hl[h]) then
                        nx = nx + 1 X[nx], Y[nx], L[nx] = hx[h], hy[h], ok
                        cl = ok
                    else
                        local pts, fls
                        for _, ring in ipairs(HOP_RINGS) do
                            pts, fls = Way(m, nav, x0, y0, cl and nil or cz, cl, hx[h], hy[h], h == nh and bz or nil, hl[h],
                                Corridor(min(q0, q1), max(q0, q1), ring), tick, HOP_SEARCH)
                            if pts then break end
                        end
                        if pts then
                            for k = 2, #fls do nx = nx + 1 X[nx], Y[nx], L[nx] = pts[2 * k - 1], pts[2 * k], fls[k] end
                            L[1] = L[1] or fls[1]
                            cl = fls[#fls]
                        else
                            -- The squares do not join here (a stair or a ramp narrower than a square): straight on
                            nx = nx + 1 X[nx], Y[nx], L[nx] = hx[h], hy[h], hl[h]
                            cl = hl[h]
                            gaps = gaps + 1
                        end
                    end
                end
                if tick and h % 8 == 0 then tick() end
            end
            if gaps > 8 then return false end
            -- Pulled straight: from each point, as far along as the ground can be walked straight
            local n2 = nx
            local pts = { X[1], Y[1] }
            local i = 1
            while i < n2 do
                local j, miss = i + 1, 0
                for t = i + 2, min(n2, i + 40) do
                    local seen = L[i] and Sight(m, nav, X[i], Y[i], L[i], X[t], Y[t], tick)
                    if seen and (not L[t] or seen == L[t]) then j, miss = t, 0
                    else
                        miss = miss + 1
                        if miss > 6 then break end
                    end
                end
                pts[#pts + 1], pts[#pts + 2] = X[j], Y[j]
                i = j
            end
            Add(pts)
            return true
        end
        local px, py, pz, pl = x1, y1, z1, nil
        local first = 1
        local k = 1
        while k <= n do
            if onroad[k] then
                -- Up to the road on the fine map, then along it
                local j = k
                while j < n and onroad[j + 1] == onroad[k] do j = j + 1 end
                if sqrt((E[k][5] - px) ^ 2 + (E[k][6] - py) ^ 2) > 2 then
                    if not Free(px, py, pz, pl, E[k][5], E[k][6], nil, E[k][8], first, k - 1) then return nil end
                elseif #out == 0 then
                    Add({ px, py })
                end
                local road = {}
                for q = k, j do road[#road + 1], road[#road + 2] = E[q][5], E[q][6] end
                -- Simplified only where each straight piece still keeps to the ground
                local short = Simplify(road, 1.5)
                if #short < #road then
                    local q, ok = 1, true
                    for s = 3, #short, 2 do
                        -- Floor of the road point the piece starts from
                        while q <= j - k + 1 and (E[k + q - 1][5] ~= short[s - 2] or E[k + q - 1][6] ~= short[s - 1]) do q = q + 1 end
                        local fl = E[k + q - 1] and E[k + q - 1][8] or 1
                        if not Sight(m, nav, short[s - 2], short[s - 1], fl, short[s], short[s + 1], tick) then ok = false break end
                    end
                    if not ok then short = road end
                end
                Add(short)
                px, py, pz, pl = E[j][5], E[j][6], nil, E[j][8]
                first = j + 1
                k = j + 1
            else
                k = k + 1
            end
        end
        if sqrt((x2 - px) ^ 2 + (y2 - py) ^ 2) > 1 or #out == 0 then
            if not Free(px, py, pz, pl, x2, y2, z2, nil, first, n) then return nil end
        end
        return out
    end
    -- Along the roads, unless that is much longer than the way straight across
    local plain = Build(false)
    if not next(onroad) then return plain end
    local road = Build(true)
    if not road then return plain end
    if not plain or Length(road) <= Length(plain) * 1.25 + 30 then return Cut(m, nav, road, tick) end
    return plain
end
