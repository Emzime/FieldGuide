-- Walking paths on the baked ground of each continent: A* spread over several frames, then smoothed.
-- A cell is 16.7 yards wide and may hold several floors (caves, bridges, buildings).
local ns = select(2, ...).Leveling.module
local floor, sqrt, abs, huge, max, min = math.floor, math.sqrt, math.abs, math.huge, math.max, math.min
local byte = string.byte

local Path = {}
ns.Path = Path

local CELL = ns.CELL
-- Cost of a yard by kind of ground: road, normal, slope, indoors, steep, water. A road is taken as long as it is not twice
-- as long as the way through the fields: nothing stands on it, and creatures keep away from it
local COST = { [0] = 0.6, 1.25, 1.7, 1.8, 3.2, 3.6 }
local TIGHT = 1.35       -- ground with trees, rocks or the foot of a cliff on it
local HOSTILE = 8        -- a town of the other faction: only when there is no other way
local GREED = 1.12       -- weight of the straight distance: faster search, paths a few percent longer at most

local maps = {}
local function LoadMap(map)
    local m = maps[map]
    if m ~= nil then return m or nil end
    local nav = ns.NAV and ns.NAV[map]
    if not nav then maps[map] = false return nil end
    m = { nav = nav, i0 = nav.i0, j0 = nav.j0, w = nav.w, off = nav.off, blocks = {}, extra = {}, links = {} }
    for i = 1, #nav.links, 3 do
        local a, b, y = nav.links[i], nav.links[i + 1], nav.links[i + 2]
        m.links[a] = m.links[a] or {}
        m.links[b] = m.links[b] or {}
        table.insert(m.links[a], { b, y })
        table.insert(m.links[b], { a, y })
    end
    maps[map] = m
    return m
end

local function Block(m, bk)
    local b = m.blocks[bk]
    if b ~= nil then return b end
    local text = m.nav.blocks[bk]
    b = text and ns.Unpack(text) or false
    m.blocks[bk] = b
    if b and #b > 7168 then
        local ex = {}
        for p = 7169, #b - 9, 10 do
            local h, l, n = byte(b, p, p + 2)
            ex[(h * 256 + l) * 8 + n] = p + 3
        end
        m.extra[bk] = ex
    end
    return b
end

-- A floor of a cell: links (2), offset, ground + 1, height, true when things stand in the way, walkable quarters
-- (the cell cut in 4 x 4: bit 4 * i + j, i along the first axis)
local function Split(a, b, o, g, h, mh, ml)
    local q = (mh or 255) * 256 + (ml or 255)
    if g > 8 then return a, b, o, g - 8, h, true, q end
    return a, b, o, g, h, false, q
end
local function Floor(m, I, J, layer)
    if I < 0 or J < 0 or J >= m.w * 32 then return nil end
    local bk = floor(I / 32) * m.w + floor(J / 32)
    local b = m.blocks[bk]
    if b == nil then b = Block(m, bk) end
    if not b then return nil end
    local c = (I % 32) * 32 + J % 32
    if layer == 1 then
        local g = byte(b, 3073 + c)
        if g == 0 then return nil end
        return Split(byte(b, 1 + c), byte(b, 1025 + c), byte(b, 2049 + c), g, byte(b, 4097 + c), byte(b, 5121 + c), byte(b, 6145 + c))
    end
    local ex = m.extra[bk]
    local p = ex and ex[c * 8 + layer]
    if not p then return nil end
    return Split(byte(b, p, p + 6))
end

local function Key(m, I, J, l) return (I * m.w * 32 + J) * 8 + l end
local function Unkey(m, k)
    local l = k % 8
    k = (k - l) / 8
    local J = k % (m.w * 32)
    return (k - J) / (m.w * 32), J, l
end
local function Pos(m, I, J, off)
    local oy = off % 16
    return (I + m.i0 + ((off - oy) / 16 + 0.5) / 16) * CELL + m.off, (J + m.j0 + (oy + 0.5) / 16) * CELL + m.off
end
local function CellOf(m, x, y) return floor((x - m.off) / CELL) - m.i0, floor((y - m.off) / CELL) - m.j0 end

-- Cell of a world position, for the bonus table of Path.Search
function Path.CellKey(map, x, y)
    local m = LoadMap(map)
    if not m then return nil end
    local I, J = CellOf(m, x, y)
    return I * 65536 + J
