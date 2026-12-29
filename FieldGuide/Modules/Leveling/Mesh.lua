-- Precise walking paths: the coarse search (Path.lua) finds the way from cell to cell, then the path is drawn again on the
-- polygons of the 3D navigation mesh along that way, and pulled tight like a string. Streets, doors, bridges and caves are
-- then followed as they are. The mesh is cut into blocks of 32 x 32 cells, unpacked when a path first needs them.
local ns = select(2, ...).Leveling.module
local floor, sqrt, abs, max, min, huge = math.floor, math.sqrt, math.abs, math.max, math.min, math.huge
local byte = string.byte

local Mesh = {}
ns.Mesh = Mesh

local CELL = ns.CELL
local Q = 4 / 15                    -- yards of a step of the mesh
-- Cost of a yard by kind of ground (the mesh's own classes): normal, road, slope, steep, rough, normal, water, normal
local WEIGHT = { [0] = 1, 0.8, 1.3, 2.5, 1.6, 1, 3, 1 }
local LIMIT = 50000                 -- polygons kept unpacked at most (about 25 MB); the oldest blocks are dropped
local SEARCH = 60000                -- polygons looked at in one search at most
local RINGS = { 1, 3, 8 }           -- cells around the coarse way the precise one may use, tried in turn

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

-- One block: vertices (X, Y, Z), polygons (first vertex PV, count NV; first neighbour PN, count NN; class FL;
-- middle CX, CY, CZ), neighbours NB (local index, or minus the index of a polygon of another block in EB / EL)
local function Decode(m, bk, tick)
    local nav = ns.NAV and ns.NAV[m]
    local s = ns.MESH and ns.MESH[m] and ns.MESH[m][bk]
    if not (nav and s) then return false end
    local raw = Unzip(s)
    if not raw then return false end
    local p = 1
    local function U()
        local v, f = 0, 1
        while true do
            local b = byte(raw, p)
            p = p + 1
            if b < 128 then return v + b * f end
            v, f = v + (b - 128) * f, f * 128
        end
    end
    local function Z()
        local v = U()
        if v % 2 == 0 then return v / 2 end
        return -(v + 1) / 2
    end
    local w = nav.w
    local bi, bj = floor(bk / w), bk % w
    local ox, oy = (bi * 32 + nav.i0) * CELL + nav.off, (bj * 32 + nav.j0) * CELL + nav.off
    local nv, np = U(), U()
    local X, Y, Zs = {}, {}, {}
    local x, y, z = 0, 0, 0
    for i = 1, nv do
        x, y, z = x + Z(), y + Z(), z + Z()
        X[i], Y[i], Zs[i] = ox + x * Q, oy + y * Q, z * Q - 2000
        if tick and i % 600 == 0 then tick() end
    end
    local NV, NN, FL = {}, {}, {}
    for i = 1, np do
        local h = byte(raw, p + i - 1)
        NV[i], NN[i] = floor(h / 16), h % 16
        FL[i] = byte(raw, p + np + i - 1)
    end
    p = p + 2 * np
    local PV, PN, IV, NB, CX, CY, CZ = {}, {}, {}, {}, {}, {}, {}
    local last, iv, nb = 0, 0, 0
    for i = 1, np do
        PV[i] = iv + 1
        local sx, sy, sz = 0, 0, 0
        for _ = 1, NV[i] do
            last = last + Z()
            iv = iv + 1
            IV[iv] = last + 1
            sx, sy, sz = sx + X[last + 1], sy + Y[last + 1], sz + Zs[last + 1]
        end
        CX[i], CY[i], CZ[i] = sx / NV[i], sy / NV[i], sz / NV[i]
        PN[i] = nb + 1
        for _ = 1, NN[i] do
            local v = U()
            nb = nb + 1
            if v == 0 then NB[nb] = -(U() + 1)
            else
                local d = v % 2 == 0 and v / 2 or -(v + 1) / 2
                NB[nb] = i + d
            end
        end
        if tick and i % 300 == 0 then tick() end
    end
    local ne = U()
    local EB, EL = {}, {}
    for e = 1, ne do
        local di, dj = Z(), Z()
        EB[e], EL[e] = (bi + di) * w + bj + dj, U() + 1
    end
    -- Polygons by cell (all the cells their outline covers): what stands under a point is found at once
    local cells = {}
    for i = 1, np do
        local s0 = PV[i]
        local x0, y0, x1, y1 = huge, huge, -huge, -huge
        for k = s0, s0 + NV[i] - 1 do
            local v = IV[k]
            x0, y0, x1, y1 = min(x0, X[v]), min(y0, Y[v]), max(x1, X[v]), max(y1, Y[v])
        end
        local I0, J0 = floor((x0 - nav.off) / CELL) - nav.i0, floor((y0 - nav.off) / CELL) - nav.j0
        local I1, J1 = floor((x1 - nav.off) / CELL) - nav.i0, floor((y1 - nav.off) / CELL) - nav.j0
        for a = I0, I1 do
            for c = J0, J1 do
                local key = a * 65536 + c
                local t = cells[key]
                if not t then t = {} cells[key] = t end
                t[#t + 1] = i
            end
        end
        if tick and i % 400 == 0 then tick() end
    end
    return { X = X, Y = Y, Z = Zs, NV = NV, NN = NN, FL = FL, PV = PV, PN = PN, IV = IV, NB = NB, CX = CX, CY = CY, CZ = CZ,
        EB = EB, EL = EL, n = np, m = m, bk = bk, cells = cells }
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
    used[b], kept = clock, kept + b.n
    -- Too many polygons kept: the blocks used longest ago go
    while kept > LIMIT do
        local old, at = nil, huge
        for o, t in pairs(used) do if t < at and o ~= b then old, at = o, t end end
        if not old then break end
        used[old], kept = nil, kept - old.n
        blocks[old.m][old.bk] = nil
    end
    return b
end

function Mesh.Has(m) return ns.MESH and ns.MESH[m] ~= nil end
function Mesh.Forget() blocks, used, kept = {}, {}, 0 end

------------------------------------------------------------------------
-- Geometry
------------------------------------------------------------------------
local function Inside(b, i, x, y)
    local s, n = b.PV[i], b.NV[i]
    local X, Y, IV = b.X, b.Y, b.IV
    local inside = false
    local j = IV[s + n - 1]
    for k = s, s + n - 1 do
        local v = IV[k]
        local xi, yi, xj, yj = X[v], Y[v], X[j], Y[j]
        if (yi > y) ~= (yj > y) and x < (xj - xi) * (y - yi) / (yj - yi) + xi then inside = not inside end
        j = v
    end
    return inside
end

-- Block of a cell (relative to the walking map)
local function BlockOf(nav, I, J)
    if I < 0 or J < 0 or J >= nav.w * 32 then return nil end
    return floor(I / 32) * nav.w + floor(J / 32)
end
local function CellOf(nav, x, y) return floor((x - nav.off) / CELL) - nav.i0, floor((y - nav.off) / CELL) - nav.j0 end

-- Height of a polygon at a point: its plane through three of its corners
local function ZAt(b, i, x, y)
    local s, X, Y, Zs, IV = b.PV[i], b.X, b.Y, b.Z, b.IV
    local a, c, d = IV[s], IV[s + 1], IV[s + 2]
    local ux, uy, uz = X[c] - X[a], Y[c] - Y[a], Zs[c] - Zs[a]
    local vx, vy, vz = X[d] - X[a], Y[d] - Y[a], Zs[d] - Zs[a]
    local nx, ny, nz = uy * vz - uz * vy, uz * vx - ux * vz, ux * vy - uy * vx
    if abs(nz) < 1e-6 then return b.CZ[i] end
    return Zs[a] - (nx * (x - X[a]) + ny * (y - Y[a])) / nz
end

-- Polygons whose outline covers a cell: fn(block, polygon) for each
-- cached: only the blocks already unpacked; false is returned when one is missing
local function Each(m, nav, I, J, fn, tick, cached)
    local key = I * 65536 + J
    local seen, whole = {}, true
    -- A polygon is kept in the block of its middle, at most 53 yards (4 cells) from any point of it
    for di = -4, 4, 4 do
        for dj = -4, 4, 4 do
            local bk = BlockOf(nav, I + di, J + dj)
            if bk and not seen[bk] then
                seen[bk] = true
                local b
                if cached then
                    b = blocks[m] and blocks[m][bk]
                    if b == nil and ns.MESH[m][bk] then whole = false end
                    b = b or nil
                else
                    b = Block(m, bk, tick)
                end
                local t = b and b.cells[key]
                if t then for _, i in ipairs(t) do fn(b, i) end end
            end
        end
    end
    return whole
end

-- The surfaces under a point: { { z, block, polygon, city }, ... } from the lowest. The mesh's class 5 is the ground of
-- buildings and towns; ground of another class lying under it is the hidden terrain below a town, never walked on.
local function Surfaces(m, nav, x, y, tick, cached)
    local I, J = CellOf(nav, x, y)
    local out = {}
    local whole = Each(m, nav, I, J, function(b, i)
        if Inside(b, i, x, y) then
            local z = ZAt(b, i, x, y)
            local dup = false
            for _, o in ipairs(out) do if abs(o[1] - z) < 1 then dup = true break end end
            if not dup then out[#out + 1] = { z, b, i, b.FL[i] % 8 == 5 } end
        end
    end, tick, cached)
    if not whole then return nil end
    table.sort(out, function(p, q) return p[1] < q[1] end)
    local top
    for _, o in ipairs(out) do if o[4] then top = o[1] end end
    if top then
        local kept = {}
        for _, o in ipairs(out) do if o[4] or o[1] > top + 2 then kept[#kept + 1] = o end end
        out = kept
    end
    return out
end
Mesh.Surfaces = function(m, x, y) local nav = ns.NAV and ns.NAV[m] return nav and Mesh.Has(m) and Surfaces(m, nav, x, y) or {} end

------------------------------------------------------------------------
-- The player's floor: the game gives no height, so the surface under the player is followed as they move
------------------------------------------------------------------------
local RISE, DROP, ZTOL = 4, 60, 10
local floorZ, floorX, floorY, floorM, floorAt

-- A first guess with nothing to follow: surfaces all close together, the lowest; indoors, the lowest; outdoors, the highest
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
        if not ns.Path.Busy("mesh") then
            local I, J = CellOf(nav, x, y)
            ns.Path.Job("mesh", function(tick)
                for di = -4, 4, 4 do for dj = -4, 4, 4 do local bk = BlockOf(nav, I + di, J + dj) if bk then Block(m, bk, tick) end end end
                return true
            end, function() end)
        end
        return
    end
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
    floorX, floorY, floorM, floorAt = x, y, m, GetTime and GetTime() or 0
end

-- The floor followed, when it was read close to that point
function Mesh.FloorAt(m, x, y)
    if floorZ and floorM == m and floorX and sqrt((x - floorX) ^ 2 + (y - floorY) ^ 2) < 12 then return floorZ end
    return nil
end

-- Polygons to start or end on: under the point, near the height z when it is known (all the surfaces otherwise);
-- with nothing under it, the nearest middles in the corridor
local function Ends(m, nav, x, y, z, ok, tick)
    local list = Surfaces(m, nav, x, y, tick)
    local out = {}
    if z then
        local best, gap = nil, huge
        for _, o in ipairs(list) do if abs(o[1] - z) < gap then best, gap = o, abs(o[1] - z) end end
        if best and gap < 12 then out[1] = { best[2], best[3] } end
    else
        for _, o in ipairs(list) do out[#out + 1] = { o[2], o[3] } end
    end
    if #out > 0 then return out end
    local I, J = CellOf(nav, x, y)
    local near, nb, ni = huge, nil, nil
    for a = -1, 1 do
        for c = -1, 1 do
            Each(m, nav, I + a, J + c, function(b, i)
                if ok(b, i) then
                    local d = sqrt((b.CX[i] - x) ^ 2 + (b.CY[i] - y) ^ 2) + (z and abs(b.CZ[i] - z) * 2 or 0)
                    if d < near then near, nb, ni = d, b, i end
                end
            end, tick)
        end
    end
    if nb then out[1] = { nb, ni } end
    return out
end

-- Opening between two polygons: the part of an edge of a lying along an edge of b, as left and right points for one
-- walking out of a (a's corners run round it one way or the other: its signed area tells which)
local function Portal(a, i, b, j)
    local Xa, Ya, Xb, Yb = a.X, a.Y, b.X, b.Y
    local sa, na, sb, nbn = a.PV[i], a.NV[i], b.PV[j], b.NV[j]
    local best, p0x, p0y, p1x, p1y = 0, nil, nil, nil, nil
    local area = 0
    for k = 0, na - 1 do
        local u, v = a.IV[sa + k], a.IV[sa + (k + 1) % na]
        area = area + Xa[u] * Ya[v] - Xa[v] * Ya[u]
        local ax, ay, ex, ey = Xa[u], Ya[u], Xa[v] - Xa[u], Ya[v] - Ya[u]
        local L = sqrt(ex * ex + ey * ey)
        if L > 0.01 then
            for l = 0, nbn - 1 do
                local u2, v2 = b.IV[sb + l], b.IV[sb + (l + 1) % nbn]
                local cx, cy, dx, dy = Xb[u2] - ax, Yb[u2] - ay, Xb[v2] - ax, Yb[v2] - ay
                if abs(ex * cy - ey * cx) / L < 0.2 and abs(ex * dy - ey * dx) / L < 0.2 then
                    local t1, t2 = (cx * ex + cy * ey) / (L * L), (dx * ex + dy * ey) / (L * L)
                    local lo, hi = max(0, min(t1, t2)), min(1, max(t1, t2))
                    if (hi - lo) * L > best then
                        best = (hi - lo) * L
                        p0x, p0y, p1x, p1y = ax + ex * lo, ay + ey * lo, ax + ex * hi, ay + ey * hi
                    end
                end
            end
        end
    end
    if not p0x then return nil end
    -- Corners counterclockwise: the inside lies left of each edge, so walking out the edge's end is on the left
    if area > 0 then return p1x, p1y, p0x, p0y end
    return p0x, p0y, p1x, p1y
end

-- String pulling through the openings (a, then pairs of left and right points, then b)
local function Cross(ax, ay, bx, by, cx, cy) return (bx - ax) * (cy - ay) - (by - ay) * (cx - ax) end
local function Funnel(L, R, n, tick)
    local pts = { L[1][1], L[1][2] }
    local ax, ay = L[1][1], L[1][2]
    local lx, ly, rx, ry = ax, ay, ax, ay
    local ai, li, ri = 1, 1, 1
    local i, guard = 2, 0
    while i <= n do
        guard = guard + 1
        -- Each restart walks back to the corner just found: more than this means openings that do not line up
        if guard > n * 60 + 1000 then return nil end
        if tick and guard % 500 == 0 then tick() end
        local plx, ply, prx, pry = L[i][1], L[i][2], R[i][1], R[i][2]
        local restart = false
        -- Right side: tightens when the new point is to the left of the right ray
        if Cross(ax, ay, rx, ry, prx, pry) >= 0 then
            if (ax == rx and ay == ry) or Cross(ax, ay, lx, ly, prx, pry) < 0 then
                rx, ry, ri = prx, pry, i
            else
                ax, ay, ai = lx, ly, li
                pts[#pts + 1], pts[#pts + 2] = ax, ay
                lx, ly, rx, ry, li, ri = ax, ay, ax, ay, ai, ai
                i, restart = ai + 1, true
            end
        end
        if not restart then
            if Cross(ax, ay, lx, ly, plx, ply) <= 0 then
                if (ax == lx and ay == ly) or Cross(ax, ay, rx, ry, plx, ply) > 0 then
                    lx, ly, li = plx, ply, i
                else
                    ax, ay, ai = rx, ry, ri
                    pts[#pts + 1], pts[#pts + 2] = ax, ay
                    lx, ly, rx, ry, li, ri = ax, ay, ax, ay, ai, ai
                    i, restart = ai + 1, true
                end
            end
        end
        if not restart then i = i + 1 end
    end
    if pts[#pts - 1] ~= L[n][1] or pts[#pts] ~= L[n][2] then pts[#pts + 1], pts[#pts + 2] = L[n][1], L[n][2] end
    return pts
end

------------------------------------------------------------------------
-- Search on the polygons, kept within the cells of the coarse way
------------------------------------------------------------------------
local KEY = 131072
local function Way(m, nav, x1, y1, z1, x2, y2, z2, corridor, tick)
    local function Allowed(b, i)
        local I, J = CellOf(nav, b.CX[i], b.CY[i])
        if corridor[I * 65536 + J] then return true end
        -- Large polygons (squares, fields) may cross the corridor with no corner in it: every cell under them counts
        local s = b.PV[i]
        local x0, y0, x1, y1 = huge, huge, -huge, -huge
        for k = s, s + b.NV[i] - 1 do
            local v = b.IV[k]
            local x, y = b.X[v], b.Y[v]
            x0, y0, x1, y1 = min(x0, x), min(y0, y), max(x1, x), max(y1, y)
        end
        local I0, J0 = CellOf(nav, x0, y0)
        local I1, J1 = CellOf(nav, x1, y1)
        if (I1 - I0 + 1) * (J1 - J0 + 1) > 400 then return true end
        for a = I0, I1 do
            for c = J0, J1 do if corridor[a * 65536 + c] then return true end end
        end
        return false
    end
    local starts = Ends(m, nav, x1, y1, z1, Allowed, tick)
    local goals = Ends(m, nav, x2, y2, z2, Allowed, tick)
    if #starts == 0 or #goals == 0 then return nil end
    local G, from, shut, poly, goal = {}, {}, {}, {}, {}
    for _, e in ipairs(goals) do local k = e[1].bk * KEY + e[2] goal[k], poly[k] = true, e end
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
    local H = 0.8 * 1.1
    for _, e in ipairs(starts) do
        local k = e[1].bk * KEY + e[2]
        G[k], poly[k] = 0, e
        Push(k, sqrt((e[1].CX[e[2]] - x2) ^ 2 + (e[1].CY[e[2]] - y2) ^ 2) * H)
    end
    local steps, found = 0, nil
    local allowed = {}
    while hn > 0 do
        local k = Pop()
        if not shut[k] then
            shut[k] = true
            if goal[k] then found = k break end
            steps = steps + 1
            if steps > SEARCH then return nil end
            if tick and steps % 150 == 0 then tick() end
            local b, i = poly[k][1], poly[k][2]
            local cx, cy, cz, g = b.CX[i], b.CY[i], b.CZ[i], G[k]
            local s = b.PN[i]
            for e = s, s + b.NN[i] - 1 do
                local v = b.NB[e]
                local nb2, j
                if v > 0 then nb2, j = b, v
                else
                    nb2, j = Block(m, b.EB[-v], tick), b.EL[-v]
                end
                if nb2 and j <= nb2.n then
                    local k2 = nb2.bk * KEY + j
                    if not shut[k2] then
                        local ok = allowed[k2]
                        if ok == nil then ok = goal[k2] or Allowed(nb2, j) allowed[k2] = ok end
                        if ok then
                            local dx, dy, dz = nb2.CX[j] - cx, nb2.CY[j] - cy, nb2.CZ[j] - cz
                            local c = WEIGHT[nb2.FL[j] % 8] or 1
                            local v2 = g + sqrt(dx * dx + dy * dy + dz * dz) * c
                            if v2 < (G[k2] or huge) then
                                G[k2], from[k2], poly[k2] = v2, k, { nb2, j }
                                Push(k2, v2 + sqrt((nb2.CX[j] - x2) ^ 2 + (nb2.CY[j] - y2) ^ 2) * H)
                            end
                        end
                    end
                end
            end
        end
    end
    if not found then return nil end
    -- Openings along the polygons, oriented left and right of the way
    local chain = {}
    local k = found
    while k do table.insert(chain, 1, k) k = from[k] end
    local L, R = { { x1, y1 } }, { { x1, y1 } }
    for c = 1, #chain - 1 do
        local a, b = poly[chain[c]], poly[chain[c + 1]]
        local lx, ly, rx, ry = Portal(a[1], a[2], b[1], b[2])
        if not lx then
            -- No common edge found: the middle of b, both sides
            lx, ly = b[1].CX[b[2]], b[1].CY[b[2]]
            rx, ry = lx, ly
        end
        L[#L + 1], R[#R + 1] = { lx, ly }, { rx, ry }
        if c % 200 == 0 and tick then tick() end
    end
    L[#L + 1], R[#R + 1] = { x2, y2 }, { x2, y2 }
    return Funnel(L, R, #L, tick)
end

-- Precise path along the coarse cells keys (Path.lua); nil when the mesh cannot give one (the coarse path is used then)
-- cell(k): I, J, height, x, y of a key
function Mesh.Path(m, keys, x1, y1, z1, x2, y2, z2, cell, tick)
    local nav = ns.NAV and ns.NAV[m]
    if not (nav and Mesh.Has(m)) or #keys == 0 then return nil end
    -- Pieces walked on foot: a lift or a link between two keys cuts the way
    local pieces, cur = {}, {}
    local lastI, lastJ
    for n, k in ipairs(keys) do
        local I, J, h, x, y = cell(k)
        if lastI and (abs(I - lastI) > 1 or abs(J - lastJ) > 1) then
            pieces[#pieces + 1] = cur
            cur = {}
        end
        cur[#cur + 1] = { I, J, h, k, x, y }
        lastI, lastJ = I, J
    end
    pieces[#pieces + 1] = cur
    local out = {}
    for p, piece in ipairs(pieces) do
        local first, last = piece[1], piece[#piece]
        local ax, ay, az, bx, by, bz
        -- The ends of the trip: on the height known for them, or any surface under them; a lift's ends: the cell's floor
        if p == 1 then ax, ay, az = x1, y1, z1 else ax, ay, az = first[5], first[6], first[3] end
        if p == #pieces then bx, by, bz = x2, y2, z2 else bx, by, bz = last[5], last[6], last[3] end
        if not ax or not bx then return nil end
        -- Near the coarse way first, then wider: the mesh may have to go round where the cells pass
        local pts
        for _, ring in ipairs(RINGS) do
            local corridor = {}
            for _, c in ipairs(piece) do
                for a = -ring, ring do
                    for b = -ring, ring do corridor[(c[1] + a) * 65536 + c[2] + b] = true end
                end
            end
            pts = Way(m, nav, ax, ay, az, bx, by, bz, corridor, tick)
            if pts then break end
        end
        if not pts then return nil end
        local s = #out > 0 and 3 or 1
        for i = s, #pts do out[#out + 1] = pts[i] end
    end
    return out
end
