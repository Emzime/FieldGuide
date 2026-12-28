-- Puts the other quest trackers away while the guide is running: the game's own (ElvUI only dresses that one) and those of
-- any addon. They are recognised by their name, their file and the addon that made them; the player can point at the others.
local ADDON, core = ...
local ns = core.Leveling.module
local L = ns.L
local Guide = ns.Guide
local Secret = core.IsSecret
-- What the game says about a frame can be a secret value, which an addon may neither compare nor test: nothing then
local function V(v) if Secret(v) then return nil end return v end

local Trackers = {}
ns.Trackers = Trackers

------------------------------------------------------------------------
-- The game's tracker
------------------------------------------------------------------------
-- Protected by its quest item buttons and shown again by the game at every update: never moved to another parent, hidden
-- each time it shows up. In combat it is only made transparent, the rest waits until the end of the fight.
local GAME = { "ObjectiveTrackerFrame", "QuestWatchFrame", "WatchFrame" }
local game = {}         -- frame -> { away, was }
local waiting = false

local function Locked(f) return InCombatLockdown() and V(f:IsProtected()) ~= false end

local function PutGame(f, st)
    if st.away then
        f:SetAlpha(0)
        if Locked(f) then waiting = true return end
        if V(f:IsShown()) ~= false then f:Hide() end
    elseif st.touched then
        if Locked(f) then waiting = true return end
        st.touched = nil
        f:SetAlpha(1)
        if st.was then f:Show() end
    end
end

local function Game(away)
    for _, name in ipairs(GAME) do
        local f = _G[name]
        if f and f.HookScript then
            local st = game[f]
            if not st and away then
                st = {}
                game[f] = st
                f:HookScript("OnShow", function()
                    if st.away then st.was = true PutGame(f, st) end
                end)
            end
            if st then
                if away and not st.away then st.was, st.touched = V(f:IsShown()) ~= false, true end
                st.away = away
                PutGame(f, st)
            end
        end
    end
end

------------------------------------------------------------------------
-- The trackers of the addons
------------------------------------------------------------------------
-- Kept under a hidden frame: their addon goes on showing, hiding and filling them without anything on the screen, and
-- they come back as they should be at that moment
local holder = CreateFrame("Frame", nil, UIParent)
holder:SetAllPoints()
holder:Hide()

local kept = {}                                             -- frame -> { parent, strata, level, label }
local checked = setmetatable({}, { __mode = "k" })          -- frames already looked at
local children = -1

-- The addon behind a frame, from what the game itself keeps: who wrote the global name or the fields of the frame.
-- "" = the game, nil = unknown
local function Writer(f)
    local count, best = {}, nil
    for k in pairs(f) do
        if type(k) == "string" then
            local own, who = issecurevariable(f, k)
            if not own and type(who) == "string" and who ~= "" then
                count[who] = (count[who] or 0) + 1
                if not best or count[who] > count[best] then best = who end
            end
        end
    end
    return best
end
local function Maker(f, name, file)
    local who = file and file:match("[Aa]dd[Oo]ns/([^/]+)/")
    if who then return who:lower():find("^blizzard_") and "" or who end
    if file and file:lower():find("^blizzard_") then return "" end
    if name and _G[name] == f then
        local own
        own, who = issecurevariable(name)
        if own then return "" end
        if type(who) == "string" and who ~= "" then return who end
    end
    who = Writer(f)
    if who then return who end
    for _, c in ipairs({ f:GetChildren() }) do
        if V(c) and V(c:IsForbidden()) == false then who = who or Writer(c) end
    end
    return who
end

-- Name of the frame, addon and file that made it
local function Identity(f)
    local name, file = V(f:GetName()), f.GetSourceLocation and V(f:GetSourceLocation())
    if type(name) ~= "string" then name = nil end
    file = type(file) == "string" and file:gsub("\\", "/") or nil
    return name, Maker(f, name, file), file and file:match("[^/]+$")
end
local function Key(name, addon, file) return name or file and (addon or "?") .. "/" .. file end

local NOT = { "tooltip", "option", "config", "setting", "minimap", "mover", "elvui/", "libdbicon", "dropdown", "contextmenu", "popup", "dialog", "journal" }
local function Quests(text)
    return (text:find("quest", 1, true) or text:find("objective", 1, true)) and (text:find("track", 1, true) or text:find("watch", 1, true)) and true or false
