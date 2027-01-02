-- The guide itself: holds the route, follows the player, moves on when a step is done, computes again when life differs from the plan
local ns = select(2, ...).Leveling.module
local core, L = ns.core, ns.L
local World, Quests, Planner, Path, State, Sync = ns.World, ns.Quests, ns.Planner, ns.Path, ns.State, ns.Sync
local floor, max, min, sqrt, huge = math.floor, math.max, math.min, math.sqrt, math.huge

local Guide = { waiting = {}, legs = {} }
ns.Guide = Guide

local AHEAD = 100          -- steps kept: the whole tour, so that the guide never waits for a computation
local SOON = 8             -- those compared to tell what a new route changes
local AGAIN = 75           -- seconds between two checks of the whole route
local OFF = 45             -- yards away from the path before a new one is drawn
local TOGETHER = 60        -- yards: "everybody is here"
local AROUND = 600         -- yards: quests handed in this close come before an escort

local function Dist(a, b)
    if not a or not b or a.m ~= b.m then return huge end
    return sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2)
end
Guide.Dist = Dist

function Guide.Step() return Guide.plan and Guide.plan.steps[Guide.plan.at] end

------------------------------------------------------------------------
-- Is a step done, for one player
------------------------------------------------------------------------
-- true: done, false: not yet, nil: this player cannot do it any more (quest given up)
local function DoneFor(s, p)
    -- A dungeon run: once the player has been inside and is out, or past the level the route reaches with it
    if s.kind == "dungeon" then return p.level >= (s.toLevel or 0) or (p == State and ns.Route.RunDone(s.run)) end
    if s.kind == "grind" then
        -- A session under world buffs ends with its time, or with the buffs
        if s.buffEnd and (GetTime() >= s.buffEnd or not State.WorldBuffs()) then return true end
        return p.level >= s.toLevel
    end
    local id = s.q.id
    if p.done(id) then return true end
    local l = p.log[id]
    if s.kind == "accept" then return l ~= nil end
    if not l then return nil end
    if s.kind == "objective" then return l.complete or (l.obj[s.obj] or 0) >= 1 end
    if not l.complete then return nil end
    return false
end
Guide.DoneFor = DoneFor

