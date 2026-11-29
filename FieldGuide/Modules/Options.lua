-- FieldGuide - options panel (AceConfig, skinned automatically by ElvUI)
local ADDON, ns = ...
local L = ns.L

local Options = {}
ns.Options = Options

local function refreshAll()
    if ns.SpawnMap then ns.SpawnMap:Refresh() end
    if ns.Window.frame and ns.Window.frame:IsShown() then ns.Window:Refresh() end
    ns.Minimap:Refresh()
end

-- Every option explains itself in its tooltip: the text under the key "OPT_<key>"
local function desc(key) return L["OPT_" .. key] end

local function toggle(section, key, name, order)
    return {
        type = "toggle", name = name, order = order, width = "full", desc = desc(section .. "_" .. key),
        get = function() return ns.db.profile[section][key] end,
        set = function(_, v) ns.db.profile[section][key] = v refreshAll() end,
    }
end

local function build()
    return {
        type = "group",
        name = "FieldGuide",
        args = {
            tooltip = {
                type = "group", inline = true, order = 1, name = L["Tooltips"],
                args = {
                    nodes = toggle("tooltip", "nodes", L["Show on herbs and ores"], 1),
                    mobs = toggle("tooltip", "mobs", L["Show on creatures"], 2),
                    req = toggle("tooltip", "req", L["Show the required skill"], 3),
                    gain = toggle("tooltip", "gain", L["Show the skill gain"], 4),
                    reagents = toggle("tooltip", "reagents", L["Label the reagents in recipe tooltips"], 5),
                },
            },
            alerts = {
                type = "group", inline = true, order = 2, name = L["Alerts"],
                args = {
                    newNode = toggle("alerts", "newNode", L["New harvestable node"], 1),
                    grey = toggle("alerts", "grey", L["Node turned grey"], 2),
                    tool = toggle("alerts", "tool", L["Missing tool"], 3),
                    trainer = toggle("alerts", "trainer", L["Trainer reminder (skill tiers)"], 4),
                    questFish = toggle("alerts", "questFish", L["Nat Pagle quest fish in this zone"], 4.5),
                    sound = toggle("alerts", "sound", L["Play a sound"], 5),
                    duration = {
                        type = "range", order = 6, name = L["Display time (seconds)"], desc = desc("alerts_duration"), min = 2, max = 20, step = 1,
                        get = function() return ns.db.profile.alerts.duration end,
                        set = function(_, v) ns.db.profile.alerts.duration = v end,
                    },
                    test = {
                        type = "execute", order = 7, name = L["Test alerts"], desc = desc("alerts_test"),
                        func = function() ns.Alerts:Test() end,
                    },
                },
            },
            minimap = {
                type = "group", inline = true, order = 3, name = L["Minimap"],
                args = {
                    show = {
                        type = "toggle", order = 1, width = "full", name = L["Show the icon"], desc = desc("minimap_show"),
                        get = function() return not ns.db.profile.minimap.hide end,
                        set = function(_, v) ns.db.profile.minimap.hide = not v refreshAll() end,
                    },
                    lock = toggle("minimap", "lock", L["Lock the position"], 2),
                },
            },
            window = {
                type = "group", inline = true, order = 4, name = L["Window and session"],
                args = {
                    layout = {
                        type = "select", order = 0, width = "double", name = L["Window theme"], desc = desc("window_layout"),

                        values = { sidebar = L["Sidebar"], sidebar2 = L["Two sidebars"], classic = L["Classic"] },
                        sorting = { "sidebar", "sidebar2", "classic" },
                        get = function() return ns.Layout() end,
                        set = function(_, v)
                            if v == ns.Layout() then return end
                            ns.db.profile.window.layout = v
                            -- Deferred: the options page belongs to the window that is rebuilt
                            C_Timer.After(0, function()
                                ns.ApplyTheme()
                                ns.Window:Rebuild()
                            end)
                        end,
                    },
                    scale = {
                        type = "range", order = 1, name = L["Scale"], desc = desc("window_scale"), min = 0.5, max = 1.5, step = 0.05, isPercent = true,
                        get = function() return ns.db.profile.window.scale end,
                        set = function(_, v) ns.db.profile.window.scale = v refreshAll() end,
                    },
                    alpha = {
                        type = "range", order = 2, name = L["Opacity"], desc = desc("window_alpha"), min = 0.2, max = 1, step = 0.05, isPercent = true,
                        get = function() return ns.db.profile.window.alpha end,
                        set = function(_, v) ns.db.profile.window.alpha = v refreshAll() end,
                    },
                    session = toggle("window", "session", L["Show session statistics"], 3),
                    reset = {
                        type = "execute", order = 4, name = L["Reset the session"], desc = desc("window_reset"),
                        func = function() ns.Tracker:ResetSession() ns.FG:Print(L["Session reset."]) end,
                    },
                    windowDefault = {
                        type = "execute", order = 5, name = L["Default window size and position"], desc = desc("window_default"), width = "double",
                        func = function() ns.Window:ResetGeometry() end,
                    },
                },
            },
            spawns = {
                type = "group", inline = true, order = 4.5, name = L["Spawn points on the world map"],
                args = {
                    enabled = toggle("spawns", "enabled", L["Show the spawn points of the selected herb or ore"], 1),
                    bundled = toggle("spawns", "bundled", L["Use the bundled database"], 2),
                    recorded = toggle("spawns", "recorded", L["Use the nodes I gathered"], 3),
                },
            },
            resetGroup = {
                type = "group", inline = true, order = 5, name = L["Reset"],
                args = {
                    resetAll = {
                        type = "execute", order = 1, name = L["Reset all settings"], desc = desc("reset_all"), width = "double",
                        confirm = true, confirmText = L["Reset all settings?"],
                        func = function()
                            ns.db:ResetProfile()
                            ns.Window:ResetGeometry()
                            refreshAll()
                            ns.FG:Print(L["Settings reset."])
                        end,
                    },
                },
            },
        },
    }
