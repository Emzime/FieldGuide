-- Routes computed ahead for each race and class (Data/Routes.lua): the guide follows the one of the character from 1 to 60.
-- Every step is checked against the character's own state: what is already done is passed, what cannot be done (a quest
-- not offered, one given up) is dropped, so a character that left the route picks it up again where it stands.
local core = select(2, ...)
local ns = core.Leveling.module
local Quests = ns.Quests

local Route = {}
ns.Route = Route

local parsed, key        -- steps of the character's route, parsed once
local binds = {}         -- where the route binds the hearthstone: { at = step it comes after, inn = index in ns.INNS }
local cursor = 1         -- first step that may not be done yet

-- Steps of a route text: "a<quest>" take, "o<quest>.<objective>" do, "t<quest>" hand in, "g<creature>.<level>" kill,
-- "b<inn>" bind the hearthstone there (kept apart: it is shown like a flight master, in front of the route),
-- "d<run>.<level>" run a dungeon (index in ns.DUNGEON_RUNS, level reached after it)
local function Parse(text)
    local out = {}
    binds = {}
    for token in text:gmatch("%S+") do
        local kind, a, b = token:sub(1, 1), token:match("^.(%d+)%.?(%d*)$")
        a, b = tonumber(a), tonumber(b)
        if a then
            if kind == "b" then binds[#binds + 1] = { at = #out, inn = a }
            elseif kind == "a" then out[#out + 1] = { kind = "accept", id = a }
            elseif kind == "o" then out[#out + 1] = { kind = "objective", id = a, obj = b or 1 }
            elseif kind == "t" then out[#out + 1] = { kind = "turnin", id = a }
            elseif kind == "g" then out[#out + 1] = { kind = "grind", npc = a, level = b or 0 }
            elseif kind == "d" then out[#out + 1] = { kind = "dungeon", run = a, level = b or 0 } end
        end
    end
    return out
end

-- The route of a race and class: the one without killing for XP when the player turned that off, if there is one
local function Key(race, class)
    if not (race and class) then return nil end
    local k = race .. "_" .. class
    if Route.DungeonStyle() and ns.ROUTES and ns.ROUTES[k .. "_dg"] then return k .. "_dg" end
    if ns.Opt().bashing == false and ns.ROUTES and ns.ROUTES[k .. "_ng"] then k = k .. "_ng" end
    return k
end

local function Steps(S)
    local k = Key(S.race, S.class)
    if k ~= key then
        key, parsed, cursor, binds = k, nil, 1, {}
        local text = ns.ROUTES and ns.ROUTES[k]
        if text then parsed = Parse(text) end
    end
    return parsed
end

-- Whether the character has a computed route. In a group, the leader's route is followed by everybody: the state given
-- is then the group's (a quest counts as taken once all who can take it have it)
function Route.Has(S)
    return Steps(S) ~= nil
end

-- Two players or more in the group
function Route.Grouped()
    if IsInGroup then return IsInGroup() and true or false end
    return (GetNumGroupMembers and GetNumGroupMembers() or 0) > 1
end
-- The "group" style: elite and group quests added to the route; only while in a group
function Route.GroupStyle() return ns.Opt().routeStyle == "group" and Route.Grouped() end
-- The "quests and dungeons" style: a route with dungeon runs, their quests taken before; alone or in a group
function Route.DungeonStyle() return ns.Opt().routeStyle == "dungeon" end
-- Style in use: "dungeon", "group" or "solo"
function Route.Style() return Route.DungeonStyle() and "dungeon" or Route.GroupStyle() and "group" or "solo" end

------------------------------------------------------------------------
-- Dungeon runs
------------------------------------------------------------------------
-- Run of the data: name, instance map, level, side, required level, place of the entrance, quests
function Route.Run(i)
    local r = ns.DUNGEON_RUNS and ns.DUNGEON_RUNS[i]
    if not r then return nil end
    if not r.quests then
        r.quests = {}
        for id in tostring(r[10] or ""):gmatch("%d+") do r.quests[#r.quests + 1] = tonumber(id) end
    end
    return r
end
function Route.RunName(r)
    local n = GetRealZoneText and r[2] and GetRealZoneText(r[2])
    if type(n) ~= "string" or n == "" or (ns.core.IsSecret and ns.core.IsSecret(n)) then n = r[1] end
    return n
end
-- The instance the player is in, when a dungeon
local function InstanceMap()
    if not (IsInInstance and GetInstanceInfo) then return nil end
    local inside, kind = IsInInstance()
    if not inside or kind ~= "party" then return nil end
    return select(8, GetInstanceInfo())
end
-- A run is done once the player has been in its dungeon and is out again
function Route.RunDone(i)
    local r = Route.Run(i)
    local runs = r and ns.Char().runs
    return runs and runs[r[2]] and InstanceMap() ~= r[2] or false
end
local watch = CreateFrame("Frame")
watch:RegisterEvent("PLAYER_ENTERING_WORLD")
watch:RegisterEvent("ZONE_CHANGED_NEW_AREA")
watch:SetScript("OnEvent", function()
    local m = InstanceMap()
    if m and ns.Char then
        local c = ns.Char()
        c.runs = c.runs or {}
        c.runs[m] = time and time() or true
    end
end)

local function Done(s, S)
    if s.kind == "grind" then return S.level >= s.level end
    if s.kind == "dungeon" then return S.level >= s.level or Route.RunDone(s.run) end
    local l = S.log and S.log[s.id]
    if S.done(s.id) then return true end
    if s.kind == "accept" then return l ~= nil and not l.missing end
    if s.kind == "objective" then return l ~= nil and (l.complete or (l.obj and (l.obj[s.obj] or 0) >= 1)) end
    return false
end

-- The camp of a killing step: the one of that creature closest to its level
local function Camp(npc, level)
    local best, bd
    for i, c in ipairs(ns.CAMPS) do
        if c[8] == npc then
            local d = math.abs(c[1] - level)
            if not bd or d < bd then best, bd = i, d end
        end
    end
    if not best then return nil end
    local c = ns.CAMPS[best]
    return { index = best, npc = npc, level = c[1], place = { m = c[3], x = c[4], y = c[5], h = c[6] } }
end

-- The next steps of the route for the state given, as steps for the tour: at most n, the step under way first
function Route.Seq(S, n, first)
    local steps = Steps(S)
    if not steps then return nil end
    -- Steps done at the front are passed for good
    while steps[cursor] and Done(steps[cursor], S) do cursor = cursor + 1 end
    local seq = { first }
    local i = cursor
    while steps[i] and #seq < n do
        local s = steps[i]
        if not Done(s, S) then
            if s.kind == "grind" then
                local c = Camp(s.npc, s.level)
                if c then seq[#seq + 1] = { kind = "grind", camp = c.index, place = c.place, npc = c.npc, level = c.level, xp = math.huge } end
            elseif s.kind == "dungeon" then
                local r = Route.Run(s.run)
                if r then
                    seq[#seq + 1] = { kind = "dungeon", run = s.run, m = r[2], toLevel = s.level, quests = r.quests,
                        place = ns.World.Place(r[6], r[7], r[8], r[9]), work = 2400 }
                end
            else
                local q = Quests.Get(s.id)
                -- A quest the character is far past (grey for it) is left: the route was computed for a character on it
                -- The objectives inside a dungeon are done by its run
                local inside = q and s.kind == "objective" and q.dungeon and q.objs[s.obj] and #q.objs[s.obj].places == 0
                if q and not inside and not (s.kind == "accept" and S.level > q.level + 9) then
                    seq[#seq + 1] = { kind = s.kind, q = q, obj = s.obj }
                end
            end
        end
        i = i + 1
    end
    return seq
end

-- Share of the route done, for the tracker: steps passed out of all
function Route.Progress(S)
    local steps = Steps(S)
    if not steps then return nil end
    return cursor - 1, #steps
end

function Route.Forget() key, parsed, cursor, binds = nil, nil, 1, {} end

------------------------------------------------------------------------
-- Hearthstone: bound where the route will come back, used by the tour when it saves time
------------------------------------------------------------------------
local AHEAD, BEHIND = 4, 8          -- steps of the route around the bind in which it is offered

local function BoundAt(inn)
    local h, i = ns.State.char and ns.State.char.hearth, ns.INNS[inn]
    return h and i and h.m == i[1] and (h.x - i[2]) ^ 2 + (h.y - i[3]) ^ 2 < 40 ^ 2
end

-- Step to the innkeeper when the route binds the stone around where it stands, or nil
function Route.BindStep()
    if not parsed or ns.Opt().hearth == false then return nil end
    local State = ns.State
    for _, b in ipairs(binds) do
        if b.at >= cursor - BEHIND and b.at <= cursor + AHEAD and not b.skipped and not BoundAt(b.inn) then
            local i = ns.INNS[b.inn]
            if i and State.pos and State.pos.m == i[1] then
                if not b.step then
                    b.step = { kind = "bind", bind = b, npc = i[6], place = ns.World.Place(i[1], i[2], i[3], i[5]), work = 6 }
                end
                return b.step
            end
        end
    end
    return nil
end

-- Finished with it: bound there, left out, or left behind by the route
function Route.BindDone(s)
    local b = s.bind
    return b.skipped or BoundAt(b.inn) or b.at < cursor - BEHIND
end
function Route.SkipBind(s) s.bind.skipped = true end

-- Hours of the character's route from 1 to 60 and from where it stands (level and share of it), at its own pace
-- The trips follow the player's own speed on the way (measured on the steps), the rest his pace at work
function Route.Journey(race, class, level, frac, pace)
    local k = Key(race, class)
    local t = ns.ROUTE_TIME and k and ns.ROUTE_TIME[k]
    if not t then return nil end
    local w = ns.ROUTE_TRAVEL and ns.ROUTE_TRAVEL[k]
    local function At(list)
        local at = list[level] or 0
        local nxt = list[level + 1] or at
        return at + (nxt - at) * (frac or 0), list[60] or list[#list]
    end
    pace = pace or 1
    local trip = ns.State.char and ns.State.char.travelRatio or 1
    local here, all = At(t)
    if not w then return all * pace, math.max(0, all - here) * pace end
    local wHere, wAll = At(w)
    local function Mix(total, way) return way * trip + math.max(0, total - way) * pace end
    return Mix(all, wAll), math.max(0, Mix(all, wAll) - Mix(here, wHere))
end