end

-- Floors around a position, the nearest ring that has ground: { key, yards, z, ... }
local function Around(m, x, y, z, reach)
    local I, J = CellOf(m, x, y)
    local out, found = {}, nil
    for r = 0, reach do
        for a = -r, r do
            for b = -r, r do
                if abs(a) == r or abs(b) == r then
                    for l = 1, 7 do
                        local _, _, off, g, h = Floor(m, I + a, J + b, l)
                        if off then
                            local px, py = Pos(m, I + a, J + b, off)
                            local d = sqrt((px - x) ^ 2 + (py - y) ^ 2)
                            if z then d = d + abs(h * 8 - 300 - z) * 2 end
                            if g == 6 then d = d + 10 end
                            out[#out + 1] = { Key(m, I + a, J + b, l), d }
                            found = found or r
                        end
                    end
                end
            end
        end
        if found and r > found then break end
    end
    return out
end

------------------------------------------------------------------------
-- Creatures that attack on sight
------------------------------------------------------------------------
-- A yard walked within reach of a creature costs more: crossing the ground of one of the player's level is worth a detour of
-- about 120 yards, the time of a fight. Creatures add up, so a camp is walked around, and entered by its thin side when the
-- way ends in it. The reach is the game's own: 20 yards at the same level, one more or less for each level between them.
local FIGHT = 2.5        -- added to the cost of a yard at the player's level
local CROWD = 14         -- highest addition
local ROAM = 4           -- yards they walk around their place

local function Foes(m, map, level, side)
    local F = m.foes
    if not F then
        F = { at = {} }
        m.foes = F
        local text = ns.FOES and ns.FOES[map]
        local b = text and ns.Unpack(text)
        F.raw = b
        local p = 1
        while b and p < #b do
            local k1, k2, n1, n2 = byte(b, p, p + 3)
            local n = n1 * 256 + n2
            F.at[k1 * 256 + k2] = { p + 4, n }
            p = p + 4 + n * 4
        end
    end
    if F.level ~= level or F.side ~= side then F.level, F.side, F.cost, F.set, F.ready = level, side, {}, {}, {} end
    return F
end

-- Adds the creatures of a block to the cells around them. In one go: a search given up half way must not leave half a block
local function Stamp(m, F, bk)
    F.set[bk] = true
    local at = F.at[bk]
    if not at then return end
    local cost, w = F.cost, m.w
    local I0, J0 = floor(bk / w) * 32, bk % w * 32
    for p = at[1], at[1] + at[2] * 4 - 4, 4 do
        local c1, c2, lv, z = byte(F.raw, p, p + 3)
        local c = c1 * 256 + c2
        local sides = floor(c / 2048)
        if sides == 3 or sides == F.side then
            local gap = lv - F.level
            local reach = max(5, min(45, 20 + gap)) + ROAM
            local add = FIGHT * (gap >= 3 and 1.6 or gap <= -8 and 0.4 or 1) * (floor(c / 1024) % 2 == 1 and 2.5 or 1)
            c = c % 1024
            local ci, cj = I0 + floor(c / 32), J0 + c % 32
            local n = math.ceil(reach / CELL)
            for a = -n, n do
                for b = -n, n do
                    local d = sqrt(a * a + b * b) * CELL
                    if d <= reach then
                        local v = add * (d <= reach * 0.6 and 1 or 0.6)
                        for l = 1, 7 do
                            local e, _, _, _, h = Floor(m, ci + a, cj + b, l)
                            if e and (z == 0 or abs(h - z) <= 3) then
                                local k = Key(m, ci + a, cj + b, l)
                                cost[k] = min(CROWD, (cost[k] or 0) + v)
                            end
                            if not e and l > 1 then break end
                        end
                    end
                end
            end
        end
    end
end

-- Added cost of a yard on a floor of a cell
local function Danger(m, F, I, J, k)
    local bk = floor(I / 32) * m.w + floor(J / 32)
    if not F.ready[bk] then
        F.ready[bk] = true
        for a = -1, 1 do
            for b = -1, 1 do
                local n = bk + a * m.w + b
                if not F.set[n] then Stamp(m, F, n) end
            end
        end
    end
    return F.cost[k] or 0
end

------------------------------------------------------------------------
-- Search
------------------------------------------------------------------------
-- hostile: bit of the towns to keep away from (64 Alliance, 128 Horde). tick(): called often, may yield.
-- bonus: { [cell of Path.CellKey] = share of the cost } for cells worth passing by (herbs, ores)
-- The end is the floor of the cell where the goal stands. The cells next to it only serve when nothing leads there (somebody
-- behind a counter, a floor left out of the map), and they count for a walk of 400 yards more: the goal may be behind a wall seen from them.
local ASIDE = 400
function Path.Search(map, x1, y1, z1, x2, y2, hostile, tick, bonus, z2)
    local m = LoadMap(map)
    if not m then return nil end
    -- The player's own floor, followed on the mesh as he moves
    z1 = z1 or ns.Mesh and ns.Mesh.FloorAt(map, x1, y1)
    local S = ns.State
    local F = ns.Opt().avoid ~= false and S and S.level and Foes(m, map, S.level, S.side) or nil
    local goals, goalN = {}, 0
    z2 = z2 or ns.HEIGHTS and ns.HEIGHTS[map] and ns.HEIGHTS[map][floor(x2 + 0.5) * 65536 + floor(y2 + 0.5)]
    local I2, J2 = CellOf(m, x2, y2)
    for _, g in ipairs(Around(m, x2, y2, z2, 6)) do
        local I, J, l = Unkey(m, g[1])
        local _, _, _, _, h = Floor(m, I, J, l)
        local right = I == I2 and J == J2 and (not z2 or abs(h * 8 - 300 - z2) < 7)
        goals[g[1]], goalN = g[2] + (right and 0 or ASIDE + g[2] * 5), goalN + 1
    end
    if goalN == 0 then return nil end
    local G, from, shut = {}, {}, {}
    local hk, hf, hn = {}, {}, 0        -- heap: keys, scores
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
    local H = COST[0] * GREED
    for _, s in ipairs(Around(m, x1, y1, z1, 5)) do
        local g = s[2] * 1.5
        if g < (G[s[1]] or huge) then
            G[s[1]] = g
            Push(s[1], g + H * sqrt((x1 - x2) ^ 2 + (y1 - y2) ^ 2))
        end
    end
    local lo = hostile == 64 and 1 or 2
    local cx, cy, ck, cg
    local function Relax(I, J, l)
        local e, _, off, g, _, tight = Floor(m, I, J, l)
        if not e then return end
        local k = Key(m, I, J, l)
        if shut[k] then return end
        local x, y = Pos(m, I, J, off)
        local d = sqrt((x - cx) ^ 2 + (y - cy) ^ 2)
        local c = COST[g - 1] or 1
        if tight then c = c * TIGHT end
        if hostile and floor(e / 64) % 4 ~= 0 and (floor(e / 64) == lo or floor(e / 64) == 3) then c = c * HOSTILE end
        if bonus then c = c * (bonus[I * 65536 + J] or 1) end
        if F then c = c + Danger(m, F, I, J, k) end
        local v = cg + d * c
        if v < (G[k] or huge) then
            G[k], from[k] = v, ck
            Push(k, v + H * sqrt((x - x2) ^ 2 + (y - y2) ^ 2))
        end
    end
    local steps, last, stop, best = 0, nil, nil, huge
    while hn > 0 do
        -- Nothing left can beat the end found so far
        if hf[1] >= best then last = stop break end
        ck = Pop()
        if not shut[ck] then
            shut[ck] = true
            steps = steps + 1
            if steps % 60 == 0 and tick then tick() end
            if goals[ck] and G[ck] + goals[ck] < best then stop, best = ck, G[ck] + goals[ck] end
            local I, J, l = Unkey(m, ck)
            local a, b, off = Floor(m, I, J, l)
            cg = G[ck]
            cx, cy = Pos(m, I, J, off)
            local e0, e1, e2, e3 = a % 8, floor(a / 8) % 8, b % 8, floor(b / 8) % 8
            if e0 > 0 then Relax(I + 1, J, e0) end
            if e1 > 0 then Relax(I - 1, J, e1) end
            if e2 > 0 then Relax(I, J + 1, e2) end
            if e3 > 0 then Relax(I, J - 1, e3) end
            -- Corners: only when both ways round reach the same floor
            for di = 1, -1, -2 do
                local ei = di == 1 and e0 or e1
                if ei > 0 then
                    local _, b1 = Floor(m, I + di, J, ei)
                    for dj = 1, -1, -2 do
                        local ej = dj == 1 and e2 or e3
                        if ej > 0 and b1 then
                            local a2 = Floor(m, I, J + dj, ej)
                            local l1 = dj == 1 and b1 % 8 or floor(b1 / 8) % 8
                            local l2 = a2 and (di == 1 and a2 % 8 or floor(a2 / 8) % 8) or 0
                            if l1 > 0 and l1 == l2 then Relax(I + di, J + dj, l1) end
                        end
                    end
                end
            end
            for _, k in ipairs(m.links[ck] or {}) do
                local v = cg + k[2]
                if v < (G[k[1]] or huge) and not shut[k[1]] then
                    local I2, J2, l2 = Unkey(m, k[1])
                    local _, _, o2 = Floor(m, I2, J2, l2)
                    if o2 then
                        local x, y = Pos(m, I2, J2, o2)
                        G[k[1]], from[k[1]] = v, ck
                        Push(k[1], v + H * sqrt((x - x2) ^ 2 + (y - y2) ^ 2))
                    end
                end
            end
        end
    end
    last = last or stop
    if not last then return nil, steps end
    local keys = {}
    while last do
        table.insert(keys, last)
        last = from[last]
    end
    local n = #keys
    for i = 1, floor(n / 2) do keys[i], keys[n + 1 - i] = keys[n + 1 - i], keys[i] end
    -- Drawn again on the precise mesh along these cells when it can be
    if ns.Mesh then
        local pts = ns.Mesh.Path(map, keys, x1, y1, z1, x2, y2, z2, function(k)
            local I, J, l = Unkey(m, k)
            local _, _, off, g, h = Floor(m, I, J, l)
            local x, y = Pos(m, I, J, off)
            return I, J, h * 8 - 300, x, y, g == 1, l
        end, tick)
        if pts and #pts >= 4 then
            local len = 0
            for k = 3, #pts, 2 do len = len + sqrt((pts[k] - pts[k - 2]) ^ 2 + (pts[k + 1] - pts[k - 1]) ^ 2) end
            return { pts = pts, len = len, fine = true }, steps
        end
    end
    return Path.Smooth(m, keys, x1, y1, x2, y2, tick, F), steps
end

------------------------------------------------------------------------
-- Smoothing: straight lines wherever the ground lets the player walk straight
------------------------------------------------------------------------
-- Is a quarter of the cell walkable at a point of it
local function Open(m, q, I, J, x, y)
    local u = floor(((x - m.off) / CELL - I - m.i0) * 4)
    local v = floor(((y - m.off) / CELL - J - m.j0) * 4)
    u, v = min(3, max(0, u)), min(3, max(0, v))
    return floor(q / 2 ^ (u * 4 + v)) % 2 == 1
end

-- The next cell along an axis, through the links of the floor: its floor, or nil
local function Step(m, I, J, l, di, dj)
    local a, b = Floor(m, I, J, l)
    if not a then return nil end
    if di == 1 then return a % 8 elseif di == -1 then return floor(a / 8) % 8
    elseif dj == 1 then return b % 8 else return floor(b / 8) % 8 end
end

-- The floor reached from a floor of a cell by stepping to the next cell along an axis (0: no way), for Fine.lua
function Path.Link(map, I, J, l, di, dj)
    local m = LoadMap(map)
    if not m then return 0 end
    return Step(m, I, J, l, di, dj) or 0
end

-- Ground of a floor of a cell (1 road, 2 normal...), for Fine.lua
function Path.Ground(map, I, J, l)
    local m = LoadMap(map)
    local _, _, _, g = m and Floor(m, I, J, l)
    return g
end

-- Walking straight from a point to another: every yard and a half on walkable ground, from cell to cell through their
-- links. check(I, J, l) may refuse a cell entered on the way. Gives the cell, floor reached
local function Walk(m, x1, y1, I, J, l, x2, y2, check)
    local n = max(1, floor(sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2) / 1.5 + 1))
    for s = 1, n do
        local x, y = x1 + (x2 - x1) * s / n, y1 + (y2 - y1) * s / n
        local ni, nj = CellOf(m, x, y)
        while ni ~= I or nj ~= J do
            -- One side at a time; at a corner, the other way round when the first one is shut
            local di, dj = ni > I and 1 or ni < I and -1 or 0, nj > J and 1 or nj < J and -1 or 0
            local l2 = di ~= 0 and Step(m, I, J, l, di, 0) or 0
            if l2 > 0 then I = I + di
            else
                l2 = dj ~= 0 and Step(m, I, J, l, 0, dj) or 0
                if l2 == 0 then return nil end
                J = J + dj
            end
            l = l2
            if check and not check(I, J, l) then return nil end
        end
        local _, _, _, _, _, _, q = Floor(m, I, J, l)
        if not q or not Open(m, q, I, J, x, y) then return nil end
    end
    return I, J, l
