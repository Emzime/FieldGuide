-- Tracking panel: a left click on a quest opens the game's quest log on that quest, a right click places a map pin.
-- A quest that has not been taken yet is not in the log: both clicks place the pin.
-- On Forever the quest log is a part of the world map: opened by the code of an addon, the map would keep a trace of it and
-- have its pins blocked in the next fight. So the client opens the map, and a secure button lying over the line under the
-- mouse passes the click on to the title of the quest in the game's own log. Secure buttons cannot change during a fight:
-- the button exists on the screen only outside of them, and is never attached to the panel (it would lock it as well).
local core = select(2, ...)
local ns = core.Leveling.module
local L = ns.L
local Draw, Guide = ns.Draw, ns.Guide

local Log = {}
ns.QuestLog = Log

local cover             -- the secure button
local line              -- line of the panel under it

local function InLog(s) return s and s.q and C_QuestLog.GetLogIndexForQuestID(s.q.id) and true or false end
Log.InLog = InLog

-- Map with the quest log beside it, opened by the client itself
local function Open(map)
    if map and C_Map.OpenWorldMap then C_Map.OpenWorldMap(map) end
end

local function PlacePin(s)
    local id, u, v = Draw.MapOf(s.place.m, s.place.x, s.place.y)
    if id then core.PlacePin(id, u * 100, v * 100, Guide.Title(s), Guide.Text(s)) end
end

local function Away()
    line = nil
    if not cover or InCombatLockdown() then return end
    cover:ClearAllPoints()
    cover:SetSize(1, 1)
    cover:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", -50, -50)
end

local function Map(id)
    local map = GetQuestUiMapID and GetQuestUiMapID(id)
    if not map or map == 0 then map = C_QuestLog.GetNextWaypoint and C_QuestLog.GetNextWaypoint(id) end
    if not map or map == 0 then map = C_Map.GetBestMapForUnit("player") end
    return map
end

-- Button of the game that shows the quest: its title in the log, or its line in the game's tracker (also when that is hidden)
local function Target(id)
    local shown = QuestMapFrame and QuestMapFrame:IsVisible()
    local b = shown and QuestLogQuests_GetQuestButton and QuestLogQuests_GetQuestButton(id)
    if b then return b end
    for _, t in ipairs({ QuestObjectiveTracker or false, CampaignQuestObjectiveTracker or false }) do
        local block = t and t.GetExistingBlock and t:GetExistingBlock(id)
        if block and block.HeaderButton then return block.HeaderButton end
    end
end

local function Create()
    cover = CreateFrame("Button", "FieldGuideQuestLogButton", UIParent, "SecureActionButtonTemplate")
    cover:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    cover:SetAttribute("useOnKeyDown", false)
    cover:RegisterForDrag("LeftButton")
    -- The line below still knows that the mouse is on it
    if cover.SetPropagateMouseMotion then cover:SetPropagateMouseMotion(true) end
    cover:SetScript("PreClick", function(self, button)
        self:SetAttribute("type", nil)
        self:SetAttribute("clickbutton", nil)
        local s = line and line.step
        if button == "RightButton" then
            if s then PlacePin(s) end
            return
        end
        -- Shift and the like have another meaning for the game (link in the chat, quest followed or not)
        if InCombatLockdown() or IsModifierKeyDown() or not InLog(s) then return end
        local id = s.q.id
        C_QuestLog.SetSelectedQuest(id)
        Open(Map(id))
        local b = Target(id)
        if b then
            self:SetAttribute("clickbutton", b)
            self:SetAttribute("type", "click")
        end
    end)
    cover:SetScript("OnDragStart", function() local p = line and line.panel Away() if p then p:GetScript("OnDragStart")(p) end end)
    cover:SetScript("OnDragStop", function() local p = Log.panel p:GetScript("OnDragStop")(p) end)
    cover:SetScript("OnUpdate", function(self, e)
        self.wait = (self.wait or 0) - e
        if self.wait > 0 or not line then return end
        self.wait = 0.1
        if not line:IsVisible() or not line:IsMouseOver() then
            local was = line
            Away()
            was:GetScript("OnLeave")(was)
        end
    end)
    cover:RegisterEvent("PLAYER_REGEN_DISABLED")
    cover:RegisterEvent("PLAYER_REGEN_ENABLED")
    cover:SetScript("OnEvent", Away)
    RegisterStateDriver(cover, "visibility", "[combat] hide; show")
    Away()
end

-- Lays the button over a line, by its place on the screen
local function Cover(r)
    if InCombatLockdown() or not InLog(r.step) or InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled() then return end
    if not cover then Create() end
    local x, y, w, h = r:GetRect()
    if not x then return end
    local k = r:GetEffectiveScale() / UIParent:GetEffectiveScale()
    line = r
    cover:ClearAllPoints()
    cover:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x * k, y * k)
    cover:SetSize(w * k, h * k)
    cover:SetFrameStrata(r:GetFrameStrata())
    cover:SetFrameLevel(r:GetFrameLevel() + 3)
end

-- Makes a line of the panel answer to the mouse; its step is in r.step
function Log.Line(r, panel)
    Log.panel, r.panel = panel, panel
    r:EnableMouse(true)
    r:RegisterForDrag("LeftButton")
    r:SetScript("OnDragStart", function(self) self.dragged = true panel:GetScript("OnDragStart")(panel) end)
    r:SetScript("OnDragStop", function() panel:GetScript("OnDragStop")(panel) end)
    r:SetScript("OnEnter", function(self)
        local s = self.step
        if not s then return end
        self.hover:Show()
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText(Guide.Title(s), 1, 0.82, 0)
        GameTooltip:AddLine(Guide.Text(s), 1, 1, 1, true)
        local zone = Draw.ZoneOf(s.place.m, s.place.x, s.place.y)
        if zone then GameTooltip:AddLine(zone, 0.7, 0.7, 0.7) end
        if InLog(s) then
            GameTooltip:AddLine(L["Click to open the quest log on this quest."], 0.7, 0.7, 0.7, true)
            GameTooltip:AddLine(L["Right click: place a map pin."], 0.7, 0.7, 0.7)
        else
            GameTooltip:AddLine(L["Click to place a map pin."], 0.7, 0.7, 0.7)
        end
        GameTooltip:Show()
        if line ~= self then Cover(self) end
    end)
    r:SetScript("OnLeave", function(self)
        -- The button that has just come over the line takes the mouse from it
        if line == self and self:IsVisible() and self:IsMouseOver() then return end
        if line == self then Away() end
        self.hover:Hide()
        GameTooltip_Hide()
    end)
    r:SetScript("OnMouseDown", function(self) self.dragged = nil end)
    -- Only when the button is not there: a quest that is not in the log yet, a fight, or a mouse that has not moved since
    r:SetScript("OnMouseUp", function(self, button)
        local s = self.step
        if self.dragged or not s then return end
        if button == "RightButton" or button == "LeftButton" and not InLog(s) then PlacePin(s) return end
        if button ~= "LeftButton" then return end
        if InCombatLockdown() then core.FG:Print(L["Not during a fight."]) return end
        C_QuestLog.SetSelectedQuest(s.q.id)
        Open(Map(s.q.id))
    end)
end
