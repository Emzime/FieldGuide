-- Takes the quests of the route and hands in the finished ones by itself when the player talks to somebody.
-- Any other quest is left to the player. Shift held down: nothing is done.
local core = select(2, ...)
local ns = core.Leveling.module
local Guide = ns.Guide
local Secret = core.IsSecret

local Auto = {}
ns.Auto = Auto

local open              -- window of the game under way: the event that opened it
local tried = {}        -- quest -> time it was last chosen in a list

-- Is the quest one that the route takes from here on?
function Auto.Wanted(id)
    local plan = Guide.plan
    if not plan then return false end
    for i = plan.at, #plan.steps do
        local s = plan.steps[i]
        if s.kind == "accept" and s.q.id == id then return not (ns.Opt().escort and Guide.Blocked(id)) end
    end
    return false
end

-- Finished and in the quest log (gifts and exchanges that never enter the log are the player's business)
function Auto.Finished(id)
    if ns.Char().skipped[id] or not C_QuestLog.GetLogIndexForQuestID(id) then return false end
    -- A quest without objectives (a letter to bring, for example) is finished as soon as it is taken
    local l = ns.State.log and ns.State.log[id]
    return (C_QuestLog.IsComplete(id) or l and l.complete) and true or false
end

local function Id(id)
    if Secret(id) or not id or id == 0 then return nil end
    return id
end
-- Once in a while for the same quest: a list that comes back must not turn in circles
local function Fresh(id)
    local now = GetTime()
    if tried[id] and now - tried[id] < 3 then return false end
    tried[id] = now
    return true
end

local function List(finished, offered, Hand, Take)
    local o = ns.Opt()
    if o.autoTurnin then
        for _, e in ipairs(finished) do if Id(e[1]) and Auto.Finished(e[1]) and Fresh(e[1]) then Hand(e[2]) return end end
    end
    if o.autoAccept then
        for _, e in ipairs(offered) do if Id(e[1]) and Auto.Wanted(e[1]) and Fresh(e[1]) then Take(e[2]) return end end
    end
end

local DO = {
    GOSSIP_SHOW = function()
        local a, b = {}, {}
        for _, q in ipairs(C_GossipInfo.GetActiveQuests() or {}) do a[#a + 1] = { q.questID, q.questID } end
        for _, q in ipairs(C_GossipInfo.GetAvailableQuests() or {}) do b[#b + 1] = { q.questID, q.questID } end
        List(a, b, C_GossipInfo.SelectActiveQuest, C_GossipInfo.SelectAvailableQuest)
    end,
    QUEST_GREETING = function()
        local a, b = {}, {}
        for i = 1, GetNumActiveQuests() do a[i] = { GetActiveQuestID(i), i } end
        for i = 1, GetNumAvailableQuests() do b[i] = { (select(5, GetAvailableQuestInfo(i))), i } end
        List(a, b, SelectActiveQuest, SelectAvailableQuest)
    end,
    QUEST_DETAIL = function()
        local id = Id(GetQuestID())
        -- Already taken by the game itself when it accepts on its own
        if id and ns.Opt().autoAccept and not (QuestGetAutoAccept and QuestGetAutoAccept()) and Auto.Wanted(id) then
            open = nil
            AcceptQuest()
        end
    end,
    QUEST_PROGRESS = function()
        local id = Id(GetQuestID())
        if id and ns.Opt().autoTurnin and Auto.Finished(id) and IsQuestCompletable() and (GetQuestMoneyToGet() or 0) == 0 then CompleteQuest() end
    end,
    QUEST_COMPLETE = function()
        local id = Id(GetQuestID())
        local n = GetNumQuestChoices()
        -- A choice between rewards is the player's, and so is a quest that costs money
        if id and ns.Opt().autoTurnin and Auto.Finished(id) and n <= 1 and (GetQuestMoneyToGet() or 0) == 0 then
            open = nil
            GetQuestReward(n)
        end
    end,
}

local function Run()
    if open and Guide.on and not IsShiftKeyDown() then DO[open]() end
end

local f = CreateFrame("Frame")
for e in pairs(DO) do f:RegisterEvent(e) end
f:RegisterEvent("QUEST_FINISHED")
f:RegisterEvent("GOSSIP_CLOSED")
f:SetScript("OnEvent", function(_, event)
    if not DO[event] then
        if (event == "GOSSIP_CLOSED") == (open == "GOSSIP_SHOW") then open = nil end
        return
    end
    open = event
    -- After the windows of the game have done their own work
    C_Timer.After(0, function() if open == event then Run() end end)
end)
-- The route has changed while the window is open (follow-up of a quest just handed in, everybody ready for an escort)
local known
ns.On("update", function()
    if open and (open == "QUEST_DETAIL" or Guide.plan ~= known) then known = Guide.plan Run() end
end)
