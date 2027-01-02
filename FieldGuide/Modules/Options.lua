-- FieldGuide - option table: the game settings panel (AceConfig) and the window page (OptionsView) use it
local ADDON, ns = ...
local L = ns.L

local Options = {}
ns.Options = Options

local function refreshAll()
    if ns.SpawnMap then ns.SpawnMap:Refresh() end
    if ns.Window.frame and ns.Window.frame:IsShown() then ns.Window:Refresh() end
    ns.Minimap:Refresh()
    ns.Leveling:Changed()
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
    local t = {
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

                        values = { sidebar = L["Sidebar"], sidebar2 = L["Two sidebars"], classic = L["Classic"], fiche = L["Sidebar and sheet"],
                            home = L["Home page"], blizzard = L["Blizzard windows"], book = L["Open book"] },
                        sorting = { "sidebar", "sidebar2", "classic", "fiche", "home", "blizzard", "book" },
                        get = function() return ns.Layout() end,
                        set = function(_, v) ns.SetLayout(v) end,
                    },
                    style = {
                        type = "select", order = 0.2, width = "double", name = L["Style"], desc = desc("window_style"),
                        values = { auto = L["Layout colours"], carnet = L["Field notebook"], nuit = L["Night"], blocs = L["Colour blocks"] },
                        sorting = { "auto", "carnet", "nuit", "blocs" },
                        disabled = function() return ns.Layout() == "blizzard" or ns.Layout() == "book" end,
                        get = function() return ns.db.profile.window.style or "auto" end,
                        set = function(_, v) ns.SetStyle(v) end,
                    },
                    cover = {
                        type = "select", order = 0.5, width = "double", name = L["Cover of the book"], desc = desc("window_cover"),
                        values = { faction = L["Colour of your faction"], blue = L["Blue (Alliance)"], red = L["Dark red (Horde)"], green = L["Green"],
                            purple = L["Purple"], teal = L["Turquoise"], brown = L["Brown leather"], black = L["Black"] },
                        sorting = { "faction", "blue", "red", "green", "purple", "teal", "brown", "black" },
                        hidden = function() return not ns.Book() end,
                        get = function() return ns.db.profile.window.cover or "faction" end,
                        set = function(_, v) ns.SetCover(v) end,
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
                type = "group", inline = true, order = 4.7, name = L["Profession guide"],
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
            leveling = {
                type = "group", inline = true, order = 4.8, name = L["Character levelling"],
                args = {
                    enabled = {
                        type = "toggle", order = -1, width = "full", name = L["Use the levelling guide"], desc = desc("leveling_enabled"),
                        get = function() return ns.Leveling:Wanted() end,
                        set = function(_, v) ns.Leveling:Enable(v) refreshAll() end,
                    },
                    auto = toggle("leveling", "auto", L["Start with the game"], 1),
                    autoAccept = toggle("leveling", "autoAccept", L["Take the quests of the guide by itself"], 1.2),
                    autoTurnin = toggle("leveling", "autoTurnin", L["Hand in the finished quests by itself"], 1.4),
                    confirmSkip = toggle("leveling", "confirmSkip", L["Ask before skipping a step"], 1.6),
                    buffGrind = toggle("leveling", "buffGrind", L["Kill creatures while world buffs last"], 1.7),
                    bashing = toggle("leveling", "bashing", L["Kill creatures when quests run short"], 1.8),
                    panel = toggle("leveling", "panel", L["Show the tracking panel"], 2),
                    panelLook = {
                        type = "select", order = 2.05, name = L["Look of the tracking panel"], desc = desc("leveling_panelLook"),
                        values = { full = L["Full"], compact = L["Compact"], bare = L["Without frame"] }, sorting = { "full", "compact", "bare" },
                        get = function() return ns.db.profile.leveling.panelLook or "full" end,
                        set = function(_, v) ns.db.profile.leveling.panelLook = v refreshAll() end,
                    },
                    arrow = toggle("leveling", "arrow", L["Show the direction arrow"], 3),
                    arrowFree = toggle("leveling", "arrowFree", L["Arrow apart from the panel"], 3.2),
                    arrowScale = {
                        type = "range", order = 10.5, name = L["Arrow size"], desc = desc("leveling_arrowScale"), min = 0.5, max = 2.5, step = 0.05, isPercent = true,
                        get = function() return ns.db.profile.leveling.arrowScale end,
                        set = function(_, v) ns.db.profile.leveling.arrowScale = v refreshAll() end,
                    },
                    map = toggle("leveling", "map", L["Draw the way on the world map"], 4),
                    minimap = toggle("leveling", "minimap", L["Draw the way on the minimap"], 5),
                    avoid = toggle("leveling", "avoid", L["Go around the enemies"], 5.5),
                    hearth = toggle("leveling", "hearth", L["Suggest the hearthstone"], 6),
                    routeStyle = {
                        type = "select", order = 7, name = L["Route style"], desc = desc("leveling_routeStyle"),
                        values = { solo = L["ROUTE_solo"], group = L["ROUTE_group"], dungeon = L["ROUTE_dungeon"] }, sorting = { "solo", "group", "dungeon" },
                        get = function() return ns.db.profile.leveling.routeStyle or "solo" end,
                        set = function(_, v) ns.db.profile.leveling.routeStyle = v refreshAll() end,
                    },
                    autoShare = toggle("leveling", "autoShare", L["Share the quests you take with the group"], 7.1),
                    markNpc = toggle("leveling", "markNpc", L["Mark the creature of the step"], 7.15),
                    superTrack = toggle("leveling", "superTrack", L["Follow the quest of the step in the quest log"], 7.14),
                    markIcon = {
                        type = "select", order = 7.16, name = L["Marker"], desc = desc("leveling_markIcon"),
                        values = function()
                            local t = {}
                            for i = 1, 8 do t[i] = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_" .. i .. ":14|t " .. (_G["RAID_TARGET_" .. i] or i) end
                            return t
                        end,
                        sorting = { 1, 2, 3, 4, 5, 6, 7, 8 },
                        disabled = function() return ns.db.profile.leveling.markNpc == false end,
                        get = function() return ns.db.profile.leveling.markIcon or 1 end,
                        set = function(_, v) ns.db.profile.leveling.markIcon = v refreshAll() end,
                    },
                    harvest = toggle("leveling", "harvest", L["Harvest on the way"], 7.2),
                    detour = {
                        type = "range", order = 8.5, name = L["Accepted detour for harvesting"], desc = desc("leveling_detour"), min = 0, max = 0.5, step = 0.05, isPercent = true,
                        get = function() return ns.db.profile.leveling.detour end,
                        set = function(_, v) ns.db.profile.leveling.detour = v refreshAll() end,
                    },
                    dungeonMap = toggle("leveling", "dungeonMap", L["Map and way inside dungeons"], 7.4),
                    dungeonPos = toggle("leveling", "dungeonPos", L["Find your position inside dungeons"], 7.6),
                    lock = toggle("leveling", "lock", L["Lock the panel"], 8),
                    next = {
                        type = "range", order = 9, name = L["Next steps shown"], desc = desc("leveling_next"), min = 0, max = 6, step = 1,
                        get = function() return ns.db.profile.leveling.next end,
                        set = function(_, v) ns.db.profile.leveling.next, ns.db.profile.leveling.height = v, nil refreshAll() end,
                    },
                    scale = {
                        type = "range", order = 10, name = L["Panel scale"], desc = desc("leveling_scale"), min = 0.6, max = 1.6, step = 0.05, isPercent = true,
                        get = function() return ns.db.profile.leveling.scale end,
                        set = function(_, v) ns.db.profile.leveling.scale = v refreshAll() end,
                    },
                    alpha = {
                        type = "range", order = 11, name = L["Panel opacity"], desc = desc("leveling_alpha"), min = 0, max = 1, step = 0.05, isPercent = true,
                        get = function() return ns.db.profile.leveling.alpha end,
                        set = function(_, v) ns.db.profile.leveling.alpha = v refreshAll() end,
                    },
                },
            },
            levelingTrackers = {
                type = "group", inline = true, order = 4.85, name = L["Other quest trackers"],
                args = {
                    hideGame = toggle("leveling", "hideGame", L["Hide the game's quest tracker"], 1),
                    hideAddons = toggle("leveling", "hideAddons", L["Hide the quest trackers of the addons"], 2),
                    pick = {
                        type = "execute", order = 3, name = L["Point at a tracker to hide"], desc = desc("leveling_pick"),
                        func = function() if ns.Leveling.module then ns.Leveling.module.Trackers.Pick() end end,
                    },
                    clear = {
                        type = "execute", order = 4, name = L["Forget the trackers pointed at"], desc = desc("leveling_clear"),
                        func = function() if ns.Leveling.module then ns.Leveling.module.Trackers.Clear() end end,
                    },
                },
            },
            levelingParty = {
                type = "group", inline = true, order = 4.9, name = L["In a group"],
                args = {
                    party = toggle("leveling", "party", L["Follow the same guide as the group"], 1),
                    escort = toggle("leveling", "escort", L["Hold back escorts until everybody is ready"], 2),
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
    for _, group in ipairs({ t.args.leveling, t.args.levelingTrackers, t.args.levelingParty }) do
        for key, opt in pairs(group.args) do
            if key ~= "enabled" then opt.disabled = function() return not ns.Leveling:Wanted() end end
        end
    end
    return t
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