end

local function Straight(m, c, d, worst, F, foe, rough)
    local I, J, l = Walk(m, c.x, c.y, c[1], c[2], c[3], d.x, d.y, function(I, J, l)
        local e, _, _, g, _, tight = Floor(m, I, J, l)
        -- No short cut through trees and rocks
        if not e or (tight and not rough) or g > worst then return false end
        -- Not nearer to the enemies than the way it replaces
        if F and Danger(m, F, I, J, Key(m, I, J, l)) > foe + 0.1 then return false end
        return true
    end)
    return I == d[1] and J == d[2] and l == d[3]
end

-- Where to pass from a cell to the next one beside it: the middle of the walkable quarters on both sides of their border
-- nearest to the way from a point to the other
local function Door(m, c, d)
    local di, dj = d[1] - c[1], d[2] - c[2]
    if abs(di) + abs(dj) ~= 1 then return nil end
    local _, _, _, _, _, _, qa = Floor(m, c[1], c[2], c[3])
    local _, _, _, _, _, _, qb = Floor(m, d[1], d[2], d[3])
    if not (qa and qb) then return nil end
    local function Bit(q, u, v) return floor(q / 2 ^ (u * 4 + v)) % 2 == 1 end
    local best, bx, by = huge, nil, nil
    for t = 0, 3 do
        local ua, va, ub, vb
        if di ~= 0 then ua, ub, va, vb = di == 1 and 3 or 0, di == 1 and 0 or 3, t, t
        else va, vb, ua, ub = dj == 1 and 3 or 0, dj == 1 and 0 or 3, t, t end
        if Bit(qa, ua, va) and Bit(qb, ub, vb) then
            local x, y
            if di ~= 0 then
                x = (c[1] + m.i0 + (di == 1 and 1 or 0)) * CELL + m.off
                y = (c[2] + m.j0 + (t + 0.5) / 4) * CELL + m.off
            else
                y = (c[2] + m.j0 + (dj == 1 and 1 or 0)) * CELL + m.off
                x = (c[1] + m.i0 + (t + 0.5) / 4) * CELL + m.off
            end
            local v = sqrt((x - c.x) ^ 2 + (y - c.y) ^ 2) + sqrt((x - d.x) ^ 2 + (y - d.y) ^ 2)
            if v < best then best, bx, by = v, x, y end
        end
    end
    return bx, by
