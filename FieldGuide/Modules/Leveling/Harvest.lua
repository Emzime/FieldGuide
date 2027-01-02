-- Herbs and ores on the way: the path bends towards the nodes the player can gather, within the detour he accepts
local ns = select(2, ...).Leveling.module
local core = ns.core
local State, Path = ns.State, ns.Path
local max, min, sqrt, abs, floor = math.max, math.min, math.sqrt, math.abs, math.floor
local HBD = LibStub("HereBeDragons-2.0")

local Harvest = { near = {} }
ns.Harvest = Harvest

local SIDE = 35            -- yards: a node this close to the path is "on the way"
local AWAY = 600           -- seconds before a node already passed is shown again

local passed = {}          -- [node] = time

-- Nodes of the learned professions that the present skill allows, in world yards: { m, x, y, r }
local list, listKey = {}, nil
function Harvest.Nodes()
    local herb, ore = core.FG:EffSkill("herb") or 0, core.FG:EffSkill("ore") or 0
    local key = herb .. ":" .. ore .. ":" .. (Harvest.version or 0)
    if key == listKey then return list end
    listKey, list = key, {}
    if herb + ore == 0 then return list end
    local function Take(r, points)
        for id, flat in pairs(points or {}) do
            for i = 1, #flat - 1, 2 do
                local wy, wx, m = HBD:GetWorldCoordinatesFromZone(flat[i], flat[i + 1], id)
                if wx and ns.HUBS_KNOWN[m] then list[#list + 1] = { m = m, x = wx, y = wy, r = r, key = m * 1e8 + floor(wx / 8) * 10000 + floor(wy / 8) } end
            end
        end
    end
    for _, r in ipairs(core.Data.Resources) do
        local skill = r.type == "herb" and herb or r.type == "ore" and ore or 0
        if skill > 0 and (r.req or 1) <= skill and not r.group and not r.inside then
            Take(r, core.Data.SPAWNS and core.Data.SPAWNS[r.key])
            Take(r, core.db.global.spawns[r.key])
        end
    end
    return list
end
-- A new node was recorded, a profession learned
function Harvest.Forget() Harvest.version = (Harvest.version or 0) + 1 end

local function Off(path, x, y)
    local p, best = path.pts, 1e9
    for i = 1, #p - 3, 2 do
        local dx, dy = p[i + 2] - p[i], p[i + 3] - p[i + 1]
        local n = dx * dx + dy * dy
        local t = n > 0 and max(0, min(1, ((x - p[i]) * dx + (y - p[i + 1]) * dy) / n)) or 0
        local d = (p[i] + dx * t - x) ^ 2 + (p[i + 1] + dy * t - y) ^ 2
        if d < best then best = d end
    end
    return sqrt(best)
end

-- Walking path, with harvest when it is worth it. Same parameters as Path.Search
function Harvest.Way(m, x1, y1, x2, y2, hostile, tick)
    local plain = Path.Search(m, x1, y1, nil, x2, y2, hostile, tick)
    local share = ns.Opt().detour or 0
    if not plain or not ns.Opt().harvest then return plain end
    -- Nodes in the strip between both ends
    local dx, dy = x2 - x1, y2 - y1
    local long = max(1, sqrt(dx * dx + dy * dy))
    local reach = max(80, min(350, long * share * 2))
    local strip, now, work = {}, GetTime(), 0
    for i, n in ipairs(Harvest.Nodes()) do
        if tick and (i % 1000 == 0 or work > 20) then work = 0 tick() end
        if n.m == m and not (passed[n.key] and now - passed[n.key] < AWAY) then
            local t = ((n.x - x1) * dx + (n.y - y1) * dy) / long
            local d = abs((n.x - x1) * dy - (n.y - y1) * dx) / long
            local ok = t > -40 and t < long + 40 and d < max(reach, 500)
            if ok and d >= reach then
                work = work + 1
                ok = Off(plain, n.x, n.y) < SIDE
            end
            if ok then strip[#strip + 1] = n end
        end
    end
    local best = plain
    if #strip > 0 and share > 0 and long > 120 then
        for _, pull in ipairs({ 0.45, 0.65 }) do
            local bonus = {}
            for _, n in ipairs(strip) do
                local k = Path.CellKey(m, n.x, n.y)
                for a = -1, 1 do
                    for b = -1, 1 do
                        local c = k + a * 65536 + b
                        bonus[c] = min(bonus[c] or 1, (a == 0 and b == 0) and pull or pull + 0.2)
                    end
                end
            end
            local p = Path.Search(m, x1, y1, nil, x2, y2, hostile, tick, bonus)
            if p and p.len <= plain.len * (1 + share) then best = p break end
        end
    end
    for _, n in ipairs(strip) do
        if Off(best, n.x, n.y) < SIDE then Harvest.near[#Harvest.near + 1] = n end
    end
    return best
end

-- Nodes in the area of a step where the player stays a while (the option allowing): within its radius and a bit more
local AREA = 70
function Harvest.Around(place)
    if not place or not ns.Opt().harvest then return end
    local r = max(AREA, (place.r or 0) + 40)
    local now, have = GetTime(), {}
    for _, n in ipairs(Harvest.near) do have[n.key] = true end
    for _, n in ipairs(Harvest.Nodes()) do
        if n.m == place.m and not have[n.key] and not (passed[n.key] and now - passed[n.key] < AWAY)
            and (n.x - place.x) ^ 2 + (n.y - place.y) ^ 2 < r * r then
            Harvest.near[#Harvest.near + 1] = n
        end
    end
end

-- Nodes the player has just walked by are taken off for a while
function Harvest.Pass()
    if #Harvest.near == 0 or not State.x then return end
    for i = #Harvest.near, 1, -1 do
        local n = Harvest.near[i]
        if n.m == State.pos.m and (n.x - State.x) ^ 2 + (n.y - State.y) ^ 2 < 225 then
            passed[n.key] = GetTime()
            table.remove(Harvest.near, i)
        end
    end
end

-- "Filon de cuivre x3, Pacifique x2", the most frequent first
function Harvest.Text()
    local n, names = {}, {}
    for _, v in ipairs(Harvest.near) do
        local name = core.Data:Name(v.r)
        if not n[name] then names[#names + 1] = name end
        n[name] = (n[name] or 0) + 1
    end
    if #names == 0 then return nil end
    table.sort(names, function(a, b) if n[a] ~= n[b] then return n[a] > n[b] end return a < b end)
    local t = {}
    for i = 1, min(3, #names) do t[i] = ("%s x%d"):format(names[i], n[names[i]]) end
    return table.concat(t, ", ") .. (#names > 3 and "..." or "")
end
ns.On("move", Harvest.Pass)