-- Done for everybody? The names of those still at it are kept for display
local function Done(s, note)
    if s.kind == "flight" or s.kind == "bind" then          -- everybody learns his own, binds his own
        if note then Guide.waiting, Guide.mine = {}, false end
        if s.kind == "bind" then return ns.Route.BindDone(s) end
        return ns.Flights.Done(s)
    end
    local mine = DoneFor(s, State)
    local wait = {}
    for _, m in ipairs(Sync.List()) do
        local d = DoneFor(s, m)
        if d == false then wait[#wait + 1] = m.name
        elseif d == nil and Planner.CanTake(s.q, m) then wait[#wait + 1] = m.name end
    end
    if note then Guide.waiting = wait Guide.mine = mine end
    if mine == nil then return #wait == 0 and "lost" or false end
    return mine and #wait == 0
end

------------------------------------------------------------------------
-- Escorts and timed quests: never started before everybody is ready
------------------------------------------------------------------------
-- Reasons not to start the quest now: { { name, "turnin" | "far" | "missing", quest id }, ... }; nil when it can start
function Guide.Blocked(id)
    local q = Quests.Get(id)
    if not q or not Planner.Together(q) or not Sync.On() then return nil end
    local list = Sync.List()
    if #list == 0 then return nil end
    local why = {}
    local giver = Planner.Nearest(q.starts, State.pos)
    local function Check(name, p, m)
        if p.done(id) or not Planner.ForMe(q, p) then return end
        -- Quests that must be handed in before this one can be taken
        for _, set in ipairs({ q.all, q.any }) do
            local ok, held = set == q.any and #set > 0 and false or true, nil
            for _, need in ipairs(set) do
                if set == q.any then ok = ok or p.done(need) held = held or (p.log[need] and need)
                elseif not p.done(need) then why[#why + 1] = { name, p.log[need] and "turnin" or "missing", need } return end
            end
            if not ok then why[#why + 1] = { name, held and "turnin" or "missing", held or set[1] } return end
        end
        -- Quests ready to be handed in close by
        for other, l in pairs(p.log) do
            local o = l.complete and other ~= id and Quests.Get(other)
            local e = o and Planner.Nearest(o.ends, giver)
            if e and Dist(e, giver) < AROUND then why[#why + 1] = { name, "turnin", other } return end
        end
        if m and not p.log[id] then
            local d = Sync.Distance(m)
            if d and d > TOGETHER then why[#why + 1] = { name, "far" } end
        end
    end
    Check(UnitName("player"), State)
    for _, m in ipairs(list) do Check(m.name, m, m) end
    return #why > 0 and why or nil
end

function Guide.ReasonText(r)
    if r[2] == "far" then return L["%s is too far away"]:format(r[1]) end
    return (r[2] == "turnin" and L["%s has not handed in “%s”"] or L["%s has not done “%s”"]):format(r[1], Quests.Title(r[3]))
end

-- The Accept button of the quest window stays off until everybody is ready
local locked
function Guide.CheckAccept()
    local b = QuestFrameAcceptButton
    if not b then return end
    local shown = QuestFrameDetailPanel and QuestFrameDetailPanel:IsVisible()
    local id = shown and GetQuestID and GetQuestID()
    local why = id and not core.IsSecret(id) and ns.Opt().escort and Guide.Blocked(id)
    if why then
        if b:IsEnabled() then b:Disable() end
        if locked ~= id then
            core.Alerts:Show("tool", L["Do not start this quest yet"], Guide.ReasonText(why[1]))
        end
        locked = id
    elseif locked then
        if shown then
            b:Enable()
            if id == locked then core.Alerts:Show("new", L["Everybody is ready"], Quests.Title(id)) end
        end
        locked = nil
    end
end

------------------------------------------------------------------------
-- Computing the route
------------------------------------------------------------------------
local number = 0
local asked, askedAt, inherit
-- soft: wait a moment, several events often come together
function Guide.Replan(why, now)
    asked = why or "?"
    askedAt = GetTime() + (now and 0 or 0.8)
    if why == "asked" or why == "mode" then ns.Fire("update") end
end

-- Answer to the player who asked for a new route or changed the style: how much of the route is new
local TOLD = 8      -- seconds on screen
function Guide.Tell(old, steps)
    local function Key(s) return s.kind .. (s.q and s.q.id or s.camp or 0) .. "." .. (s.obj or 0) end
    local had, new = {}, 0
    if old then for i = old.at, min(#old.steps, old.at + 2 * SOON) do had[Key(old.steps[i])] = true end end
    for i = 1, min(#steps, SOON) do if not had[Key(steps[i])] then new = new + 1 end end
    Guide.told = { text = new > 0 and L["Route recomputed: %d new steps"]:format(new) or L["Route recomputed: it was already the best one"], till = GetTime() + TOLD }
end
-- Heading of the next steps: the answer above for a moment, otherwise the style in use
function Guide.Heading()
    -- The searches made in the background are not announced
    if Guide.computing and (Guide.wanted or not Guide.Step()) or asked == "asked" or asked == "mode" then return L["Computing the route..."] end
    if Guide.told and GetTime() < Guide.told.till then return Guide.told.text, true end
    local style = L["ROUTE_" .. ns.Route.Style()]
    return L["Route ahead"] .. (Guide.chief and "" or "  -  " .. style)
end

-- A flight master nearby that is not known yet goes in front of the route
function Guide.CheckFlight(quiet)
    local plan = Guide.plan
    if not plan or State.inside or State.paused or Guide.flying or State.level >= Quests.MAX_LEVEL then return end
    local cur, s = Guide.Step(), ns.Flights.Step() or ns.Route.BindStep()
    if cur and (cur.kind == "flight" or cur.kind == "bind") then
        if not quiet and Done(cur) then Guide.Advance() end
    elseif s then
        table.insert(plan.steps, plan.at, s)
        if not quiet then
            Guide.NewStep()
            ns.Fire("update")
        end
    end
end

local function SetPlan(plan)
    local before = Guide.Step()
    Guide.plan = plan
    Guide.computedAt = GetTime()
    Guide.Advance()
    Guide.CheckFlight(true)
    local s = Guide.Step()
    if not (before and s and before.kind == s.kind and before.q == s.q and before.obj == s.obj and before.place == s.place) then Guide.NewStep() end
    ns.Fire("update")
end

-- What only needs the tour under way to be brought up to date; anything else compares it with other tours,
-- and so does a tour that comes to its end
local LIGHT = { log = true, time = true, zone = true, party = true, after = true, next = true, lost = true, skip = true }
local FULL = 300        -- seconds between two complete searches
local function Compute()
    local why = asked
    local light = LIGHT[why] and Guide.plan and #Guide.plan.steps - Guide.plan.at > 5 and GetTime() - (Guide.searchedAt or -FULL) < FULL and true or false
    -- A complete search goes on: it will be brought up to date when it ends
    if light and Guide.computing == "search" and why ~= "skip" then asked, Guide.late = nil, true return end
    asked = nil
    if State.inside or not State.pos or not State.pos.h then return end
    if State.level >= Quests.MAX_LEVEL then Guide.plan = nil ns.Fire("update") return end
    local S = Sync.Merge(State.Snapshot())
    local cur = Guide.Step()
    -- The flight master is no part of the route itself: what comes after him is
    if cur and (cur.kind == "flight" or cur.kind == "bind") then cur = Guide.plan.steps[Guide.plan.at + 1] end
    if why == "asked" then ns.Flights.Restore() State.noCamp = nil end
    if why == "asked" or why == "mode" or inherit then ns.Tour.Forget() end
    local first, keep
    -- "Stay in the zone": the zone to finish is the one of the step under way after a change of leader, the player's
    -- own when he chooses the style or asks for a new route
    if inherit and cur then S.zone = World.Zone(cur.place)
    elseif why == "mode" or why == "asked" then S.zone = World.Zone(State.pos) end
    if cur then
        -- Asked by the player: a fresh start, without any preference for the present step
        keep = why ~= "mode" and why ~= "asked" and { kind = cur.kind, id = cur.q and cur.q.id, obj = cur.obj } or nil
        -- What has been started is finished: always after a change of leader, otherwise when the player is at work
        local at = Dist(State.pos, cur.place) < max(150, (cur.place.r or 0) + 60)
        local done = cur.kind ~= "grind" and Done(cur)
        if done == false and (inherit or at) and why ~= "skip" and why ~= "mode" and why ~= "asked" and not (cur.q and S.skipped[cur.q.id]) then first = cur end
    end
    local boost = inherit and 1.6 or (S.who and 1.25 or 1)
    inherit = nil
    -- Nothing to show: a first draft at once, the search follows
    local quick = not Guide.Step()
    Guide.computing = light and "light" or quick and "quick" or "search"
    Guide.late = nil
    Guide.wanted = why == "asked" or why == "mode"
    Path.Job("plan", function(tick)
        Planner.T.started = boost
        if quick then return (Planner.Draft(S, 20, tick, keep, first)) end
        return (Planner.Route(S, AHEAD, tick, keep, first, light))
    end, function(steps)
        if Guide.computing == "search" then Guide.searchedAt = GetTime() end
        Guide.computing = nil
        if quick then Guide.Replan("search", true)
        elseif Guide.late then Guide.Replan("after") end
        if Sync.Chief() then return end          -- somebody else leads by now
        State.char.zone = steps[1] and steps[1].zone or S.zone
        if why == "mode" or why == "asked" then Guide.Tell(Guide.plan, steps) end
        number = max(number, Guide.plan and Guide.plan.number or 0) + 1
        SetPlan({ number = number, steps = steps, at = 1 })
        if Sync.On() then Guide.plan.sent = Guide.plan.at Sync.SendPlan(Guide.plan) end
    end)
end

-- Route received from the chief
ns.On("plan", function(plan)
    if Guide.plan and Guide.plan.from == plan.from and plan.number < Guide.plan.number then return end
    SetPlan(plan)
end)

-- Party changed, or a member moved on
local chief
ns.On("party", function()
    local c = Sync.Chief()
    if c ~= chief then
        -- The new leader takes over: same step, same quests under way, the route computed again with everybody
        if not c then
            inherit = Guide.plan ~= nil and chief ~= nil
            Guide.Replan("leader", true)
        end
        chief = c
        Guide.chief = c
        if Guide.plan then Guide.plan.from = nil end
        if c then Sync.AskPlan() end
        Planner.Forget()
    end
    if not c then Guide.Replan("party") end
    if Sync.answer and not c and Guide.plan then Sync.answer = nil Sync.SendPlan(Guide.plan) end
    Guide.Advance()
end)
ns.On("replan", function(why) if not chief then Guide.Replan(why) end end)

local style, avoid
ns.On("options", function()
    if avoid ~= nil and avoid ~= ns.Opt().avoid and Guide.on then Guide.FindWay() end
    avoid = ns.Opt().avoid
    local m = ns.Opt().mode .. ":" .. ns.Route.Style() .. ":" .. tostring(ns.Opt().bashing)
    if style and style ~= m and Guide.on and not chief then Guide.Replan("mode", true) end
    style = m
end)

-- The leader shares each quest he takes with the group (the option allowing), a moment later: the log must hold it
function Guide.Share(a, b)
    if ns.Opt().autoShare == false or chief or not ns.Route.Grouped() or not C_Timer then return end
    -- QUEST_ACCEPTED gives the quest id, alone or after the log index, depending on the client
    local id = b or a
    if core.IsSecret(id) or type(id) ~= "number" or id == 0 then return end
    C_Timer.After(0.6, function()
        local index = C_QuestLog and C_QuestLog.GetLogIndexForQuestID and C_QuestLog.GetLogIndexForQuestID(id)
        if not index then return end
        local pushable = true
        if C_QuestLog.IsPushableQuest then
            local ok, v = pcall(C_QuestLog.IsPushableQuest, id)
            pushable = ok and v and true or false
        end
        if not pushable then return end
        if C_QuestLog.SetSelectedQuest then pcall(C_QuestLog.SetSelectedQuest, id) end
        if SelectQuestLogEntry then pcall(SelectQuestLogEntry, index) end
        if GetQuestLogPushable then
            local ok, v = pcall(GetQuestLogPushable)
            if ok and not v then return end
        end
        if QuestLogPushQuest then pcall(QuestLogPushQuest) end
    end)
end

function Guide.Skip()
    local s = Guide.Step()
    if not s then return end
    if s.kind == "flight" or s.kind == "bind" then          -- his own, also in a group
        if s.kind == "bind" then ns.Route.SkipBind(s) else ns.Flights.Skip(s) end
        Guide.Advance()
        return
    end
    if chief then return end
    if s.kind == "dungeon" then
        -- Left out: counted as run, the route goes on without it
        local c = ns.Char()
        c.runs = c.runs or {}
        if s.m then c.runs[s.m] = true end
        Guide.Advance()
        return
    end
    if s.q then State.char.skipped[s.q.id] = true else
        if s.npc then State.NoCamp(s.npc) end
        local p = Guide.plan
        p.at = p.at + 1
        while p.steps[p.at] and p.steps[p.at].kind == "grind" and p.steps[p.at].npc == s.npc do p.at = p.at + 1 end
    end
    Guide.Replan("skip", true)
end
function Guide.Unskip(id) State.char.skipped[id] = nil Guide.Replan("skip", true) end

------------------------------------------------------------------------
-- Following the player
------------------------------------------------------------------------
function Guide.Advance()
    local p = Guide.plan
    if not p then Guide.waiting = {} return end
    local from = p.at
    while p.steps[p.at] do
        local d = Done(p.steps[p.at], true)
        if d == "lost" then
            if not chief then Guide.Replan("lost") end
            break
        elseif not d then break end
        p.at = p.at + 1
    end
    if p.at ~= from then
        local s = Guide.stepAt
        if s and s.arrived and s.planned then State.Learn(GetTime() - s.arrived, s.planned) end
        if s then State.Timing(s) end
        if not chief then Guide.Replan("next") end
        -- The party only has the first steps of the tour: it gets the following ones in time
        if Sync.On() and not chief and p.at - (p.sent or 1) >= 4 then
            p.sent = p.at
            Sync.SendPlan(p)
        end
        Guide.NewStep()
    end
    ns.Fire("update")
end

-- The quest of the step followed in the game's quest log, so the game shows its area on the map (option)
function Guide.Follow(s)
    if ns.Opt().superTrack == false or not (s and s.q) or not (State.log and State.log[s.q.id]) then return end
    local id = s.q.id
    if C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then pcall(C_SuperTrack.SetSuperTrackedQuestID, id) end
    if C_QuestLog and C_QuestLog.SetSelectedQuest then pcall(C_QuestLog.SetSelectedQuest, id) end
end

function Guide.NewStep()
    local s = Guide.Step()
    Guide.stepAt = { planned = s and s.kind == "objective" and s.work / (State.pace > 0 and State.pace or 1) or nil,
        step = s, start = GetTime(), level = State.level, travel = s and s.travel, work = s and s.work }
    if ns.Mark then ns.Mark.Refresh() end
    Guide.Follow(s)
    Guide.legs, Guide.leg = {}, nil
    if s then Guide.FindWay(true) end
end

-- Legs of the trip to the step, the walking paths computed one after the other
function Guide.FindWay(all)
    local s = Guide.Step()
    if not s or not State.pos or not State.pos.h then return end
    local legs = World.Legs(World.From(State.pos, State.speed), s.place)
    if s.hearth and State.HearthReady() then
        local h = State.HearthReady()
        legs = World.Legs(World.From(h, State.speed), s.place)
        table.insert(legs, 1, { how = "hearth", to = h })
    end
    if #legs == 0 then legs = { { how = "walk", to = s.place } } end
    Guide.legs, Guide.at, Guide.wayAt = legs, 1, GetTime()
    local hostile = State.side == 1 and 128 or 64
    local x, y, m = State.x, State.y, State.pos.m
    Path.Job("path", function(tick)
        ns.Harvest.near = {}
        for i, leg in ipairs(legs) do
            if leg.how == "walk" and leg.to.m == m then
                -- Close enough to see it: a straight line does
                if sqrt((leg.to.x - x) ^ 2 + (leg.to.y - y) ^ 2) > 5 then
                    leg.path = ns.Harvest.Way(m, x, y, leg.to.x, leg.to.y, hostile, tick)
                end
                if i == 1 then ns.Fire("path") end
            end
            x, y, m = leg.to.x, leg.to.y, leg.to.m
        end
        -- Where the step keeps the player a while (creatures to kill, things to pick up): the nodes around it as well
        if s.kind == "objective" or s.kind == "grind" then ns.Harvest.Around(s.place) end
        return true
    end, function() ns.Fire("path") end)
end

-- Nearest point of a path: index of its segment, position on it, yards off, yards left
function Guide.Along(path, x, y)
    local p, best, bi, bx, by = path.pts, huge, 1, nil, nil
    for i = 1, #p - 3, 2 do
        local ax, ay, dx, dy = p[i], p[i + 1], p[i + 2] - p[i], p[i + 3] - p[i + 1]
        local n = dx * dx + dy * dy
        local t = n > 0 and max(0, min(1, ((x - ax) * dx + (y - ay) * dy) / n)) or 0
        local qx, qy = ax + dx * t, ay + dy * t
        local d = (qx - x) ^ 2 + (qy - y) ^ 2
        -- On a tie the later part wins: the path never leads back
        if d <= best + 4 then best, bi, bx, by = min(best, d), i, qx, qy end
    end
    local left, px, py = 0, bx, by
    for i = bi + 2, #p, 2 do
        left = left + sqrt((p[i] - px) ^ 2 + (p[i + 1] - py) ^ 2)
        px, py = p[i], p[i + 1]
    end
    return bi, bx, by, sqrt(best), left
end

-- Leg under way, distance left, seconds left; called several times a second
function Guide.Track()
    local s = Guide.Step()
    if not s or not State.pos then Guide.leg = nil return end
    if UnitOnTaxi and UnitOnTaxi("player") then Guide.flying, Guide.leg = true, nil return end
    if Guide.flying then Guide.flying = nil Guide.FindWay() end
    local legs = Guide.legs
    local leg = legs[Guide.at or 1]
    if not leg then return end
    if leg.how == "hearth" then
        if Dist(State.pos, leg.to) < 150 then Guide.at = Guide.at + 1 leg = legs[Guide.at] end
    elseif leg.how == "walk" and legs[Guide.at + 1] and Dist(State.pos, leg.to) < 12 then
        Guide.at = Guide.at + 1
        leg = legs[Guide.at]
    elseif leg.how ~= "walk" then
        -- Landed on the other side, or walked away from the flight master
        local prev = legs[Guide.at - 1]
        if Dist(State.pos, leg.to) < 200 and Dist(State.pos, leg.to) < Dist(State.pos, prev and prev.to) then
            Guide.at = Guide.at + 1
            leg = legs[Guide.at]
            Guide.FindWay()
            leg = Guide.legs[1]
        elseif prev and Dist(State.pos, prev.to) > 70 and leg.how == "fly" then
            Guide.FindWay()
            leg = Guide.legs[1]
        end
    end
    Guide.leg = leg
    if not leg then return end
    local straight = Dist(State.pos, leg.to)
    Guide.left = straight < huge and straight or nil
    Guide.seg = nil
    if leg.path then
        local i, x, y, off, left = Guide.Along(leg.path, State.x, State.y)
        if off > OFF and GetTime() - (Guide.wayAt or 0) > 3 and not Path.Busy("path") then
            Guide.FindWay()
        else
            Guide.seg, Guide.sx, Guide.sy, Guide.left = i, x, y, off + left
        end
    elseif leg.how == "walk" and straight == huge and GetTime() - (Guide.wayAt or 0) > 5 and not Path.Busy("path") then
        Guide.FindWay()          -- changed continent some other way
    end
    -- Time left: this leg, then the others
    local t = (Guide.left or 0) / State.speed
    for i = (Guide.at or 1) + 1, #legs do
        local g = legs[i]
        t = t + (g.how == "walk" and g.path and g.path.len / State.speed or g.how == "fly" and 60 or g.how == "ride" and 180 or 10)
    end
    Guide.eta = t
    if not Guide.stepAt.arrived and #legs == Guide.at and straight < max(30, s.place.r or 0) then Guide.stepAt.arrived = GetTime() end
end

function Guide.AtWork()
    local s = Guide.Step()
    return s and (s.kind == "objective" or s.kind == "grind") and Dist(State.pos, s.place) < max(40, (s.place.r or 40))
end

-- Point to walk to right now, some yards ahead on the path: for the arrow
function Guide.Ahead(yards)
    local leg = Guide.leg
    if not leg or leg.how ~= "walk" or leg.to.m ~= (State.pos and State.pos.m) then return nil end
    if not (leg.path and Guide.seg) then return leg.to.x, leg.to.y end
    local p, x, y = leg.path.pts, Guide.sx, Guide.sy
    for i = Guide.seg + 2, #p, 2 do
        local d = sqrt((p[i] - x) ^ 2 + (p[i + 1] - y) ^ 2)
        if d >= yards then return x + (p[i] - x) * yards / d, y + (p[i + 1] - y) * yards / d end
        yards, x, y = yards - d, p[i], p[i + 1]
    end
    return x, y
end

------------------------------------------------------------------------
-- Words
------------------------------------------------------------------------
function Guide.Title(s)
    if s.kind == "flight" then return L["Flight point: %s"]:format(ns.Flights.Name(s)) end
    if s.kind == "bind" then return L["Hearthstone: %s"]:format(Quests.Npc(s.npc)) end
    if s.kind == "grind" then return L["Kill creatures: %s"]:format(Quests.Npc(s.npc)) end
    if s.kind == "dungeon" then
        local r = ns.Route.Run(s.run)
        return L["Dungeon: %s"]:format(r and ns.Route.RunName(r) or "?")
    end
    return Quests.Title(s.q.id)
end
function Guide.Text(s)
    if s.kind == "flight" then return L["Talk to the flight master to learn this flight point"] end
    if s.kind == "bind" then return L["Make this inn your home: the route comes back here"] end
    if s.kind == "accept" then return L["Take the quest from %s"]:format(Quests.PointName(s.place)) end
    if s.kind == "turnin" then return L["Hand in to %s"]:format(Quests.PointName(s.place)) end
    if s.kind == "dungeon" then
        -- The quests of the log it finishes
        local text = L["Clear the dungeon: the quests of your log for it are done inside"]
        for _, id in ipairs(s.quests or {}) do
            if State.log[id] then text = text .. "\n- " .. Quests.Title(id) end
        end
        return text
    end
    if s.kind == "grind" then
        local text = L["Until level %d (creatures of level %d)"]:format(s.toLevel, s.level)
        if s.buffEnd then
            local left = State.WorldBuffs()
            text = text .. "\n" .. L["World buffs: %s left"]:format(ns.Panel.Duration(left or 0))
        end
        return text
    end
    local l = State.log[s.q.id]
    local live = l and l.text and l.text[s.obj]
    local extra = l and l.extra and "\n" .. table.concat(l.extra, "\n") or ""
    if live then return live .. extra end
    if extra ~= "" then return Guide.Need(s) .. extra end
    return Guide.Need(s)
end
function Guide.Need(s)
    local o = s.q.objs[s.obj]
    if o.kind == "kill" then return ("%s x%d"):format(Quests.Npc(o.target), o.n) end
    if o.kind == "loot" or o.kind == "gather" then
        local n = core.GetItemInfo(o.target)       -- nil the first time: the game sends it a moment later
        return n and ("%s x%d"):format(n, o.n) or L["Go to the marked place"]
    end
    if o.kind == "object" then return ("%s x%d"):format(Quests.Object(o.target), o.n) end
    if o.kind == "talk" then return L["Talk to %s"]:format(Quests.Npc(o.target)) end
    return L["Go to the marked place"]
end

local function PortName(p)
    if p.taxi then
        local n = State.char.taxiNames and State.char.taxiNames[p.taxi]
        if n then return n end
    end
    local a = p.area and C_Map.GetAreaInfo and C_Map.GetAreaInfo(p.area)
    if a and not core.IsSecret(a) then return a end
    return p.name or ns.Draw.ZoneOf(p.m, p.x, p.y) or "?"
end
-- What to do to follow the present leg; nil for a plain walk to the step
function Guide.LegText()
    if Guide.flying then return L["In flight"] end
    local leg, nxt = Guide.leg, Guide.legs[(Guide.at or 1) + 1]
    if not leg then return nil end
    if leg.how == "hearth" then return L["Use your hearthstone"] end
    if leg.how == "fly" then return L["Fly to %s"]:format(PortName(leg.to)) end
    if leg.how == "ride" then return L["Board for %s"]:format(PortName(leg.to)) end
    if nxt and nxt.how == "fly" then return L["Go to the flight master, then fly to %s"]:format(PortName(nxt.to)) end
    if nxt and nxt.how == "ride" then return L["Go to the crossing, then board for %s"]:format(PortName(nxt.to)) end
end

------------------------------------------------------------------------
-- Life
------------------------------------------------------------------------
local function OnEvent(_, event, ...)
    if not Guide.on then return end          -- everything is read again when the guide starts
    if event == "CHAT_MSG_ADDON" then Sync.Receive(...) return end
    if event == "PLAYER_XP_UPDATE" or event == "PLAYER_LEVEL_UP" then
        local before = State.level
        State.Moved()
        -- The level given by the game may come a moment late
        C_Timer.After(0, function()
            State.XPChanged()
            if State.level > before then
                Planner.Forget()
                if Sync.On() then Sync.Hello() end
                ns.Fire("replan", "level")
            end
            Guide.Advance()
        end)
    elseif event == "QUEST_TURNED_IN" then
        local id, xp = ...
        State.TurnedIn(id, xp)
        Sync.TurnedIn(id)
        State.dirty = true
    elseif event == "QUEST_LOG_UPDATE" or event == "UNIT_QUEST_LOG_CHANGED" or event == "QUEST_ACCEPTED" or event == "QUEST_REMOVED" then
        State.dirty = true
        if event == "QUEST_ACCEPTED" then Guide.Share(...) end
    elseif event == "ZONE_CHANGED_NEW_AREA" or event == "PLAYER_ENTERING_WORLD" then
        ns.Fire("replan", "zone")
    elseif event == "GROUP_ROSTER_UPDATE" or event == "PARTY_LEADER_CHANGED" then
        State.roster = true
    elseif event:find("TALENT", 1, true) or event == "PLAYER_SPECIALIZATION_CHANGED" then
        State.ReadSpec()
    elseif event == "TAXIMAP_OPENED" then
        State.LearnTaxi()
    elseif event == "ENCOUNTER_END" then
        local fight, name, _, _, won = ...
        if not core.IsSecret(fight) and won == 1 then ns.Dungeon.Won(fight, name) end
    elseif event == "HEARTHSTONE_BOUND" then
        State.Bound()
    elseif event == "BAG_UPDATE_DELAYED" then
        -- A library book picked up or handed in: its quest is offered, or no more
        local _, key = State.Books()
        if key ~= State.bookKey then State.bookKey = key ns.Fire("replan", "books") end
    end
end

local EVENTS = { "CHAT_MSG_ADDON", "PLAYER_XP_UPDATE", "PLAYER_LEVEL_UP", "QUEST_TURNED_IN", "QUEST_LOG_UPDATE", "UNIT_QUEST_LOG_CHANGED",
    "QUEST_ACCEPTED", "QUEST_REMOVED", "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD", "GROUP_ROSTER_UPDATE", "PARTY_LEADER_CHANGED",
    "TAXIMAP_OPENED", "HEARTHSTONE_BOUND", "ENCOUNTER_END", "ACTIVE_TALENT_GROUP_CHANGED", "PLAYER_SPECIALIZATION_CHANGED", "PLAYER_TALENT_UPDATE", "BAG_UPDATE_DELAYED" }

local slow, fast = 0, 0
local function OnUpdate(_, elapsed)
    fast, slow = fast + elapsed, slow + elapsed
    if fast >= 0.1 then
        fast = 0
        local x, y = State.x, State.y
        if State.ReadPos() then
            if x ~= State.x or y ~= State.y then State.Moved() end
            if State.pos and State.pos.m then ns.Mesh.Track(State.pos.m, State.x, State.y) end
            Guide.Track()
        else
            Guide.leg = nil
        end
        ns.Fire("move")
    end
    -- The quest log at once, a few times a second: a step done is followed before the player has run a few yards
    if State.dirty and fast == 0 then
        State.dirty = nil
        local moved = State.ReadLog()
        if ns.Places.Learn() then moved = true end
        if moved then
            State.Moved()
            if Sync.On() then Sync.SendLog() end
            Guide.Advance()
            ns.Fire("replan", "log")
        end
    end
    if slow < 0.5 then return end
    State.Idle(slow)
    slow = 0
    -- The end of a killing session under world buffs comes with the clock, not with an event
    local cur = Guide.Step()
    if cur and cur.kind == "grind" and cur.buffEnd and Done(cur) then Guide.Advance() end
    State.Speed()
    Guide.CheckAccept()
    Guide.CheckFlight()
    if State.roster then State.roster = nil Sync.Roster() end
    if State.dirty then
        State.dirty = nil
        local moved = State.ReadLog()
        if ns.Places.Learn() then moved = true end
        if moved then
            State.Moved()
            if Sync.On() then Sync.SendLog() end
            Guide.Advance()
            ns.Fire("replan", "log")
        end
    end
    local now = GetTime()
    if Sync.On() then
        if now - (Sync.helloAt or 0) > 45 then Sync.Hello() end
        Sync.Flush()
        -- Somebody went silent, or came back: another chief may be needed
        if Sync.Chief() ~= chief then ns.Fire("party") end
    elseif chief then
        ns.Fire("party")
    end
    if (not chief or not Guide.plan) and State.pos and not State.inside and not State.paused and not Guide.flying then
        if not asked and now - (Guide.computedAt or 0) > AGAIN and not Guide.computing and not InCombatLockdown() then Guide.Replan("time") end
    end
    if asked and now >= askedAt and not chief then
        State.SeeInn()
        Compute()
    end
    ns.Fire("second")
end

function Guide.Start()
    if Guide.frame then
        Guide.frame:Show()
        Guide.on = true
        State.ReadXP()
        State.ReadDone()
        State.dirty = true
        Sync.key = nil
        Sync.Roster()
        Guide.Replan("start", true)
        ns.Fire("shown", true)
        return
    end
    State.Init()
    style, avoid = ns.Opt().mode, ns.Opt().avoid
    State.ReadPos()
    local f = CreateFrame("Frame")
    Guide.frame = f
    Guide.on = true
    if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then C_ChatInfo.RegisterAddonMessagePrefix("FGLVL") end
    for _, e in ipairs(EVENTS) do pcall(f.RegisterEvent, f, e) end
    f:SetScript("OnEvent", OnEvent)
    f:SetScript("OnUpdate", OnUpdate)
    Sync.Roster()
    Guide.Replan("start", true)
    ns.Fire("shown", true)
end
function Guide.Stop()
    if not Guide.frame then return end
    Guide.on = false
    Guide.frame:Hide()
    ns.Fire("shown", false)
end
