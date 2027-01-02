-- Party: every FieldGuide tells the others where its player stands; one of them, the leader of the group, computes the route
-- for all. The others hold everything needed to take over, so a change of leader does not lose anything.
local ns = select(2, ...).Leveling.module
local core, Quests, State, Planner = ns.core, ns.Quests, ns.State, ns.Planner
local floor, max, min, sqrt = math.floor, math.max, math.min, math.sqrt

local Sync = { members = {}, order = {} }
ns.Sync = Sync

local PREFIX, DATA = "FGLVL", 1            -- DATA: changes with the quest table, two different ones do not mix
local LOST = 130                            -- seconds before a silent player is left out (a hello comes every 45)

local CODE = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_"
local VALUE = {}
for i = 1, 64 do VALUE[CODE:sub(i, i)] = i - 1 end

-- Quests in a fixed order: one bit each for the completed ones
local ids
local function Ids()
    if not ids then
        ids = {}
        for id in pairs(Quests.All()) do ids[#ids + 1] = id end
        table.sort(ids)
    end
    return ids
end
function Sync.PackDone(done)
    local t, list = {}, Ids()
    for i = 1, #list, 6 do
        local v = 0
        for b = 0, 5 do if list[i + b] and done(list[i + b]) then v = v + 2 ^ b end end
        t[#t + 1] = CODE:sub(v + 1, v + 1)
    end
    return table.concat(t)
end
function Sync.UnpackDone(text)
    local set, n, list = {}, 0, Ids()
    for i = 1, #text do
        local v = VALUE[text:sub(i, i)] or 0
        for b = 0, 5 do
            if floor(v / 2 ^ b) % 2 == 1 and list[(i - 1) * 6 + b + 1] then set[list[(i - 1) * 6 + b + 1]], n = true, n + 1 end
        end
    end
    return set, n
end

-- Quest log: "id" + "c" (complete) or "-" + one character an objective (tenths, x: finished)
function Sync.PackLog(log)
    local t = {}
    for id, l in pairs(log) do
        local q = Quests.Get(id)
        if q then
            local s = l.complete and "c" or "-"
            if not l.complete then
                for i in ipairs(q.objs) do
                    local v = l.obj[i] or 0
                    s = s .. (v >= 1 and "x" or tostring(min(9, floor(v * 10))))
                end
            end
            t[#t + 1] = id .. s
        end
    end
    table.sort(t)
    return table.concat(t, ",")
end
function Sync.UnpackLog(text)
    local log = {}
    for id, state in text:gmatch("(%d+)([c%-][%dx]*)") do
        local q = Quests.Get(tonumber(id))
        if q then
            local l = { complete = state == "c", obj = {} }
            for i in ipairs(q.objs) do
                local c = state:sub(i + 1, i + 1)
                l.obj[i] = (l.complete or c == "x") and 1 or (tonumber(c) or 0) / 10
            end
            log[tonumber(id)] = l
        end
    end
    return log
end

------------------------------------------------------------------------
-- Steps as text, the same place for everybody
------------------------------------------------------------------------
local LETTER = { accept = "a", objective = "o", turnin = "t", grind = "g", dungeon = "d" }
local KIND = { a = "accept", o = "objective", t = "turnin", g = "grind", d = "dungeon" }
local function Places(kind, q, obj)
    if kind == "accept" then return q.starts elseif kind == "turnin" then return q.ends end
    return q.objs[obj] and q.objs[obj].places or {}
end
function Sync.PackStep(s)
    if s.kind == "grind" then return ("g%d.%d"):format(s.camp, s.toLevel) end
    if s.kind == "dungeon" then return ("d%d.%d"):format(s.run, s.toLevel or 0) end
    if not s.q then return nil end
    local at = 1
    for i, p in ipairs(Places(s.kind, s.q, s.obj)) do if p == s.place then at = i end end
    return ("%s%d.%d.%d"):format(LETTER[s.kind], s.q.id, s.obj or 0, at)
end
function Sync.UnpackStep(text)
    local k, a, b, c = text:match("^(%a)(%d+)%.(%d+)%.?(%d*)$")
    local kind = KIND[k or ""]
    a, b, c = tonumber(a), tonumber(b), tonumber(c)
    if kind == "grind" then
        local camp = ns.CAMPS[a]
        if not camp then return nil end
        return { kind = kind, camp = a, place = { m = camp[3], x = camp[4], y = camp[5], h = camp[6] }, npc = camp[8], level = camp[1],
            toLevel = b, xp = 0, work = 0, travel = 0 }
    end
    if kind == "dungeon" then
        local r = ns.Route.Run(a)
        if not r then return nil end
        return { kind = kind, run = a, m = r[2], toLevel = b, quests = r.quests, place = ns.World.Place(r[6], r[7], r[8], r[9]),
            xp = 0, work = 2400, travel = 0 }
    end
    local q = kind and Quests.Get(a)
    if not q then return nil end
    local place = Places(kind, q, b)[c or 1]
    if not place then return nil end
    return { kind = kind, q = q, obj = kind == "objective" and b or nil, place = place, work = 0, travel = 0 }
end

------------------------------------------------------------------------
-- Sending: never faster than the game allows (a burst of a few messages, then one a second)
------------------------------------------------------------------------
local out, credit, creditAt = {}, 8, 0
local function Send(text, key)
    if not Sync.On() then return end
    -- A newer state replaces the one still waiting
    if key then for i, m in ipairs(out) do if m.key == key then m.text = text return end end end
    out[#out + 1] = { text = text, key = key }
end
function Sync.Flush()
    local now = GetTime()
    credit, creditAt = min(8, credit + (now - creditAt) * 0.9), now
    while out[1] and credit >= 1 do
        local m = table.remove(out, 1)
        credit = credit - 1
        local ok, res = pcall(C_ChatInfo.SendAddonMessage, PREFIX, m.text, "PARTY")
        if ok and (res == 3 or res == 8) then     -- throttled: once more, later
            table.insert(out, 1, m)
            credit = -2
            break
        end
        Sync.refused = ok and type(res) == "number" and res ~= 0 or nil
    end
end
local function SendLong(kind, body, key)
    local size = 230
    local n = max(1, math.ceil(#body / size))
    for i = 1, n do Send(("%s|%d|%d|%s"):format(kind, i, n, body:sub((i - 1) * size + 1, i * size)), key .. i) end
end

function Sync.On()
    return ns.Opt().party and IsInGroup and IsInGroup() and not (IsInRaid and IsInRaid()) and C_ChatInfo and C_ChatInfo.SendAddonMessage and true
        or false
end

function Sync.Hello(ask)
    Send(("H|%d|%d|%d|%d|%d|%d|%s"):format(DATA, State.level, State.race or 0, State.class or 0, State.side, State.xp, ask and "?" or ""), ask and "h?" or "h")
    Sync.helloAt = GetTime()
end
function Sync.SendLog() SendLong("L", Sync.PackLog(State.log), "L") end
function Sync.SendDone() SendLong("D", Sync.PackDone(State.done), "D") end
function Sync.TurnedIn(id) Send("T|" .. id) end
-- Asked by a player who has just learned who leads
function Sync.AskPlan() Send("Q|", "Q") end
-- The chief's route: number of the plan, step under way, steps
function Sync.SendPlan(plan)
    local t = {}
    for i = plan.at, min(#plan.steps, plan.at + 9) do
        if plan.steps[i].kind ~= "flight" and plan.steps[i].kind ~= "bind" then t[#t + 1] = Sync.PackStep(plan.steps[i]) end
    end
    Send(("P|%d|%s"):format(plan.number, table.concat(t, ";")), "P")
end

------------------------------------------------------------------------
-- Receiving
------------------------------------------------------------------------
local function Member(name)
    local m = Sync.members[name]
    if not m then
        m = { name = name, log = {}, set = {}, doneCount = 0, parts = {} }
        m.done = function(id) return m.set[id] == true end
        Sync.members[name] = m
    end
    return m
end
local function Whole(m, kind, i, n, body)
    i, n = tonumber(i), tonumber(n)
    if not (i and n) or n > 9 then return nil end
    local p = m.parts[kind]
    if not p or p.n ~= n or i == 1 then p = { n = n } m.parts[kind] = p end
    p[i] = body
    for k = 1, n do if not p[k] then return nil end end
    m.parts[kind] = nil
    return table.concat(p)
end

local function UnitOf(name)
    for i = 1, 4 do
        local u = "party" .. i
        if UnitExists(u) then
            local n, realm = UnitName(u)
            if n and not core.IsSecret(n) and (n == name or n .. "-" .. ((realm and realm ~= "") and realm or (GetNormalizedRealmName and GetNormalizedRealmName() or "")) == name) then return u, n end
        end
    end
end

function Sync.Receive(prefix, text, channel, sender)
    if prefix ~= PREFIX or channel ~= "PARTY" or core.IsSecret(text) or core.IsSecret(sender) then return end
    -- Members of the party only, never oneself
    local unit, short = UnitOf(sender)
    if not unit then return end
    local m = Member(short)
    m.seen, m.unit = GetTime(), unit
    local kind, rest = text:match("^(%a)|(.*)$")
    if kind == "H" then
        local data, level, race, class, side, xp, ask = rest:match("^(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|(.*)$")
        if not data then return end
        local old = m.level
        m.data, m.level, m.race, m.class, m.side, m.xp = tonumber(data), tonumber(level), tonumber(race), tonumber(class), tonumber(side), tonumber(xp)
        if ask == "?" then Sync.Hello() Sync.SendDone() Sync.SendLog() Sync.answer = true end
        if old ~= m.level then ns.Fire("party") end
    elseif kind == "L" then
        local i, n, body = rest:match("^(%d+)|(%d+)|(.*)$")
        local all = i and Whole(m, "L", i, n, body)
        if all then m.log, m.hasLog = Sync.UnpackLog(all), true ns.Fire("party") end
    elseif kind == "D" then
        local i, n, body = rest:match("^(%d+)|(%d+)|(.*)$")
        local all = i and Whole(m, "D", i, n, body)
        if all then
            m.set, m.doneCount = Sync.UnpackDone(all)
            m.hasDone = true
            ns.Fire("party")
        end
    elseif kind == "T" then
        local id = tonumber(rest)
        if id and Quests.Known(id) then
            if not m.set[id] then m.set[id], m.doneCount = true, m.doneCount + 1 end
            m.log[id] = nil
            ns.Fire("party")
        end
    elseif kind == "Q" then
        if not Sync.Chief() and ns.Guide.plan then Sync.SendPlan(ns.Guide.plan) end
    elseif kind == "P" then
        local number, body = rest:match("^(%d+)|(.*)$")
        number = tonumber(number)
        -- Only the present chief is listened to: a late message of the former one changes nothing
        if not number or Sync.Chief() ~= short then return end
        local steps = {}
        for s in body:gmatch("[^;]+") do
            local step = Sync.UnpackStep(s)
            if step then steps[#steps + 1] = step end
        end
        if #steps > 0 then ns.Fire("plan", { number = number, steps = steps, at = 1, from = short }) end
    end
end

------------------------------------------------------------------------
-- Who is there, who leads
------------------------------------------------------------------------
function Sync.Ready(m) return m.data == DATA and m.hasLog and m.hasDone and m.side == State.side and GetTime() - (m.seen or 0) < LOST end

-- Players following the guide with us (the others of the party are listed in "without")
function Sync.List()
    local list, without = {}, {}
    if not Sync.On() then return list, without end
    for i = 1, 4 do
        local u = "party" .. i
        if UnitExists(u) then
            local n = UnitName(u)
            if n and not core.IsSecret(n) then
                local m = Sync.members[n]
                if m and Sync.Ready(m) and UnitIsConnected(u) then
                    m.unit = u
                    list[#list + 1] = m
                else
                    without[#without + 1] = { name = n, other = m and m.data and m.data ~= DATA, side = m and m.side and m.side ~= State.side }
                end
            end
        end
    end
    return list, without
end

-- Name of the player who computes the route: the leader of the group, or without FieldGuide the first name in order.
-- nil: that is us
function Sync.Chief()
    local list = Sync.List()
    if #list == 0 or UnitIsGroupLeader("player") then return nil end
    for _, m in ipairs(list) do if UnitIsGroupLeader(m.unit) then return m.name end end
    local first = UnitName("player")
    for _, m in ipairs(list) do if m.name < first then first = m.name end end
    return first ~= UnitName("player") and first or nil
end

function Sync.Roster()
    local here = {}
    for i = 1, 4 do
        local n = UnitExists("party" .. i) and UnitName("party" .. i)
        if n and not core.IsSecret(n) then here[n] = true end
    end
    for n in pairs(Sync.members) do if not here[n] then Sync.members[n] = nil end end
    local key = {}
    for n in pairs(here) do key[#key + 1] = n end
    table.sort(key)
    key = Sync.On() and table.concat(key, ",") or ""
    if key ~= Sync.key then
        Sync.key = key
        if key ~= "" then Sync.Hello(true) Sync.SendDone() Sync.SendLog() end
        ns.Fire("party")
    end
end

-- Yards to a member (nil when the game does not say)
function Sync.Distance(m)
    local ok, x, y, _, map = pcall(UnitPosition, m.unit)
    if not ok or type(x) ~= "number" or core.IsSecret(x) or not State.pos then return nil end
    if map ~= State.pos.m then return math.huge end
    return sqrt((x - State.x) ^ 2 + (y - State.y) ^ 2)
end

------------------------------------------------------------------------
-- One snapshot for the whole party: the lowest level, the quests of everybody
------------------------------------------------------------------------
function Sync.Merge(S)
    local list = Sync.List()
    if #list == 0 then return S end
    local me = { level = S.level, xp = S.xp, race = S.race, class = S.class, side = S.side, log = S.log, done = S.done, doneCount = S.doneCount }
    local who = { me }
    for _, m in ipairs(list) do who[#who + 1] = m end
    local low, all, count = me, {}, 0
    for _, p in ipairs(who) do
        if p.level < low.level or p.level == low.level and (p.xp or 0) < (low.xp or 0) then low = p end
        for id in pairs(p.log) do all[id] = true end
        count = count + p.doneCount
    end
    local log, own = {}, 0
    for id in pairs(all) do
        local q = Quests.Get(id)
        if q then
            local l = { complete = true, obj = {} }
            for i in ipairs(q.objs) do l.obj[i] = 1 end
            for _, p in ipairs(who) do
                local pl = p.log[id]
                if pl then
                    if not pl.complete then l.complete = false end
                    for i in ipairs(q.objs) do l.obj[i] = min(l.obj[i], pl.complete and 1 or pl.obj[i] or 0) end
                elseif not p.done(id) then
                    if Planner.CanTake(q, p, low.level) then l.missing = true else l.apart = true end
                end
            end
            log[id] = l
            if l.apart then own = own + 1 end
        end
    end
    local G = {}
    for k, v in pairs(S) do G[k] = v end
    G.level, G.xp, G.log, G.who, G.doneCount = low.level, low.xp or 0, log, who, count
    G.done = function(id)
        for _, p in ipairs(who) do if not p.done(id) then return false end end
        return true
    end
    G.group = S.group or #who >= 3
    G.hearth = nil           -- everybody travels together
    return G
end