end
-- Is it a quest tracker? "Quest" or "objective" together with "track" or "watch".
-- true: said by the frame's own name or file; "addon": only by the name of its addon, any of its windows could be meant
function Trackers.Is(name, addon, file)
    local own = ((name or "") .. " " .. (file or "")):lower()
    local all = (own .. " " .. (addon or "") .. "/"):lower()
    if not Quests(all) then return false end
    for _, w in ipairs(NOT) do if all:find(w, 1, true) then return false end end
    -- Its own words, or "Tracker" in its file and "Quest" in its addon
    if own:find("track", 1, true) or own:find("questwatch", 1, true) then return true end
    return "addon"
end

-- A tracker addon also has windows (settings...): the tracker is a narrow column, on the screen all the time
local ABOVE = { DIALOG = true, FULLSCREEN = true, FULLSCREEN_DIALOG = true, TOOLTIP = true }
local function Column(f, name)
    if not V(f:IsVisible()) or ABOVE[V(f:GetFrameStrata()) or "DIALOG"] then return false end
    for _, n in ipairs(UISpecialFrames or {}) do if n == name then return false end end
    local w = V(f:GetWidth())
    return w and w > 60 and w <= 450 or false
end

local function Usable(f)
    f = V(f)
    return f and f ~= holder and V(f:IsForbidden()) == false and V(f:GetObjectType()) ~= "GameTooltip"
end

