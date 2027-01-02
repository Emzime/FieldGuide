-- Places learned in game. For some quests of Forever no data tells where to go: once the quest is in the log, the game shows
-- it on its own map. That place is read there, or where the player stands when the objective moves on, and kept for all
-- the characters of the account.
local ns = select(2, ...).Leveling.module
local core = ns.core
local World, Quests, State = ns.World, ns.Quests, ns.State
local HBD = LibStub("HereBeDragons-2.0")

local Places = {}
ns.Places = Places
local WORLD = { [0] = true, [1] = true, [2991] = true }     -- continents with walking maps

local function Store()
    return core.db and core.db.global.questPlaces
end

local function Placed(o) return o.kind == "have" or #o.places > 0 end

-- Gives a quest the places learned before. Called once for each quest read from the data
function Places.Fill(q)
    local t = Store()
    t = t and t[q.id]
    if not t then return end
    if #q.objs == 0 and q.blind and t[1] then
        q.objs[1] = { kind = "event", target = 0, n = 1, level = 0, chance = 100, places = {} }
    end
    local all = #q.objs > 0
    for i, o in ipairs(q.objs) do
        local p = t[i]
        -- An escort goes where the game shows it, wherever the data put it
        if p and q.escort and o.kind == "event" then o.places = {} end
        if not Placed(o) and p then
            local at = World.Place(p[1], p[2], p[3])
            if at.h then at.r, at.count = 40, 5 o.places[1] = at end
            -- Things nobody has a source for: dropped by the creatures of the place when there are several to bring
            if o.kind == "item" then o.kind, o.chance = o.n > 1 and "loot" or "gather", 50 end
        end
        all = all and Placed(o)
    end
    if all and q.blind then q.unknown = false end
end

local function Keep(q, i, m, x, y)
    local t = Store()
    if not t or not WORLD[m or -1] then return false end
    t[q.id] = t[q.id] or {}
    t[q.id][i] = { m, math.floor(x + 0.5), math.floor(y + 0.5) }
    local o = q.objs[i]
    if o then o.places = {} end
    Places.Fill(q)
    return true
end

-- Point the game shows for a quest on its map: continent and yards
local function Shown(id, q)
    local Q = C_QuestLog
    if not (Q and Q.GetQuestsOnMap) then return nil end
    local maps, seen = {}, {}
    local function Add(m) if type(m) == "number" and m > 0 and not seen[m] then seen[m] = true maps[#maps + 1] = m end end
    if GetQuestUiMapID then local ok, m = pcall(GetQuestUiMapID, id) if ok and not core.IsSecret(m) then Add(m) end end
    Add(C_Map.GetBestMapForUnit("player"))
    if q.starts[1] then Add(World.Zone(q.starts[1])) end
    if q.ends[1] then Add(World.Zone(q.ends[1])) end
    for _, map in ipairs(maps) do
        local ok, list = pcall(Q.GetQuestsOnMap, map)
        for _, e in ipairs(ok and type(list) == "table" and list or {}) do
            if not core.IsSecret(e.questID) and e.questID == id and not core.IsSecret(e.x) and e.x and e.y and (e.x > 0 or e.y > 0) then
                local wy, wx, m = HBD:GetWorldCoordinatesFromZone(e.x, e.y, map)
                if wx and WORLD[m or -1] then return m, wx, wy end
            end
        end
    end
end

-- First objective left without a place
local function Missing(q, l)
    if #q.objs == 0 then return q.blind and q.unknown and 1 or nil end
    for i, o in ipairs(q.objs) do
        if not Placed(o) and (l.obj[i] or 0) < 1 then return i end
    end
end
Places.Missing = Missing

local before = {}       -- [quest][objective] = share done at the last look
-- Reads what the log and the map tell. Returns true when a place was learned
function Places.Learn()
    local new = false
    for id, l in pairs(State.log or {}) do
        local q = Quests.Get(id)
        if q and #q.ends > 0 then
            local old = before[id]
            -- The objective moved on: this is the right place
            for i, o in ipairs(q.objs) do
                if old and (l.obj[i] or 0) > (old[i] or 0) and not Placed(o) and State.pos then
                    new = Keep(q, i, State.pos.m, State.pos.x, State.pos.y) or new
                end
            end
            local i = not l.complete and Missing(q, l)
            if i then
                local m, x, y = Shown(id, q)
                if m then new = Keep(q, i, m, x, y) or new end
            end
            -- An escort under way: where the one escorted is going is the point the game shows on its map
            if q.escort and not l.complete then
                for k, o in ipairs(q.objs) do
                    if o.kind == "event" then
                        local m, x, y = Shown(id, q)
                        local p = o.places[1]
                        if m and not (p and p.m == m and (p.x - x) ^ 2 + (p.y - y) ^ 2 < 40 * 40) then
                            new = Keep(q, k, m, x, y) or new
                        end
                        break
                    end
                end
            end
            before[id] = {}
            for k in ipairs(q.objs) do before[id][k] = l.obj[k] or 0 end
        end
    end
    for id in pairs(before) do if not State.log[id] then before[id] = nil end end
    if new then ns.Planner.Forget() end
    return new
end