end

function Path.Smooth(m, keys, x1, y1, x2, y2, tick, F)
    local pts = { x1, y1 }
    local n, i = #keys, 1
    local cells = {}
    for k = 1, n do
        local I, J, l = Unkey(m, keys[k])
        local _, _, off, g, _, tight = Floor(m, I, J, l)
        local x, y = Pos(m, I, J, off)
        cells[k] = { I, J, l, g, off, F and Danger(m, F, I, J, keys[k]) or 0, tight, x = x, y = y }
    end
    while i <= n do
        local c = cells[i]
        if i > 1 or n == 1 then pts[#pts + 1], pts[#pts + 2] = c.x, c.y end
        if i == n then break end
        local to, worst, foe = i + 1, max(c[4], cells[i + 1][4]), max(c[6], cells[i + 1][6])
        for k = i + 2, min(n, i + 14) do
            worst, foe = max(worst, cells[k][4]), max(foe, cells[k][6])
            local d = cells[k]
            -- A road is followed as it is: no short cut through the fields next to it
            if worst > 1 and cells[k][4] == 1 and c[4] == 1 then break end
            if not Straight(m, c, d, worst, F, foe, false) then break end
            to = k
        end
        -- Next cell beside, and a wall or a house between their points: through the opening of their border
        if to == i + 1 then
            local d = cells[to]
            if not Walk(m, c.x, c.y, c[1], c[2], c[3], d.x, d.y) then
                local dx, dy = Door(m, c, d)
                if dx then pts[#pts + 1], pts[#pts + 2] = dx, dy
                elseif abs(d[1] - c[1]) == 1 and abs(d[2] - c[2]) == 1 then
                    -- Corner: by the cell the step goes round
                    local l2 = Step(m, c[1], c[2], c[3], d[1] - c[1], 0)
                    local I2, J2 = d[1], c[2]
                    if not l2 or l2 == 0 then l2, I2, J2 = Step(m, c[1], c[2], c[3], 0, d[2] - c[2]), c[1], d[2] end
                    local _, _, o2 = l2 and l2 > 0 and Floor(m, I2, J2, l2)
                    if o2 then
                        local x, y = Pos(m, I2, J2, o2)
                        local mid = { I2, J2, l2, x = x, y = y }
                        local ax, ay = Door(m, c, mid)
                        local bx, by = Door(m, mid, d)
                        if ax then pts[#pts + 1], pts[#pts + 2] = ax, ay end
                        if bx then pts[#pts + 1], pts[#pts + 2] = bx, by end
                    end
                end
            end
        end
        i = to
        if tick then tick() end
    end
    pts[#pts + 1], pts[#pts + 2] = x2, y2
    -- No hook at the ends: the middle of the player's own cell may lie behind him
    if #pts >= 6 and sqrt((pts[5] - x1) ^ 2 + (pts[6] - y1) ^ 2) <= sqrt((pts[5] - pts[3]) ^ 2 + (pts[6] - pts[4]) ^ 2) + 8 then
        table.remove(pts, 3) table.remove(pts, 3)
    end
    local e = #pts
    if e >= 6 and sqrt((pts[e - 5] - x2) ^ 2 + (pts[e - 4] - y2) ^ 2) <= sqrt((pts[e - 5] - pts[e - 3]) ^ 2 + (pts[e - 4] - pts[e - 2]) ^ 2) + 8 then
        table.remove(pts, e - 2) table.remove(pts, e - 3)
    end
    local len = 0
    for k = 3, #pts, 2 do len = len + sqrt((pts[k] - pts[k - 2]) ^ 2 + (pts[k + 1] - pts[k - 1]) ^ 2) end
    return { pts = pts, len = len }
end

------------------------------------------------------------------------
-- Jobs: one search at a time, a few milliseconds per frame
------------------------------------------------------------------------
local BUDGET = 3          -- milliseconds per frame
local URGENT = 10         -- the same while the player has nothing to follow
local clock = debugprofilestop or function() return 0 end
local queue, frame = {}, nil

local function Run()
    -- The way to the present step first: the route is a longer work and can wait
    local at = 1
    while queue[at] and queue[at].name == "plan" and queue[at + 1] do at = at + 1 end
    local job = queue[at]
    if not job then frame:Hide() return end
    local t0 = clock()
    -- More per frame while the player waits: nothing to follow yet, or the way to a new step not drawn yet
    local waiting = ns.Guide and (job.name == "plan" and not ns.Guide.Step() or job.name == "path")
    local budget = waiting and URGENT or BUDGET
    job.tick = function() if clock() - t0 > budget then coroutine.yield() t0 = clock() end end
    job.co = job.co or coroutine.create(function() return job.fn(function() job.tick() end) end)
    local ok, res = coroutine.resume(job.co)
    if not ok then
        table.remove(queue, at)
        geterrorhandler()(res)
    elseif coroutine.status(job.co) == "dead" then
        table.remove(queue, at)
        job.done(res)
    end
end

-- fn(tick) runs over several frames, done(result) is called at the end; a new job of the same name replaces the old one
function Path.Job(name, fn, done)
    if not frame then
        frame = CreateFrame("Frame")
        frame:SetScript("OnUpdate", Run)
    end
    for i = #queue, 1, -1 do if queue[i].name == name then table.remove(queue, i) end end
    queue[#queue + 1] = { name = name, fn = fn, done = done }
    frame:Show()
end
function Path.Busy(name)
    for _, j in ipairs(queue) do if j.name == name then return true end end
    return false
end
