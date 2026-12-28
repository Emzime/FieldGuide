-- Guide inside the dungeons: what is left to do there (quests of the log, bosses), in which order, by which way
local ns = select(2, ...).Leveling.module
local core, L = ns.core, ns.L
local State, Quests, Locate = ns.State, ns.Quests, ns.Locate
local floor, max, min, sqrt, huge = math.floor, math.max, math.min, math.sqrt, math.huge

local Dungeon = { goals = {} }
ns.Dungeon = Dungeon

local MERGE, LINK, GAP = 3, 9, 90       -- yards: same point, ways that touch, longest hole joined between two pieces

local function Points(text)
    local t = {}
    for x, y, z in (text or ""):gmatch("(-?%d+),(-?%d+),(-?%d+)") do t[#t + 1] = { x = tonumber(x), y = tonumber(y), z = tonumber(z) } end
    return t
end
local function Far(a, b) return sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) end

------------------------------------------------------------------------
-- Network of the ways
------------------------------------------------------------------------
local function Network(text)
    local N = { p = {}, near = {}, lines = {} }
    local cells = {}
    local function Cell(x, y) return floor(x / LINK) * 100000 + floor(y / LINK) end
    local function Join(a, b)
        if a == b then return end
        local d = Far(N.p[a], N.p[b])
        N.near[a][b], N.near[b][a] = d, d
    end
    local function Around(x, y, reach, fn)
        for u = -1, 1 do
            for v = -1, 1 do
                for _, i in ipairs(cells[Cell(x + u * LINK, y + v * LINK)] or {}) do
                    if sqrt((N.p[i].x - x) ^ 2 + (N.p[i].y - y) ^ 2) <= reach then fn(i) end
                end
            end
        end
    end
    local function Node(x, y)
        local found
        Around(x, y, MERGE, function(i) found = found or i end)
        if found then return found end
        local i = #N.p + 1
        N.p[i], N.near[i] = { x = x, y = y }, {}
        local c = Cell(x, y)
        cells[c] = cells[c] or {}
        table.insert(cells[c], i)
        return i
    end
    for kind, list in text:gmatch("(%d):([^;]*)") do
        local last, line = nil, { main = kind == "1" }
        for x, y in list:gmatch("(-?%d+),(-?%d+)") do
            x, y = tonumber(x), tonumber(y)
            line[#line + 1], line[#line + 2] = x, y
            -- Long pieces are cut: other ways may join them on the way
            local from = last and N.p[last]
            local n = from and max(1, math.ceil(sqrt((x - from.x) ^ 2 + (y - from.y) ^ 2) / LINK)) or 1
            for k = 1, n do
                local i = from and Node(from.x + (x - from.x) * k / n, from.y + (y - from.y) * k / n) or Node(x, y)
                if last then Join(last, i) end
                last = i
            end
        end
        N.lines[#N.lines + 1] = line
    end
    for i, p in ipairs(N.p) do Around(p.x, p.y, LINK * 0.8, function(j) if j ~= i and not N.near[i][j] then Join(i, j) end end) end
    -- Pieces that touch nowhere are joined at their closest points
    while #N.p > 0 do
        local seen, todo = { [1] = true }, { 1 }
        while #todo > 0 do
            local i = table.remove(todo)
            for j in pairs(N.near[i]) do if not seen[j] then seen[j] = true todo[#todo + 1] = j end end
        end
        local a, b, best = nil, nil, GAP
        for i in ipairs(N.p) do
            if not seen[i] then
                for j in pairs(seen) do
                    local d = Far(N.p[i], N.p[j])
                    if d < best then a, b, best = i, j, d end
                end
            end
        end
        if not a then break end
        Join(a, b)
    end
    return N
end
Dungeon.Network = Network

local function Closest(N, p)
    local best, bd = nil, huge
    for i, n in ipairs(N.p) do local d = Far(n, p) if d < bd then best, bd = i, d end end
    return best, bd
end

-- Yards from a point to every node, and the way back
local function Spread(N, from)
    local start, off = Closest(N, from)
    if not start or off > 80 then return nil end          -- no way known around here
    local dist, prev, open, done = { [start] = off }, {}, { start }, {}
    while #open > 0 do
        local k = 1
        for i = 2, #open do if dist[open[i]] < dist[open[k]] then k = i end end
        local i = table.remove(open, k)
        if not done[i] then
            done[i] = true
            for j, d in pairs(N.near[i]) do
                if dist[i] + d < (dist[j] or huge) then
                    dist[j], prev[j] = dist[i] + d, i
                    open[#open + 1] = j
                end
            end
        end
    end
    return dist, prev
end

------------------------------------------------------------------------
-- Dungeon under way
------------------------------------------------------------------------
local loaded = {}
local function Load(id)
    if loaded[id] ~= nil then return loaded[id] or nil end
    local raw = ns.DUNGEONS[id]
    if not raw then loaded[id] = false return nil end
    local d = { id = id, approx = raw.approx, entrances = Points(raw.entrances), floor = Points(raw.floor), net = Network(raw.ways or ""),
        bosses = {}, rares = {}, quests = raw.quests, ends = raw.ends }
    for i, b in ipairs(raw.bosses) do d.bosses[i] = { npc = b[1], x = b[2], y = b[3], z = b[4], fights = b[5] } end
    for i, b in ipairs(raw.rares) do d.rares[i] = { npc = b[1], x = b[2], y = b[3], z = b[4] } end
    -- Bosses met by the player where the data have none, kept in FieldGuide's saved variables
    for fight, b in pairs(core.db.global.dungeonBosses[id] or {}) do
        d.bosses[#d.bosses + 1] = { npc = -fight, name = b.name, x = b.x, y = b.y, z = b.z, fights = { fight } }
    end
    local first = d.net.lines[1]
    if #d.entrances == 0 and first then d.entrances[1] = { x = first[1], y = first[2], z = 0 } end
    loaded[id] = d
    return d
end
Dungeon.Load = Load

local function FloorZ(d)
    return function(x, y, z)
        local best, bd = nil, 45 ^ 2
        for _, p in ipairs(d.floor) do
            local e = (p.x - x) ^ 2 + (p.y - y) ^ 2 + (z and (p.z - z) ^ 2 * 4 or 0)
            if e < bd then best, bd = p.z, e end
        end
        return best
    end
end

local function Ground(d)
    return function(x, y)
        for _, list in ipairs({ d.floor, d.net.p, d.entrances, d.bosses }) do
            for _, p in ipairs(list) do if (p.x - x) ^ 2 + (p.y - y) ^ 2 < 2000 then return true end end
        end
        return false
    end
end

function Dungeon.Enter(id)
    if Dungeon.now and Dungeon.now.id == id then return end
    local d = Load(id)
    Dungeon.now = d
    if not d then return end
    -- The same visit goes on after a disconnection or a run back from the graveyard
    local c = State.char
    local v = c.dungeon
    if not (v and v.id == id and time() - v.at < 2700) then v = { id = id, dead = {} } c.dungeon = v end
    v.at = time()
    Dungeon.dead = v.dead
    Dungeon.pos = nil
    Dungeon.last = d.entrances[1]
    if v.x then Dungeon.last = { x = v.x, y = v.y, z = v.z } end
    Dungeon.name = GetInstanceInfo and GetInstanceInfo() or ""
    Dungeon.Track()
    ns.Fire("dungeon", true)
end
function Dungeon.Leave()
    if not Dungeon.now then return end
    Dungeon.now, Dungeon.goal, Dungeon.path = nil, nil, nil
    Dungeon.goals = {}
    Locate.Stop()
    ns.Fire("dungeon", false)
end
function Dungeon.Track()
    local d = Dungeon.now
    if not d then return end
    if ns.Opt().dungeonPos and #d.entrances > 0 then
        local places = {}
        if Dungeon.last then places[1] = Dungeon.last end
        for _, e in ipairs(d.entrances) do places[#places + 1] = e end
        Locate.Start(places, FloorZ(d), not d.approx and Ground(d) or nil)
    else
        Locate.Stop()
    end
end

function Dungeon.BossName(b) return b.name or Quests.Npc(b.npc) end

-- A fight won: the boss is done, and the player is known to stand there
function Dungeon.Won(fight, name)
    local d = Dungeon.now
    if not d then return end
    local known
    for _, b in ipairs(d.bosses) do for _, f in ipairs(b.fights) do known = known or f == fight end end
    if not known and type(name) == "string" and not core.IsSecret(name) and Locate.at and GetTime() - Locate.at < 180 then
        -- The measure pauses in combat: the last place is the one just before the pull
        local b = { name = name, x = floor(Locate.x), y = floor(Locate.y), z = floor(Locate.z) }
        local all = core.db.global.dungeonBosses
        all[d.id] = all[d.id] or {}
        all[d.id][fight] = b
        d.bosses[#d.bosses + 1] = { npc = -fight, name = name, x = b.x, y = b.y, z = b.z, fights = { fight } }
    end
    for _, b in ipairs(d.bosses) do
        for _, f in ipairs(b.fights) do
            if f == fight then
                Dungeon.dead[b.npc] = true
                Dungeon.last = { x = b.x, y = b.y, z = b.z }
                State.char.dungeon.x, State.char.dungeon.y, State.char.dungeon.z = b.x, b.y, b.z
            end
        end
    end
    Dungeon.Update()
end
function Dungeon.Toggle(npc)
    if not Dungeon.dead then return end
    Dungeon.dead[npc] = not Dungeon.dead[npc] or nil
    Dungeon.Update()
end

-- Where the player is: measured lately, else the last place known
function Dungeon.Where()
    if Locate.at and GetTime() - Locate.at < 20 then
        local x, y, z = Locate.Here()
        return { x = x, y = y, z = z }, true
    end
    return Dungeon.last, false
end

-- Places kept with their nearest point of the ways
local function Spots(d, key, text)
    d.spots = d.spots or {}
    local t = d.spots[key]
    if not t then
        t = Points(text)
        for _, p in ipairs(t) do p.node, p.off = Closest(d.net, p) end
        d.spots[key] = t
    end
    return t
end

local function Goals(d)
    local out = {}
    for id, l in pairs(State.log) do
        local spots = d.quests[id]
        if l.complete then
            if d.ends[id] then out[#out + 1] = { kind = "turnin", title = l.title, text = L["To hand in here"], places = Spots(d, "e" .. id, d.ends[id]) } end
        elseif spots then
            for n, text in pairs(spots) do
                local o = l.live and l.live[n]
                if o and not o.finished then
                    out[#out + 1] = { kind = "objective", title = l.title, text = type(o.text) == "string" and not core.IsSecret(o.text) and o.text or nil, places = Spots(d, id .. ":" .. n, text) }
                end
            end
        end
    end
    for _, b in ipairs(d.bosses) do
        if not Dungeon.dead[b.npc] then out[#out + 1] = { kind = "boss", npc = b.npc, title = Dungeon.BossName(b), places = { b } } end
    end
    return out
end

local lastKey
function Dungeon.Update()
    local d = Dungeon.now
    if not d then return end
    local at, sure = Dungeon.Where()
    if sure then
        Dungeon.last = { x = at.x, y = at.y, z = at.z }
        local v = State.char.dungeon
        v.x, v.y, v.z, v.at = floor(at.x), floor(at.y), floor(at.z), time()
    end
    Dungeon.sure = sure
    local goals = Goals(d)
    Dungeon.goals = goals
    local dist, prev
    if at then dist, prev = Spread(d.net, at) end
    local best, bestD
    for _, g in ipairs(goals) do
        for _, p in ipairs(g.places) do
            local yards
            if dist then
                if not p.node then p.node, p.off = Closest(d.net, p) end
                local i, off = p.node, p.off
                -- Straight when it is close, by the ways otherwise
                yards = min(dist[i] and off < 60 and dist[i] + off or huge, Far(at, p) < 35 and Far(at, p) or huge)
                if yards < huge and not g.at or yards < (g.yards or huge) then g.at, g.yards, g.node = p, yards, i end
            elseif at then
                yards = Far(at, p)
                if yards < (g.yards or huge) then g.at, g.yards = p, yards end
            end
        end
        -- The goal under way is kept unless another one is clearly closer
        local key = g.kind .. (g.title or "") .. (g.text and g.kind == "objective" and "o" or "")
        g.key = key
        local score = (g.yards or huge) - (key == lastKey and 40 or 0)
        if g.at and (not bestD or score < bestD) then best, bestD = g, score end
    end
    -- Another wing of the same instance: not for this visit
    if best then for i = #goals, 1, -1 do if not goals[i].at or goals[i].yards > 3000 then table.remove(goals, i) end end end
    table.sort(goals, function(a, b)
        if (a == best) ~= (b == best) then return a == best end
        return (a.yards or huge) < (b.yards or huge)
    end)
    Dungeon.goal, Dungeon.path = best, nil
    lastKey = best and best.key
    if best and at then
        local p = {}
        if best.node and prev and best.yards > 35 then
            local i, back = best.node, {}
            while i do back[#back + 1] = i i = prev[i] end
            p[1], p[2] = at.x, at.y
            for k = #back, 1, -1 do p[#p + 1], p[#p + 2] = d.net.p[back[k]].x, d.net.p[back[k]].y end
        else
            p[1], p[2] = at.x, at.y
        end
        p[#p + 1], p[#p + 2] = best.at.x, best.at.y
        Dungeon.path = p
    end
    ns.Fire("dungeonmove")
end

-- What the player should know about the measure, nil when all is well
function Dungeon.Hint()
    if not ns.Opt().dungeonPos then return nil end
    if not Locate.Available() then return L["The game does not allow the position to be found here."] end
    if Locate.busy then return L["Another addon uses the game's marker: position not tracked."] end
    if Dungeon.sure then return nil end
    if Locate.Steep() then return L["Lower the camera towards the horizon to be located."] end
    return L["Looking for your position: stand still, camera low, or turn it a little."]
end

ns.On("second", function()
    local id = State.inside and select(8, GetInstanceInfo())
    if core.IsSecret(id) then id = nil end
    if id and ns.DUNGEONS[id] then Dungeon.Enter(id) elseif Dungeon.now and not State.inside then Dungeon.Leave() end
    if Dungeon.now then Dungeon.Update() end
end)
ns.On("shown", function(on) if not on then Dungeon.Leave() end end)
ns.On("options", Dungeon.Track)