end

-- AceGUI container hosting the options page inside the FieldGuide window
-- (AceConfigDialog adds its own scroll frame to containers of an unknown type)
local HOST = "FieldGuideOptionsHost"
local function RegisterHost()
    local AceGUI = LibStub("AceGUI-3.0")
    if (AceGUI:GetWidgetVersion(HOST) or 0) >= 1 then return end
    local methods = {
        OnAcquire = function(self) self.frame:Show() end,
        OnRelease = function(self) self.frame:Hide() end,
        LayoutFinished = function() end,
        OnWidthSet = function(self, width) self.content.width = width - 16 end,
        OnHeightSet = function(self, height) self.content.height = height - 16 end,
    }
    local function Constructor()
        local frame = CreateFrame("Frame", nil, UIParent)
        frame:Hide()
        local content = CreateFrame("Frame", nil, frame)
        content:SetPoint("TOPLEFT", 8, -8)
        content:SetPoint("BOTTOMRIGHT", -8, 8)
        local widget = { frame = frame, content = content, type = HOST }
        for k, f in pairs(methods) do widget[k] = f end
        -- Follow the window size; theme colours only while the page is visible
        content:SetScript("OnSizeChanged", function() widget:DoLayout() end)
        frame:SetScript("OnShow", function() C_Timer.After(0, function() Options:Theme() end) end)
        frame:SetScript("OnHide", function() Options:Restore() end)
        return AceGUI:RegisterAsContainer(widget)
    end
    AceGUI:RegisterWidgetType(HOST, Constructor, 1)
end

function Options:Init()
    LibStub("AceConfig-3.0"):RegisterOptionsTable(ADDON, build)
    RegisterHost()
    -- The dialog rebuilds its widgets after every change: the theme colours are applied again each time
    hooksecurefunc(LibStub("AceConfigDialog-3.0"), "Open", function(_, app)
        if app == ADDON then C_Timer.After(0, function() Options:Theme() end) end
    end)
    self.panel = LibStub("AceConfigDialog-3.0"):AddToBlizOptions(ADDON, "FieldGuide")
end

-- Gear button / slash command: options page of the window, on or off
function Options:Open()
    ns.Window:ShowOptions()
end

-- Feed the options into a frame of the window
function Options:Fill(parent)
    local host = self.host
    if not host then
        host = LibStub("AceGUI-3.0"):Create(HOST)
        self.host = host
    end
    host.frame:SetParent(parent)
    host.frame:ClearAllPoints()
    host.frame:SetAllPoints(parent)
    host.frame:Show()
    LibStub("AceConfigDialog-3.0"):Open(ADDON, host)
end

function Options:Release()
    if not self.host then return end
    self:Restore()
    LibStub("AceGUI-3.0"):Release(self.host)
    self.host = nil
end

---------------------------------------------------------------------------
-- Theme colours on the options window. The AceGUI widgets are shared with the other addons'
-- option windows: every colour changed here is put back when the window closes.
---------------------------------------------------------------------------
local changed = {} -- { restore function, ... }

local function SetText(fs, c)
    if not fs or not fs.GetTextColor then return end
    local r, g, b, a = fs:GetTextColor()
    changed[#changed + 1] = function() fs:SetTextColor(r, g, b, a) end
    fs:SetTextColor(c[1], c[2], c[3], 1)
end

local function SetBackdrop(f, bg, border)
    if not f or not f.SetBackdropBorderColor or not f.GetBackdropBorderColor then return end
    local br, bgc = { f:GetBackdropBorderColor() }, { f:GetBackdropColor() }
    changed[#changed + 1] = function()
        f:SetBackdropBorderColor(br[1] or 0, br[2] or 0, br[3] or 0, br[4] or 1)
        if bgc[1] then f:SetBackdropColor(bgc[1], bgc[2], bgc[3], bgc[4] or 1) end
    end
    f:SetBackdropBorderColor(border[1], border[2], border[3], 1)
    if bg then f:SetBackdropColor(bg[1], bg[2], bg[3], 1) end
end

local function SetVertex(tex, c)
    if not tex or not tex.SetVertexColor then return end
    local r, g, b, a = tex:GetVertexColor()
    changed[#changed + 1] = function() tex:SetVertexColor(r, g, b, a) end
    tex:SetVertexColor(c[1], c[2], c[3], 1)
end

local function ThemeWidget(w)
    local P, A = ns.PAL, ns.ACCENT
    local kind = w.type
    if kind == "InlineGroup" then
        SetText(w.titletext, A)
        SetBackdrop(w.content and w.content:GetParent(), P.card, P.border)
    elseif kind == "CheckBox" then
        SetText(w.text, P.text)
        SetVertex(w.check, A)
    elseif kind == "Button" then
        SetText(w.frame and w.frame.GetFontString and w.frame:GetFontString(), A)
        SetBackdrop(w.frame, P.input, P.border)
    elseif kind == "Slider" or kind == "Dropdown" then
        SetText(w.label, A)
    end
    for _, child in ipairs(w.children or {}) do ThemeWidget(child) end
end

function Options:Restore()
    for i = #changed, 1, -1 do pcall(changed[i]) end
    wipe(changed)
end

function Options:Theme()
    local widget = self.host
    if not widget or not widget.frame:IsVisible() then return end
    self:Restore()
    ThemeWidget(widget)
end