-- Frames placed directly on the screen. full: also those without any parent, the whole list of the game is gone through
local function Tops(full)
    local t = {}
    for _, p in ipairs({ UIParent, _G.ElvUIParent }) do
        for _, f in ipairs({ p:GetChildren() }) do if Usable(f) then t[#t + 1] = f end end
    end
    if full and EnumerateFrames then
        local f = EnumerateFrames()
        while f do
            if f ~= UIParent and f ~= WorldFrame and Usable(f) then
                local p = f:GetParent()
                if not Secret(p) and p == nil then t[#t + 1] = f end
            end
            f = EnumerateFrames(f)
        end
    end
    return t
end

local function Keep(f, st)
    if Locked(f) then waiting = true return end
    st.strata, st.level = V(f:GetFrameStrata()), V(f:GetFrameLevel())
    f:SetParent(holder)
end

local function Look(full)
    local picks = ns.Opt().trackers
    for _, f in ipairs(Tops(full)) do
        if not checked[f] then
            local name, addon, file = Identity(f)
            local key = Key(name, addon, file)
            if not key or not addon or addon == "" or addon == ADDON then
                checked[f] = true               -- the game's, ours, or nobody knows
            else
                local parent, points = V(f:GetParent()), f:GetNumPoints()
                local is = picks[key] and true or parent and Trackers.Is(name, addon, file)
                -- Not placed on the screen: a frame that only listens to events or counts the time, its addon needs it running
                if not Secret(points) and points == 0 then is = is and "later"
                elseif is == "addon" then is = Column(f, name) or "later" end
                if is == true then kept[f] = { parent = parent, label = addon } end
                if is ~= "later" then checked[f] = true end
            end
        end
    end
    for f, st in pairs(kept) do
        -- Left alone when its addon has put it somewhere else by itself (button placed on a line, for example)
        if V(f:GetParent()) == st.parent then Keep(f, st) end
    end
end

local function Release()
    for f, st in pairs(kept) do
        if V(f:GetParent()) ~= holder then kept[f] = nil
        elseif Locked(f) then waiting = true
        else
            f:SetParent(st.parent)
            if st.strata then f:SetFrameStrata(st.strata) end
            if st.level then f:SetFrameLevel(st.level) end
            kept[f] = nil
        end
    end
    wipe(checked)
    children = -1
end

------------------------------------------------------------------------
-- When
------------------------------------------------------------------------
local active = false
function Trackers.Update()
    local o = ns.Opt()
    waiting = false
    Game(Guide.on and o.hideGame or false)
    if Guide.on and o.hideAddons then
        Look(not active)
        active = true
        children = V(UIParent:GetNumChildren())
    elseif next(kept) or active then
        active = false
        Release()
    end
end

-- Names of the addons put away at the moment, for the options
function Trackers.List()
    local t, had = {}, {}
    for _, st in pairs(kept) do if not had[st.label] then had[st.label] = true t[#t + 1] = st.label end end
    table.sort(t)
    return table.concat(t, ", ")
end

local turn = 0
ns.On("second", function()
    turn = turn + 1
    -- Trackers created later: when something new is on the screen, and now and then for the ones moved by their addon
    if active and (V(UIParent:GetNumChildren()) ~= children or turn % 5 == 0) then Trackers.Update() end
end)
for _, e in ipairs({ "shown", "options", "update" }) do
    ns.On(e, function() if e ~= "update" or (Guide.on or false) ~= Trackers.on then Trackers.on = Guide.on or false Trackers.Update() end end)
end
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function() if waiting then Trackers.Update() end end)

------------------------------------------------------------------------
-- Pointing at a tracker that was not recognised
------------------------------------------------------------------------
local pick
local function Finish(f)
    pick:Hide()
    if pick.back then core.Window.frame:Show() end
    if not f then return end
    local name, addon, file = Identity(f)
    ns.Opt().trackers[Key(name, addon, file)] = addon
    ns.Opt().hideAddons = true
    wipe(checked)
    active = false                  -- the whole list again
    ns.Fire("options")
    core.Window:Refresh()
    core.FG:Print(L["Hidden while the guide is running: %s"]:format(addon))
end

-- The smallest frame of an addon under the cursor
local function Under()
    local best, bestA
    local all = UIParent:GetWidth() * UIParent:GetHeight()
    for _, f in ipairs(pick.list) do
        if V(f:IsVisible()) and V(f:IsMouseOver()) and (V(f:GetEffectiveAlpha()) or 1) > 0.05 then
            local s, w, h = V(f:GetEffectiveScale()), V(f:GetWidth()), V(f:GetHeight())
            if s and w and h then
                s = s / UIParent:GetEffectiveScale()
                local a = w * h * s * s
                if a > 100 and a < all * 0.6 and (not bestA or a < bestA) then best, bestA = f, a end
            end
        end
    end
    return best
end

local function CreatePick()
    pick = CreateFrame("Button", nil, UIParent)
    pick:SetAllPoints()
    pick:SetFrameStrata("TOOLTIP")
    pick:RegisterForClicks("AnyUp")
    pick.mark = pick:CreateTexture(nil, "ARTWORK")
    pick.mark:SetColorTexture(core.BACCENT[1], core.BACCENT[2], core.BACCENT[3], 0.35)
    pick.ground = pick:CreateTexture(nil, "BACKGROUND")
    pick.ground:SetColorTexture(0, 0, 0, 0.8)
    pick.ground:SetSize(620, 60)
    pick.ground:SetPoint("TOP", 0, -90)
    pick.text = pick:CreateFontString(nil, "OVERLAY")
    pick.text:SetFont(core.Font(), 14, "")
    pick.text:SetPoint("TOP", pick.ground, "TOP", 0, -12)
    pick.text:SetText(L["Click the quest tracker to hide. Right click: cancel."])
    pick.what = pick:CreateFontString(nil, "OVERLAY")
    pick.what:SetFont(core.Font(), 13, "")
    pick.what:SetTextColor(core.BACCENT[1], core.BACCENT[2], core.BACCENT[3])
    pick.what:SetPoint("TOP", pick.ground, "TOP", 0, -34)
    pick:SetScript("OnUpdate", function(self, e)
        self.wait = (self.wait or 0) - e
        if self.wait > 0 then return end
        self.wait = 0.05
        local f = Under()
        self.target = f
        self.mark:SetShown(f ~= nil)
        self.what:SetText("")
        if not f then return end
        local x, y, w, h = f:GetRect()
        if Secret(x) or not x then self.mark:Hide() return end
        local s = f:GetEffectiveScale() / self:GetEffectiveScale()
        self.mark:ClearAllPoints()
        self.mark:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x * s, y * s)
        self.mark:SetSize(w * s, h * s)
        local name, addon = Identity(f)
        self.what:SetText(addon .. (name and name ~= addon and "  -  " .. name or ""))
    end)
    pick:SetScript("OnClick", function(self, button)
        if button == "RightButton" then Finish() elseif self.target then Finish(self.target) end
    end)
    pick:RegisterEvent("PLAYER_REGEN_DISABLED")
    pick:SetScript("OnEvent", function(self) if self:IsShown() then Finish() end end)
    pick:Hide()
end

function Trackers.Pick()
    if InCombatLockdown() then core.FG:Print(L["Not during a fight."]) return end
    if not pick then CreatePick() end
    local list = {}
    for _, f in ipairs(Tops(true)) do
        local name, addon, file = Identity(f)
        if Key(name, addon, file) and addon and addon ~= "" and addon ~= ADDON then list[#list + 1] = f end
    end
    pick.list, pick.target = list, nil
    pick.back = core.Window.frame and core.Window.frame:IsShown()
    if pick.back then core.Window.frame:Hide() end
    pick:Show()
end

function Trackers.Clear()
    wipe(ns.Opt().trackers)
    if active then active = false Release() end
    Trackers.Update()
    core.Window:Refresh()
end
