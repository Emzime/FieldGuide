-- FieldGuide - option table: the game settings panel (AceConfig) and the window page (OptionsView) use it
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
            guide = {
                type = "group", inline = true, order = 4.7, name = L["Levelling guide"],
                args = {
                    priority = {
                        type = "select", order = 1, width = "double", name = L["Priority"], desc = desc("guide_priority"),
                        values = { cost = L["Lowest cost"], balanced = L["Balanced"], speed = L["Fastest"] },
                        sorting = { "cost", "balanced", "speed" },
                        get = function() return ns.db.profile.guide.priority end,
                        set = function(_, v) ns.db.profile.guide.priority = v refreshAll() end,
                    },
                    ahSource = {
                        type = "select", order = 2, width = "double", name = L["Auction house prices"], desc = desc("guide_ahSource"),
                        values = function()
                            -- Only the sources installed, plus automatic and none
                            local v = { auto = L["Automatic"], none = L["None"] }
                            for _, s in ipairs(ns.Guide.SOURCES) do if s.ok() then v[s.key] = s.name end end
                            return v
                        end,
                        get = function() return ns.db.profile.guide.ahSource end,
                        set = function(_, v) ns.db.profile.guide.ahSource = v refreshAll() end,
                    },
                    gathered = {
                        type = "select", order = 3, width = "double", name = L["Gathered by my characters"], desc = desc("guide_gathered"),
                        values = { free = L["Free"], ah = L["At auction house price"] },
                        sorting = { "free", "ah" },
                        get = function() return ns.db.profile.guide.gathered end,
                        set = function(_, v) ns.db.profile.guide.gathered = v refreshAll() end,
                    },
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

function Options:Init()
    LibStub("AceConfig-3.0"):RegisterOptionsTable(ADDON, build)
    -- Game settings panel (AceConfig); the window draws the same options itself (Modules/OptionsView.lua)
    self.panel = LibStub("AceConfigDialog-3.0"):AddToBlizOptions(ADDON, "FieldGuide")
end

-- Gear button / slash command: options page of the window, on or off
function Options:Open()
    ns.Window:ShowOptions()
end

-- Options page inside a frame of the window
function Options:Fill(parent)
    ns.OptionsView:Show(parent, build())
end

function Options:Release()
    ns.OptionsView:Hide()
end
