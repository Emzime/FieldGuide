-- Walking paths on the baked ground of each continent: A* spread over several frames, then smoothed.
-- A cell is 16.7 yards wide and may hold several floors (caves, bridges, buildings).
local ns = select(2, ...).Leveling.module
local floor, sqrt, abs, huge, max, min = math.floor, math.sqrt, math.abs, math.huge, math.max, math.min
local byte = string.byte

local Path = {}
ns.Path = Path

local CELL = ns.CELL
-- Cost of a yard by kind of ground: road, normal, slope, indoors, steep, water
local COST = { [0] = 0.8, 1, 1.3, 1.8, 2.8, 3.2 }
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
    if b and #b > 5120 then
        local ex = {}
        for p = 5121, #b - 7, 8 do
            local h, l, n = byte(b, p, p + 2)
            ex[(h * 256 + l) * 8 + n] = p + 3
        end
        m.extra[bk] = ex
    end
    return b
end

-- Bytes of a floor of a cell: links (2), offset, ground + 1, height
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
        return byte(b, 1 + c), byte(b, 1025 + c), byte(b, 2049 + c), g, byte(b, 4097 + c)
    end
    local ex = m.extra[bk]
    local p = ex and ex[c * 8 + layer]
    if not p then return nil end
    return byte(b, p, p + 4)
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
-- Search
------------------------------------------------------------------------
-- hostile: bit of the towns to keep away from (64 Alliance, 128 Horde). tick(): called often, may yield.
-- bonus: { [cell of Path.CellKey] = share of the cost } for cells worth passing by (herbs, ores)
function Path.Search(map, x1, y1, z1, x2, y2, hostile, tick, bonus)
    local m = LoadMap(map)
    if not m then return nil end
    local goals, goalN = {}, 0
    for _, g in ipairs(Around(m, x2, y2, nil, 6)) do goals[g[1]], goalN = g[2], goalN + 1 end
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
    local H = 0.8 * GREED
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
        local e, _, off, g = Floor(m, I, J, l)
        if not e then return end
        local k = Key(m, I, J, l)
        if shut[k] then return end
        local x, y = Pos(m, I, J, off)
        local d = sqrt((x - cx) ^ 2 + (y - cy) ^ 2)
        local c = COST[g - 1] or 1
        if hostile and floor(e / 64) % 4 ~= 0 and (floor(e / 64) == lo or floor(e / 64) == 3) then c = c * HOSTILE end
        if bonus then c = c * (bonus[I * 65536 + J] or 1) end
        local v = cg + d * c
        if v < (G[k] or huge) then
            G[k], from[k] = v, ck
            Push(k, v + H * sqrt((x - x2) ^ 2 + (y - y2) ^ 2))
        end
    end
    local steps, last = 0, nil
    while hn > 0 do
        ck = Pop()
        if not shut[ck] then
            shut[ck] = true
            steps = steps + 1
            if steps % 60 == 0 and tick then tick() end
            if goals[ck] then last = ck break end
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
    if not last then return nil, steps end
    local keys = {}
    while last do
        table.insert(keys, last)
        last = from[last]
    end
    local n = #keys
    for i = 1, floor(n / 2) do keys[i], keys[n + 1 - i] = keys[n + 1 - i], keys[i] end
    return Path.Smooth(m, keys, x1, y1, x2, y2, tick), steps
end

------------------------------------------------------------------------
-- Smoothing: straight lines wherever the ground lets the player walk straight
------------------------------------------------------------------------
local function Straight(m, I, J, l, I2, J2, l2, worst)
    local di, dj = I2 - I, J2 - J
    local n = max(abs(di), abs(dj)) * 2
    local x, y = I + 0.5, J + 0.5
    for s = 1, n do
        local ni, nj = floor(x + di * s / n), floor(y + dj * s / n)
        -- One side at a time, through the links of the cells
        while ni ~= I or nj ~= J do
            local a, b = Floor(m, I, J, l)
            if not a then return false end
            if ni ~= I then
                l = ni > I and a % 8 or floor(a / 8) % 8
                I = ni > I and I + 1 or I - 1
            else
                l = nj > J and b % 8 or floor(b / 8) % 8
                J = nj > J and J + 1 or J - 1
            end
            if l == 0 then return false end
            local e, _, _, g = Floor(m, I, J, l)
            if not e or g > worst or e >= 64 and worst < 9 and g > worst then return false end
        end
    end
    return l == l2
end

function Path.Smooth(m, keys, x1, y1, x2, y2, tick)
    local pts = { x1, y1 }
    local n, i = #keys, 1
    local cells = {}
    for k = 1, n do
        local I, J, l = Unkey(m, keys[k])
        local _, _, off, g = Floor(m, I, J, l)
        cells[k] = { I, J, l, g, off }
    end
    while i <= n do
        local c = cells[i]
        local x, y = Pos(m, c[1], c[2], c[5])
        if i > 1 or n == 1 then pts[#pts + 1], pts[#pts + 2] = x, y end
        if i == n then break end
        local to, worst = i + 1, max(c[4], cells[i + 1][4])
        for k = i + 2, min(n, i + 14) do
            worst = max(worst, cells[k][4])
            local d = cells[k]
            -- A road is followed as it is: no short cut through the fields next to it
            if worst > 1 and cells[k][4] == 1 and c[4] == 1 then break end
            if not Straight(m, c[1], c[2], c[3], d[1], d[2], d[3], worst) then break end
            to = k
        end
        i = to
        if tick then tick() end
    end
    pts[#pts + 1], pts[#pts + 2] = x2, y2
    local len = 0
    for k = 3, #pts, 2 do len = len + sqrt((pts[k] - pts[k - 2]) ^ 2 + (pts[k + 1] - pts[k - 1]) ^ 2) end
    return { pts = pts, len = len }
end

------------------------------------------------------------------------
-- Jobs: one search at a time, a few milliseconds per frame
------------------------------------------------------------------------
local BUDGET = 3          -- milliseconds per frame
local clock = debugprofilestop or function() return 0 end
local queue, frame = {}, nil

local function Run()
    local job = queue[1]
    if not job then frame:Hide() return end
    local t0 = clock()
    job.tick = function() if clock() - t0 > BUDGET then coroutine.yield() t0 = clock() end end
    job.co = job.co or coroutine.create(function() return job.fn(function() job.tick() end) end)
    local ok, res = coroutine.resume(job.co)
    if not ok then
        table.remove(queue, 1)
        geterrorhandler()(res)
    elseif coroutine.status(job.co) == "dead" then
        table.remove(queue, 1)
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
