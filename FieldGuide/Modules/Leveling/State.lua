-- What the game says about the player right now: level, XP, pace, position, quests, flight points, hearthstone
local ns = select(2, ...).Leveling.module
local core, World, Quests = ns.core, ns.World, ns.Quests
local floor, max, min, sqrt, abs = math.floor, math.max, math.min, math.sqrt, math.abs
local IsSecret = core.IsSecret

local State = { log = {}, level = 1, xp = 0, xpMax = 400, doneCount = 0 }
ns.State = State

local function Num(v, default)
    if type(v) ~= "number" or IsSecret(v) then return default end
    return v
end

------------------------------------------------------------------------
-- Character
------------------------------------------------------------------------
function State.Init()
    local c = ns.Char()
    c.taxi = c.taxi or {}
    -- Before 1.3.5 points could be taken as known from the world map without a visit: only flight maps count now
    if (c.taxiV or 0) < 2 then c.taxi, c.taxiV = {}, 2 end
    State.char = c
    local _, class, classID = UnitClass("player")
    local _, _, raceID = UnitRace("player")
    State.class, State.classFile, State.race = classID, class, raceID
    State.side = UnitFactionGroup("player") == "Horde" and 2 or 1
    State.speed = World.RUN
    State.pace = c.pace or 1
    State.hearthAt = c.hearth
    State.session = { start = GetTime(), xp = 0, quest = 0, mob = 0, other = 0, levels = 0, away = 0 }
    State.gains = {}
    State.ReadSpec()
    State.ReadXP()
    State.ReadDone()
    State.ReadLog()
    State.Travel()
end

function State.Travel()
    World.Build(State.side, State.char.taxi, State.classFile, State.race and State.race > 30)
    World.ClearPairs()
end

function State.ReadXP()
    State.level = Num(UnitLevel("player"), State.level)
    State.xp = Num(UnitXP("player"), State.xp)
    State.xpMax = Num(UnitXPMax("player"), State.xpMax)
    State.rested = GetXPExhaustion and Num(GetXPExhaustion(), 0) or 0
end

------------------------------------------------------------------------
-- Completed quests
------------------------------------------------------------------------
local doneSet = {}
function State.done(id) return doneSet[id] == true end
function State.ReadDone()
    local list = C_QuestLog and C_QuestLog.GetAllCompletedQuestIDs and C_QuestLog.GetAllCompletedQuestIDs()
    local n = 0
    wipe(doneSet)
    if type(list) == "table" and #list > 0 then
        for _, id in ipairs(list) do if Quests.Known(id) then doneSet[id], n = true, n + 1 end end
    else
        for id in pairs(Quests.All()) do if core.IsQuestDone(id) then doneSet[id], n = true, n + 1 end end
    end
    State.doneCount = n
end
function State.MarkDone(id)
    if Quests.Known(id) and not doneSet[id] then
        doneSet[id] = true
        State.doneCount = State.doneCount + 1
    end
end

------------------------------------------------------------------------
-- Quest log
------------------------------------------------------------------------
local FITS = {
    monster = { kill = 2, talk = 1 }, item = { loot = 2, gather = 2, item = 1, have = 1 }, object = { object = 2, gather = 1 },
    event = { event = 2, talk = 1 }, log = {}, progressbar = {},
}
-- The game's objectives put in front of ours (their order may differ)
local function Match(q, live)
    local out, used = {}, {}
    for need = 3, 0, -1 do
        for g, o in ipairs(live) do
            if not used[g] then
                for i, mine in ipairs(q.objs) do
                    if not out[i] then
                        local fit = (FITS[o.type or ""] or {})[mine.kind] or 0
                        local score = fit + ((o.numRequired or 0) == mine.n and 1 or 0)
                        if fit > 0 and score >= need or need == 0 then
                            out[i], used[g] = o, true
                            break
                        end
                    end
                end
            end
        end
    end
    return out
end

local function Entries()
    local list = {}
    local Q = C_QuestLog
    if Q and Q.GetNumQuestLogEntries and Q.GetInfo then
        for i = 1, Num(Q.GetNumQuestLogEntries(), 0) do
            local info = Q.GetInfo(i)
            if info and not info.isHeader and Num(info.questID) and not info.isHidden then
                local done = Q.IsComplete and Q.IsComplete(info.questID)
                if done == nil then done = info.isComplete end
                list[#list + 1] = { id = info.questID, title = info.title, done = done and done ~= 0 and done ~= -1 or false, index = i }
            end
        end
    elseif GetNumQuestLogEntries and GetQuestLogTitle then
        for i = 1, GetNumQuestLogEntries() do
            local title, _, _, header, _, done, _, id = GetQuestLogTitle(i)
            if not header and id then list[#list + 1] = { id = id, title = title, done = done == 1 or done == true, index = i } end
        end
    end
    return list
end

local function Objectives(id, index)
    if C_QuestLog and C_QuestLog.GetQuestObjectives then
        local ok, t = pcall(C_QuestLog.GetQuestObjectives, id)
        if ok and type(t) == "table" then return t end
    end
    local t = {}
    if GetNumQuestLeaderBoards and GetQuestLogLeaderBoard and index then
        for j = 1, GetNumQuestLeaderBoards(index) or 0 do
            local text, kind, finished = GetQuestLogLeaderBoard(j, index)
            local a, b = (text or ""):match("(%d+)%s*/%s*(%d+)")
            t[j] = { text = text, type = kind, finished = finished, numFulfilled = tonumber(a) or 0, numRequired = tonumber(b) or 1 }
        end
    end
    return t
end

-- Returns true when something changed
function State.ReadLog()
    local log, sig = {}, {}
    for _, e in ipairs(Entries()) do
        local q = Quests.Get(e.id)
        local live = Objectives(e.id, e.index)
        local l = { complete = e.done, obj = {}, text = {}, title = e.title, live = live }
        if q then
            local got = {}
            for i, o in pairs(Match(q, live)) do got[o] = true end
            -- What the game asks that the data does not know (an item to have in the bags...): shown as the game says it
            for _, o in ipairs(live) do
                if not got[o] and not o.finished and type(o.text) == "string" and not IsSecret(o.text) and o.text ~= "" then
                    l.extra = l.extra or {}
                    l.extra[#l.extra + 1] = o.text
                end
            end
            for i, o in pairs(Match(q, live)) do
                local a, b = Num(o.numFulfilled, 0), max(1, Num(o.numRequired, 1))
                l.obj[i] = o.finished and 1 or min(1, a / b)
                if type(o.text) == "string" and not IsSecret(o.text) then l.text[i] = o.text end
            end
            if #q.objs == 0 and #live == 0 then l.complete = true end
            -- Every objective the game lists is over: complete, even when the game is late to say so (escorts)
            if not l.complete and #live > 0 then
                local all = true
                for _, o in ipairs(live) do all = all and o.finished and true or false end
                if all then l.complete = true end
            end
            -- Something the data does not know is still wanted: the last objective is not over until the game says so
            if l.extra and not l.complete and #q.objs > 0 then
                local all = true
                for i in ipairs(q.objs) do all = all and (l.obj[i] or 0) >= 1 end
                if all then l.obj[#q.objs] = 0.99 end
            end
            if l.complete then for i in ipairs(q.objs) do l.obj[i] = 1 end end
        end
        log[e.id] = l
        sig[#sig + 1] = e.id .. (l.complete and "c" or "") .. (l.extra and table.concat(l.extra, "") or "")
        for i in ipairs(q and q.objs or {}) do sig[#sig + 1] = ("%.2f"):format(l.obj[i] or 0) end
        if not q then for _, o in ipairs(live) do sig[#sig + 1] = tostring(o.finished) end end
    end
    table.sort(sig)
    sig = table.concat(sig, " ")
    State.log = log
    State.logMax = C_QuestLog and C_QuestLog.GetMaxNumQuestsCanAccept and Num(C_QuestLog.GetMaxNumQuestsCanAccept(), 20) or 20
    if sig ~= State.sig then State.sig = sig return true end
end

------------------------------------------------------------------------
-- Position
------------------------------------------------------------------------
function State.ReadPos()
    if IsInInstance and IsInInstance() then State.inside = true return false end
    State.inside = false
    local ok, x, y, z, map = pcall(UnitPosition, "player")
    x, y = ok and Num(x), ok and Num(y)
    if not (x and y) or not Num(map) then return false end
    if not ns.HUBS_KNOWN[map] then State.unmapped = true return false end
    State.unmapped = false
    State.x, State.y, State.z, State.map = x, y, nil, map
    local p = State.pos
    -- The nearest hub is looked up again every 20 yards only
    if not p or p.m ~= map or not p.h or abs(p.hx - x) + abs(p.hy - y) > 20 then
        State.pos = World.Place(map, x, y)
        State.pos.hx, State.pos.hy = x, y
    elseif p.x ~= x or p.y ~= y then
        State.pos = { m = map, x = x, y = y, h = p.h, hx = p.hx, hy = p.hy }
    end
    return State.pos and State.pos.h ~= nil
end

function State.Speed()
    if UnitOnTaxi and UnitOnTaxi("player") then return end
    -- Mount: the fastest pace seen on the ground lately
    local s = Num(GetUnitSpeed and select(2, GetUnitSpeed("player")), 0)
    if IsMounted and IsMounted() and s > 8 then State.mount = s end
    State.speed = State.level >= 40 and State.mount or World.RUN
end

------------------------------------------------------------------------
-- Flight points and hearthstone
------------------------------------------------------------------------
function State.LearnTaxi()
    local c, n = State.char.taxi, 0
    local function Learn(id)
        if ns.TAXI[id] and not c[id] then c[id], n = true, n + 1 end
    end
    if C_TaxiMap and C_TaxiMap.GetAllTaxiNodes then
        local map = GetTaxiMapID and GetTaxiMapID() or C_Map.GetBestMapForUnit("player")
        local ok, nodes = pcall(C_TaxiMap.GetAllTaxiNodes, map)
        local off = Enum and Enum.FlightPathState and Enum.FlightPathState.Unreachable or 2
        for _, t in ipairs(ok and type(nodes) == "table" and nodes or {}) do
            if t.state ~= off and not t.isUndiscovered then
                Learn(t.nodeID)
                State.char.taxiNames = State.char.taxiNames or {}
                if type(t.name) == "string" and not IsSecret(t.name) then State.char.taxiNames[t.nodeID] = t.name end
            end
        end
    end
    -- The flight master in front of the player
    if State.pos then
        for id, t in pairs(ns.TAXI) do
            if t[1] == State.pos.m and (t[2] - State.x) ^ 2 + (t[3] - State.y) ^ 2 < 1600 then Learn(id) end
        end
    end
    if n > 0 then State.Travel() ns.Fire("replan") end
end

-- Bound here: the inn is the nearest known one, else the player's own position
function State.Bound()
    if not State.ReadPos() then return end
    local best, bestD = nil, 90 ^ 2
    for _, i in ipairs(ns.INNS) do
        if i[1] == State.pos.m then
            local d = (i[2] - State.x) ^ 2 + (i[3] - State.y) ^ 2
            if d < bestD then best, bestD = i, d end
        end
    end
    local p = best and World.Place(best[1], best[2], best[3], best[5]) or World.Place(State.pos.m, State.x, State.y)
    State.char.hearth = { m = p.m, x = p.x, y = p.y, h = p.h, name = GetBindLocation and GetBindLocation() or nil }
    State.hearthAt = State.char.hearth
end
-- In the zone text the stone is bound to: its place can be noted without binding again
function State.SeeInn()
    local name = GetBindLocation and GetBindLocation()
    if not name or IsSecret(name) or (State.hearthAt and State.hearthAt.name == name) then return end
    if IsResting and IsResting() and (GetSubZoneText() == name or GetMinimapZoneText() == name) then State.Bound() end
end
function State.HearthReady()
    local h = State.hearthAt
    if not h or not ns.Opt().hearth then return nil end
    if h.name and GetBindLocation and GetBindLocation() ~= h.name then return nil end
    local f = (C_Container and C_Container.GetItemCooldown) or (C_Item and C_Item.GetItemCooldown) or GetItemCooldown
    if f then
        local ok, start, dur = pcall(f, 6948)
        start, dur = ok and Num(start, 0) or 0, ok and Num(dur, 0) or 0
        if start > 0 and dur > 10 and start + dur - GetTime() > 20 then return nil end
    end
    if core.GetItemCount and Num(core.GetItemCount(6948), 1) == 0 then return nil end
    return h
end

------------------------------------------------------------------------
-- XP earned, per hour, by source; the player's own pace
------------------------------------------------------------------------
local lastTurnIn = 0
function State.TurnedIn(id, xp)
    lastTurnIn = GetTime()
    State.MarkDone(id)
    xp = Num(xp, 0)
    State.questXP = (State.questXP or 0) + xp
end

function State.XPChanged()
    local oldL, oldX, oldM = State.level, State.xp, State.xpMax
    State.ReadXP()
    if State.level == oldL and State.xp < oldX then     -- the new level is not known yet: its own event follows
        State.xp, State.xpMax = oldX, oldM
        return
    end
    local got = State.level > oldL and oldM - oldX + State.xp or State.level == oldL and State.xp - oldX or 0
    if got <= 0 then return end
    local s, now = State.session, GetTime()
    s.xp = s.xp + got
    local quest = min(got, State.questXP or 0)
    State.questXP = nil
    s.quest = s.quest + quest
    s.mob = s.mob + got - quest
    if quest == 0 then State.Killed(now) else State.fight = nil end
    if State.level > oldL then s.levels = s.levels + State.level - oldL end
    table.insert(State.gains, { now, got })
end

------------------------------------------------------------------------
-- Fights: how long a creature really takes this player, rest and looting included. It depends on the class, the talents,
-- the gear and the level: it is measured all along, one figure for each set of talents
------------------------------------------------------------------------
local WINDOW, BREAK, AWAY = 5, 90, 150      -- kills in a measure, seconds and yards that end one
function State.ReadSpec()
    local S = C_SpecializationInfo
    local function Ask(f, ...)
        if not f then return nil end
        local ok, v = pcall(f, ...)
        if ok and v ~= nil and not IsSecret(v) then return v end
    end
    State.spec = Num(S and Ask(S.GetActiveSpecGroup), 1)
    local tree = S and Num(Ask(S.GetSpecialization), 0) or 0
    local role = tree > 0 and Ask(S.GetSpecializationRole or GetSpecializationRole, tree)
    State.role = type(role) == "string" and role or nil
    -- Other talents in the same set: the figure is kept but follows the new fights faster
    local m = State.char.fights and State.char.fights[State.spec]
    if m and m.role ~= State.role then m.n, m.role = min(m.n, 5), State.role end
    State.fight = nil
end
-- Factor on the time of a kill, and whether it was measured
function State.Fights()
    local m = State.char.fights and State.char.fights[State.spec or 1]
    local prior = ns.Planner.KillPrior(State.class, State.role)
    if not m then return prior, false end
    -- The first kills only weigh in part
    local w = min(1, m.n / 25)
    return prior * (1 - w) + m.f * w, m.n >= 10
end
function State.Killed(now)
    local p, w = State.pos, State.fight
    local party = GetNumGroupMembers and Num(GetNumGroupMembers(), 0) or 0
    if party > 1 or not p or (UnitOnTaxi and UnitOnTaxi("player")) then State.fight = nil return end
    if w and (now - w.last > BREAK or p.m ~= w.m or abs(p.x - w.x) + abs(p.y - w.y) > AWAY) then w = nil end
    if not w then State.fight = { from = now, last = now, n = 0, m = p.m, x = p.x, y = p.y } return end
    w.n, w.last, w.x, w.y = w.n + 1, now, p.x, p.y
    if w.n < WINDOW then return end
    local usual = 11 + (State.level - 1) * 19 / 59 + 6      -- Planner's time for a creature of the player's level
    local f = max(0.2, min(4, (now - w.from) / w.n / usual))
    -- Under world buffs the fights are much shorter: measured apart, the usual figure stays true
    local key = State.WorldBuffs() and "fightsBuffed" or "fights"
    State.char[key] = State.char[key] or {}
    local m = State.char[key][State.spec or 1]
    if not m then m = { f = f, n = 0, role = State.role } State.char[key][State.spec or 1] = m end
    m.n = m.n + w.n
    local share = max(0.12, w.n / m.n)
    m.f = m.f + (f - m.f) * share
    State.fight = { from = now, last = now, n = 0, m = p.m, x = p.x, y = p.y }
end
-- World buffs of the capitals (World of Warcraft: Forever): Rallying Cry of the Dragonslayer (Onyxia), Warchief's Blessing
-- and Might of Stormwind (Rend). Returns the seconds left of the longest, then which are on: nil without any
local WORLD_BUFFS = { [22888] = "onyxia", [16609] = "rend", [460939] = "rend" }
-- Share of a kill's time left by each, before the player's own fights under them are measured
local BUFF_KILL = { onyxia = 0.75, rend = 0.85 }
function State.WorldBuffs()
    local now, left, on = GetTime(), 0, nil
    local A = C_UnitAuras
    for id, name in pairs(WORLD_BUFFS) do
        local ends
        if A and A.GetPlayerAuraBySpellID then
            local ok, aura = pcall(A.GetPlayerAuraBySpellID, id)
            if ok and type(aura) == "table" then ends = aura.expirationTime end
        end
        ends = Num(ends, nil)
        if ends then
            -- No end given: the buff is on, for at least a while
            local l = ends > 0 and ends - now or 600
            if l > 0 then
                on = on or {}
                on[name] = true
                if l > left then left = l end
            end
        end
    end
    return on and left or nil, on
end
-- Factor on the time of a kill under the world buffs on: measured, or guessed from the usual one until then
function State.FightsBuffed(on)
    local base = State.Fights()
    local guess = base
    for name in pairs(on or {}) do guess = guess * BUFF_KILL[name] end
    local m = State.char.fightsBuffed and State.char.fightsBuffed[State.spec or 1]
    if not m then return guess end
    local w = min(1, m.n / 25)
    return guess * (1 - w) + m.f * w
end

-- Seconds for a creature of the player's level
function State.KillTime()
    local f, known = State.Fights()
    return (11 + (State.level - 1) * 19 / 59 + 6) * f, known
end

-- Time played outside the pauses
function State.Active()
    local s = State.session
    return max(1, GetTime() - s.start - s.away)
end

-- XP per hour over the last quarter of an hour, or the session at its start
function State.Rate()
    local now, sum = GetTime(), 0
    while State.gains[1] and now - State.gains[1][1] > 900 do table.remove(State.gains, 1) end
    for _, g in ipairs(State.gains) do sum = sum + g[2] end
    local span = min(900, State.Active())
    if span < 60 then return nil end
    return sum * 3600 / span
end
function State.ToLevel()
    local r = State.Rate()
    if not r or r <= 0 or State.level >= Quests.MAX_LEVEL then return nil end
    return (State.xpMax - State.xp) / r * 3600
end

-- Pauses: nothing happened for more than two minutes
local lastMove = 0
function State.Moved() lastMove = GetTime() end
function State.Idle(elapsed)
    if lastMove > 0 and GetTime() - lastMove > 120 then State.session.away = State.session.away + elapsed State.paused = true
    else State.paused = false end
end

-- Time each step really took, against what the route planned: kept per character (the last ones), so that the routes
-- can be computed again on the player's own way of playing; the trips also correct the time left to level 60
local KEEP = 3000
function State.Timing(at)
    local s = at.step
    if State.paused or State.inside or not s or not at.arrived or not at.travel or not s.kind then return end
    local now = GetTime()
    local travel, work = at.arrived - at.start, now - at.arrived
    if travel < 0 or travel > 3600 or work > 3600 then return end
    local c = State.char
    if at.travel > 60 and travel > 20 then
        local r = max(0.4, min(2.5, travel / at.travel))
        c.travelRatio = (c.travelRatio or 1) * 0.95 + r * 0.05
    end
    local kind = s.kind
    if kind == "objective" and s.q and s.q.objs[s.obj] then kind = "o:" .. (s.q.objs[s.obj].kind or "?") end
    c.timing = c.timing or {}
    local t = c.timing
    t[#t + 1] = ("%s,%d,%d,%d,%d,%d,%.1f,%d"):format(kind, at.level or 0, floor(at.travel + 0.5), floor(travel + 0.5),
        floor((at.work or 0) + 0.5), floor(work + 0.5), State.speed or 7, s.q and s.q.id or s.npc or 0)
    if #t > KEEP then table.remove(t, 1) end
end

-- A step took "real" seconds of work where "planned" was expected: the pace follows, slowly
function State.Learn(real, planned)
    if planned < 20 or real < 5 or State.paused then return end
    local r = max(0.4, min(2.5, real / planned))
    local p = State.pace * 0.9 + State.pace * r * 0.1
    State.pace = max(0.5, min(2.2, p))
    State.char.pace = State.pace
end

------------------------------------------------------------------------
-- Snapshot for the planner
------------------------------------------------------------------------
-- Creatures skipped by the player: left aside until the next level or a new computation asked for
function State.NoCamp(npc)
    local n = State.noCamp
    if not n or n.level ~= State.level then n = { level = State.level } State.noCamp = n end
    if npc then n[npc] = true end
    return n
end
-- Items some quests are offered with (library books): those in the bags, and a key that changes with them
local needs
function State.Books()
    if not needs then
        needs = {}
        for id in pairs(ns.Quests.All()) do
            local q = ns.Quests.Get(id)
            if q and q.need then needs[q.need] = true end
        end
    end
    local have, key = {}, ""
    for item in pairs(needs) do
        local n = GetItemCount and GetItemCount(item) or 0
        if not core.IsSecret(n) and n > 0 then have[item] = true key = key .. item .. "," end
    end
    return have, key
end

function State.Snapshot()
    local books, bookKey = State.Books()
    State.bookKey = bookKey
    return {
        level = State.level, xp = State.xp, side = State.side, race = State.race, class = State.class, pos = State.pos,
        speed = State.speed, pace = State.pace, kill = (State.Fights()), log = State.log, logMax = State.logMax, done = State.done, doneCount = State.doneCount,
        skipped = State.char.skipped, noCamp = State.NoCamp(), hearth = State.HearthReady(), group = ns.Route and ns.Route.GroupStyle() or false, dungeon = ns.Route and ns.Route.DungeonStyle() or false,
        mode = ns.Opt().mode, zone = State.char.zone, books = books, bookKey = bookKey, buffs = State.BuffSnap(),
    }
end
-- World buffs for the planner: seconds left and the kill factor under them, when the option is on and enough time is left
function State.BuffSnap()
    if ns.Opt().buffGrind == false then return nil end
    local left, on = State.WorldBuffs()
    if not left or left < 600 then return nil end
    return { left = left, kill = State.FightsBuffed(on), at = GetTime() }
end
