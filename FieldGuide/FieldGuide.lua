-- FieldGuide - main file: addon object, database, skills, colours and shared helpers
local ADDON, ns = ...

local FG = LibStub("AceAddon-3.0"):NewAddon(ADDON, "AceConsole-3.0", "AceEvent-3.0")
local L = LibStub("AceLocale-3.0"):GetLocale(ADDON)
ns.FG, ns.L = FG, L
_G.FieldGuide = FG

-- Colon with the right typography for the client language
local loc = GetLocale()
ns.COLON = (loc == "frFR" and " : ") or ((loc == "zhCN" or loc == "zhTW") and "：") or ": "

-- Addon textures (Media/*.tga)
ns.MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\"

-- Version from the .toc (set from the tag by the release workflow)
do
    local getMeta = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    local v = getMeta and getMeta(ADDON, "Version")
    if not v or v == "" or v:find("@", 1, true) then v = "1.0.0" end
    ns.VERSION = v
end

---------------------------------------------------------------------------
-- API compatibility (Classic Era, TBC, MoP Classic, WoW Forever)
---------------------------------------------------------------------------
local RawItemInfo = (C_Item and C_Item.GetItemInfo) or GetItemInfo
-- Items asked for while not in the client cache yet: only their arrival refreshes the window
ns.waitingItems = {}
local function Noted(item, name, ...)
    if name == nil and type(item) == "number" then ns.waitingItems[item] = true end
    return name, ...
end
function ns.GetItemInfo(item, ...)
    return Noted(item, RawItemInfo(item, ...))
end
ns.GetItemIcon = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
ns.GetItemCount = (C_Item and C_Item.GetItemCount) or GetItemCount
ns.IsEquippedItem = (C_Item and C_Item.IsEquippedItem) or IsEquippedItem
-- { r, g, b } of an item quality (the global function moved to C_Item on recent clients)
function ns.QualityColor(quality)
    if not quality then return nil end
    local c = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
    if c and c.r then return { c.r, c.g, c.b } end
    local f = (C_Item and C_Item.GetItemQualityColor) or GetItemQualityColor
    if f then
        local r, g, b = f(quality)
        if r then return { r, g, b } end
    end
end
ns.GetSpellName = function(id)
    if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
    return GetSpellInfo and (GetSpellInfo(id)) or nil
end

ns.GetSpellIcon = function(id)
    if C_Spell and C_Spell.GetSpellTexture then return C_Spell.GetSpellTexture(id) end
    return GetSpellTexture and GetSpellTexture(id) or nil
end

-- Midnight-era clients can return "secret" values that addons must not touch
function ns.IsSecret(v)
    return issecretvalue ~= nil and issecretvalue(v) == true
end

local TOC = select(4, GetBuildInfo())
ns.TOC = TOC
-- Gathering tools (pick, knife, pole) are required before Cataclysm
ns.ToolsRequired = TOC < 40000 or (WOW_PROJECT_ID == WOW_PROJECT_CLASSIC)
-- Highest skill cap available in this game version
ns.MaxCap = (TOC >= 50000 and 600) or (TOC >= 40000 and 525) or (TOC >= 30000 and 450) or (TOC >= 20000 and 375) or 300

---------------------------------------------------------------------------
-- Colours
---------------------------------------------------------------------------
-- Window themes (from VendorFlip): "sidebar" (default) and "sidebar2" share the violet palette,
-- "classic" is the flat ElvUI look in orange. Tables are filled in place by ns.ApplyTheme,
-- so modules may keep references to them.
ns.ACCENT, ns.ACCENT_DARK, ns.PAL, ns.HEX = {}, {}, {}, {}
local PALETTES = {
    violet = {
        accent = { 0.655, 0.545, 0.980 }, accentDark = { 0.486, 0.361, 0.878 }, light = { 0.769, 0.710, 0.992 },
        win = { 0.082, 0.090, 0.110 }, header = { 0.059, 0.067, 0.082 }, strip = { 0.082, 0.090, 0.110 },
        card = { 0.106, 0.118, 0.145 }, box = { 0.106, 0.118, 0.145 }, input = { 0.059, 0.067, 0.082 },
        border = { 0.165, 0.184, 0.227 }, hover = { 0.137, 0.149, 0.188 }, sel = { 0.200, 0.172, 0.322 },
        text = { 0.894, 0.906, 0.933 }, muted = { 0.604, 0.639, 0.698 }, dim = { 0.490, 0.525, 0.588 },
    },
    orange = {
        accent = { 0.949, 0.549, 0.157 }, accentDark = { 0.722, 0.392, 0.071 }, light = { 0.965, 0.690, 0.416 },
        win = { 0.106, 0.106, 0.106 }, header = { 0.078, 0.078, 0.078 }, strip = { 0.086, 0.086, 0.086 },
        card = { 0.133, 0.133, 0.133 }, box = { 0.165, 0.165, 0.165 }, input = { 0.063, 0.063, 0.063 },
        border = { 0, 0, 0 }, hover = { 0.200, 0.200, 0.200 }, sel = { 0.227, 0.165, 0.094 },
        text = { 0.902, 0.902, 0.902 }, muted = { 0.604, 0.604, 0.604 }, dim = { 0.478, 0.478, 0.478 },
    },
}
ns.LAYOUTS = { "sidebar", "sidebar2", "classic" }
local LAYOUT_PALETTE = { sidebar = "violet", sidebar2 = "violet", classic = "orange" }

local function Hex(c)
    return ("|cff%02x%02x%02x"):format(math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
end
ns.Hex = Hex

function ns.Layout()
    local l = ns.db and ns.db.profile.window.layout
    return LAYOUT_PALETTE[l or ""] and l or "sidebar"
end

function ns.ApplyTheme()
    local pal = PALETTES[LAYOUT_PALETTE[ns.Layout()]]
    -- Colours copied into the same tables, so references kept by modules follow the theme
    for k, v in pairs(pal) do
        local t = ns.PAL[k] or {}
        t[1], t[2], t[3] = v[1], v[2], v[3]
        ns.PAL[k] = t
    end
    for i = 1, 3 do ns.ACCENT[i], ns.ACCENT_DARK[i] = pal.accent[i], pal.accentDark[i] end
    for _, k in ipairs({ "accent", "light", "text", "muted", "dim" }) do ns.HEX[k] = Hex(pal[k]) end
end
ns.ApplyTheme() -- default theme until the saved settings are loaded
ns.BAND = {
    red    = { 1.00, 0.23, 0.23, "ffff3b3b" },
    orange = { 1.00, 0.50, 0.25, "ffff8040" },
    yellow = { 1.00, 1.00, 0.00, "ffffff00" },
    green  = { 0.25, 0.75, 0.25, "ff40c040" },
    grey   = { 0.55, 0.55, 0.55, "ff8c8c8c" },
}

-- Difficulty band of a resource for a given skill level
function ns.Band(req, skill, th)
    if not skill or not req then return "red" end
    if skill < req then return "red" end
    local y = th and th.yellow or req + 25
    local g = th and th.green or req + 50
    local gr = th and th.grey or req + 100
    if skill >= gr then return "grey" elseif skill >= g then return "green" elseif skill >= y then return "yellow" end
    return "orange"
end

function ns.Colorize(text, band)
    return "|c" .. ns.BAND[band][4] .. text .. "|r"
end

-- Font: use ElvUI's font when available
function ns.Font()
    local E = _G.ElvUI and _G.ElvUI[1]
    return (E and E.media and E.media.normFont) or STANDARD_TEXT_FONT
end

---------------------------------------------------------------------------
-- Skills
---------------------------------------------------------------------------
ns.PROFS = { "herb", "ore", "skin", "fish" }
-- Crafting professions (and the two secondary ones): where to buy their recipes
-- (rogue class skills: Lockpicking "lock" is gathered like a resource, Poisons "poison" is crafted)
ns.CRAFTS = { "cook", "alch", "bs", "tail", "ench", "eng", "lw", "fa", "poison" }
ns.ALLPROFS = { "herb", "ore", "skin", "fish", "lock", "cook", "alch", "bs", "tail", "ench", "eng", "lw", "fa", "poison" }
ns.IS_CRAFT = { cook = true, alch = true, bs = true, tail = true, ench = true, eng = true, lw = true, fa = true, poison = true }
-- Class skills: no trainer ranks, the cap follows the character's level (5 per level)
ns.CLASS_SKILL = { lock = true, poison = true }
local SKILLLINE_ID = { herb = 182, ore = 186, skin = 393, fish = 356, cook = 185, alch = 171, bs = 164, tail = 197,
    ench = 333, eng = 202, lw = 165, fa = 129, lock = 633, poison = 40 }
-- Profession spells: the client gives their name in its own language (no translation to invent)
local PROF_SPELL = { cook = 2550, alch = 2259, bs = 2018, tail = 3908, ench = 7411, eng = 4036, lw = 2108, fa = 3273, poison = 2842 }

-- The rogue's skills are shown to rogues only
function ns.ShownProf(p)
    if not ns.CLASS_SKILL[p] then return true end
    return select(2, UnitClass("player")) == "ROGUE"
end

function ns.InitProfNames()
    for p, id in pairs(PROF_SPELL) do
        local n = ns.GetSpellName(id)
        if n and n ~= "" and not ns.IsSecret(n) then L["PROF_" .. p] = n end
    end
end

-- Skill line names as the skill list shows them (SkillLine DB2, DisplayName_lang): some differ from the
-- profession spell name used for display (frFR "Secourisme" / "Premiers soins", "Ingénierie" / "Ingénieur")
local SKILL_NAMES = {
    enUS = { herb = "Herbalism", ore = "Mining", skin = "Skinning", fish = "Fishing", cook = "Cooking", alch = "Alchemy", bs = "Blacksmithing", tail = "Tailoring", ench = "Enchanting", eng = "Engineering", lw = "Leatherworking", fa = "First Aid", lock = "Lockpicking", poison = "Poisons" },
    frFR = { herb = "Herboristerie", ore = "Minage", skin = "Dépeçage", fish = "Pêche", cook = "Cuisine", alch = "Alchimie", bs = "Forge", tail = "Couture", ench = "Enchantement", eng = "Ingénierie", lw = "Travail du cuir", fa = "Secourisme", lock = "Crochetage", poison = "Poisons" },
    deDE = { herb = "Kräuterkunde", ore = "Bergbau", skin = "Kürschnerei", fish = "Angeln", cook = "Kochkunst", alch = "Alchimie", bs = "Schmiedekunst", tail = "Schneiderei", ench = "Verzauberkunst", eng = "Ingenieurskunst", lw = "Lederverarbeitung", fa = "Erste Hilfe", lock = "Schlossknacken", poison = "Gifte" },
    esES = { herb = "Botánica", ore = "Minería", skin = "Desollar", fish = "Pesca", cook = "Cocina", alch = "Alquimia", bs = "Herrería", tail = "Costura", ench = "Encantamiento", eng = "Ingeniería", lw = "Marroquinería", fa = "Primeros auxilios", lock = "Ganzúa", poison = "Venenos" },
    esMX = { herb = "Herboristería", ore = "Minería", skin = "Desuello", fish = "Pesca", cook = "Cocina", alch = "Alquimia", bs = "Herrería", tail = "Sastrería", ench = "Encantamiento", eng = "Ingeniería", lw = "Peletería", fa = "Primeros auxilios", lock = "Ganzúa", poison = "Venenos" },
    ptBR = { herb = "Herborismo", ore = "Mineração", skin = "Esfolamento", fish = "Pesca", cook = "Culinária", alch = "Alquimia", bs = "Ferraria", tail = "Alfaiataria", ench = "Encantamento", eng = "Engenharia", lw = "Couraria", fa = "Primeiros Socorros", lock = "Arrombamento", poison = "Venenos" },
    ruRU = { herb = "Травничество", ore = "Горное дело", skin = "Снятие шкур", fish = "Рыбная ловля", cook = "Кулинария", alch = "Алхимия", bs = "Кузнечное дело", tail = "Портняжное дело", ench = "Наложение чар", eng = "Инженерное дело", lw = "Кожевничество", fa = "Первая помощь", lock = "Вскрытие замков", poison = "Яды" },
    koKR = { herb = "약초 채집", ore = "채광", skin = "무두질", fish = "낚시", cook = "요리", alch = "연금술", bs = "대장기술", tail = "재봉술", ench = "마법부여", eng = "기계공학", lw = "가죽 세공", fa = "응급치료", lock = "자물쇠 따기", poison = "독" },
    zhCN = { herb = "草药学", ore = "采矿", skin = "剥皮", fish = "钓鱼", cook = "烹饪", alch = "炼金术", bs = "锻造", tail = "裁缝", ench = "附魔", eng = "工程学", lw = "制皮", fa = "急救", lock = "开锁", poison = "毒药" },
    zhTW = { herb = "草藥學", ore = "採礦", skin = "剝皮", fish = "釣魚", cook = "烹飪", alch = "煉金術", bs = "鍛造", tail = "裁縫", ench = "附魔", eng = "工程學", lw = "製皮", fa = "急救", lock = "開鎖", poison = "毒藥" },
}

function ns.NameToProf(name, list)
    if not name or ns.IsSecret(name) then return nil end
    local skill = SKILL_NAMES[GetLocale()] or SKILL_NAMES.enUS
    for _, p in ipairs(list or ns.ALLPROFS) do
        if name == L["PROF_" .. p] or name == skill[p] or name == SKILL_NAMES.enUS[p] then return p end
    end
end
local NameToProf = ns.NameToProf

-- Returns a table prof -> { rank = n, max = n } for learned skills
function FG:ScanSkills()
    local res = {}
    -- By skill line ID when the client offers it (no name to compare)
    if GetProfessions and GetProfessionInfo then
        for _, idx in pairs({ GetProfessions() }) do
            if idx then
                local _, _, rank, maxRank, _, _, skillLine, mod = GetProfessionInfo(idx)
                for p, id in pairs(SKILLLINE_ID) do
                    if skillLine == id and rank then
                        if type(mod) ~= "number" or ns.IsSecret(mod) then mod = 0 end
                        res[p] = { rank = rank, max = maxRank or rank, mod = mod }
                    end
                end
            end
        end
    end
    -- Classic skill list: it gives names only, matched against the client's own skill line names
    local num = (C_SkillInfo and C_SkillInfo.GetNumSkillLines) or GetNumSkillLines
    local info = (C_SkillInfo and C_SkillInfo.GetSkillLineInfo) or GetSkillLineInfo
    if num and info then
        for i = 1, num() do
            local name, isHeader, _, rank, _, mod, maxRank = info(i)
            local lineID
            if type(name) == "table" then
                local t = name
                name, isHeader = t.name or t.skillName, t.isHeader
                rank, maxRank = t.rank or t.skillRank, t.maxRank or t.skillMaxRank
                mod = t.skillModifier or t.modifier
                lineID = t.skillLineID or t.skillLine or t.id
            end
            local p
            if not isHeader then
                for k, id in pairs(SKILLLINE_ID) do if lineID == id then p = k end end
                p = p or NameToProf(name)
            end
            if p and not res[p] and rank and not ns.IsSecret(rank) then
                if type(mod) ~= "number" or ns.IsSecret(mod) then mod = 0 end
                res[p] = { rank = rank, max = maxRank or rank, mod = mod }
            end
        end
    end
    self.skills = res
    return res
end

function FG:Skill(prof)
    local s = self.skills and self.skills[prof]
    return s and s.rank, s and s.max, s and s.mod or 0
end

-- Skill used against requirements: equipment bonuses count (fishing pole/lure, skinning knife/gloves...)
-- (the 330 zones need 300 + bonuses, e.g. Aquadynamic Fish Attractor +100)
function FG:EffSkill(prof)
    local rank, _, mod = self:Skill(prof)
    if not rank then return nil end
    return rank + (mod or 0)
end

---------------------------------------------------------------------------
-- Zones
---------------------------------------------------------------------------
local zoneNameCache = {}
function ns.ZoneName(mapID)
    -- Forever zones whose uiMapID is not known yet use a string key with a localized name
    if type(mapID) == "string" then return L["ZONE_" .. mapID] end
    local n = zoneNameCache[mapID]
    if n then return n end
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    n = info and info.name or ("#" .. mapID)
    zoneNameCache[mapID] = n
    return n
end

-- Current zone (walks up from sub-zones / dungeons to the zone map)
function ns.CurrentZone()
    if not (C_Map and C_Map.GetBestMapForUnit) then return nil end
    local id = C_Map.GetBestMapForUnit("player")
    local zoneType = Enum and Enum.UIMapType and Enum.UIMapType.Zone or 3
    local guard = 0
    while id and guard < 6 do
        local info = C_Map.GetMapInfo(id)
        if not info then return nil end
        if info.mapType == zoneType then return id end
        id = info.parentMapID
        guard = guard + 1
    end
    return nil
end

-- Optional x, y (0-100): also drop a map pin there when the client supports user waypoints
-- Map pin: a user waypoint, super-tracked. The world map is never opened from here:
-- opening it from addon code taints the map canvas, and Blizzard then blocks its pins
-- (ADDON_ACTION_BLOCKED "SetPassThroughButtons") the next time the player opens the map.
function ns.PlacePin(mapID, x, y, label, purpose)
    if type(mapID) ~= "number" or not (x and y) then return false end
    ns.pin = { mapID = mapID, x = x / 100, y = y / 100, label = label, purpose = purpose }
    if not (C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then return false end
    local ok, placed = pcall(function()
        if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(mapID) then return false end
        C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(mapID, x / 100, y / 100))
        if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then C_SuperTrack.SetSuperTrackedUserWaypoint(true) end
        return true
    end)
    return ok and placed or false
end

-- Blizzard map pins have no name: add ours to the pin tooltip.
-- Post-hook on GameTooltip only, nothing is written into the map or its pins.
do
    local busy
    local function IsOurPin()
        local p = ns.pin
        if not p or not (C_Map and C_Map.GetUserWaypoint) then return false end
        local wp = C_Map.GetUserWaypoint()
        if not wp or wp.uiMapID ~= p.mapID or not wp.position then return false end
        -- Position may be a Vector2D or a plain { x, y } table depending on the client
        local pos = wp.position
        local px, py
        if type(pos.GetXY) == "function" then px, py = pos:GetXY() else px, py = pos.x, pos.y end
        if not (px and py) then return false end
        return math.abs(px - p.x) < 0.001 and math.abs(py - p.y) < 0.001
    end
    GameTooltip:HookScript("OnShow", function(tt)
        if busy or not ns.pin or not ns.pin.label then return end
        local first = _G[tt:GetName() .. "TextLeft1"]
        local text = first and first:GetText()
        -- Protected tooltips (minimap, units...) give secret strings: never compare them
        if ns.IsSecret(text) then text = nil end
        local owner = tt:GetOwner()
        if ns.IsSecret(owner) then owner = nil end
        local isPin = (MAP_PIN_SHARING and text == MAP_PIN_SHARING)
            or (owner and type(owner.pinTemplate) == "string" and owner.pinTemplate:find("Waypoint"))
        if not isPin then return end
        if not IsOurPin() then return end
        busy = true
        tt:AddLine(" ")
        tt:AddLine(ns.HEX.accent .. "FieldGuide|r  |cfff2f2f2" .. ns.pin.label .. "|r")
        if ns.pin.purpose then tt:AddLine(ns.pin.purpose, 1, 1, 1, true) end
        tt:Show()
        busy = false
    end)
end

-- Quest state helpers (work on clients with or without C_QuestLog)
function ns.IsOnQuest(id)
    if C_QuestLog and C_QuestLog.IsOnQuest then
        local ok, v = pcall(C_QuestLog.IsOnQuest, id)
        if ok then return v and true or false end
    end
    if GetQuestLogIndexByID then
        local i = GetQuestLogIndexByID(id)
        return (i or 0) > 0
    end
    if GetNumQuestLogEntries and GetQuestLogTitle then
        for i = 1, GetNumQuestLogEntries() do
            if select(8, GetQuestLogTitle(i)) == id then return true end
        end
    end
    return false
end

function ns.IsQuestDone(id)
    local f = (C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) or IsQuestFlaggedCompleted
    if not f then return false end
    local ok, v = pcall(f, id)
    return ok and v and true or false
end

-- Money as coloured text (gold / silver / copper), without coin icons
function ns.FormatMoney(copper)
    copper = math.floor(copper or 0)
    local g, sv, c = math.floor(copper / 10000), math.floor((copper % 10000) / 100), copper % 100
    -- Abbreviations: the addon's own when the language has them (French po / pa / pc), else the client's
    local L = ns.L
    local G = rawget(L, "MONEY_GOLD") or GOLD_AMOUNT_SYMBOL or "g"
    local S = rawget(L, "MONEY_SILVER") or SILVER_AMOUNT_SYMBOL or "s"
    local C = rawget(L, "MONEY_COPPER") or COPPER_AMOUNT_SYMBOL or "c"
    -- Zero parts are left out ("27s", not "27s 0c")
    local parts = {}
    if g > 0 then parts[#parts + 1] = ("|cffffd100%d%s|r"):format(g, G) end
    if sv > 0 then parts[#parts + 1] = ("|cffc7c7cf%d%s|r"):format(sv, S) end
    if c > 0 and g == 0 then parts[#parts + 1] = ("|cffeda55f%d%s|r"):format(c, C) end
    if #parts == 0 then return ("|cffeda55f0%s|r"):format(C) end
    return table.concat(parts, " ")
end

---------------------------------------------------------------------------
-- Database
---------------------------------------------------------------------------
local defaults = {
    profile = {
        tooltip = { nodes = true, mobs = true, req = true, gain = true, reagents = true },
        alerts = { newNode = true, grey = true, tool = true, trainer = true, questFish = true, sound = true, duration = 6 },
        minimap = { hide = false, lock = false, angle = 215 },
        window = { scale = 1, alpha = 1, session = true, layout = "sidebar" },
        spawns = { enabled = true, bundled = true, recorded = true },
        guide = { priority = "balanced", ahSource = "auto", gathered = "free" },
    },
    global = {
        learnedZones = {},   -- [resourceKey] = { [mapID] = count }
        learnedNodes = {},   -- [locale] = { [nodeName] = resourceKey }
        learnedMobs = {},    -- [prof] = { [name] = { [mapID] = true } }
        spawns = {},         -- [resourceKey] = { [mapID] = { x1, y1, x2, y2, ... } } recorded while gathering
        recipes = {},        -- [recipeItemID] = { prof, req, vendors = { [npc] = { map, x, y, faction, price, limited, seen } } }
        reagents = {},       -- [reagentItemID] = { [prof] = { [product name] = true } } read from the profession windows
        focus = {},          -- [spell focus] = { mapID, x, y, ... } objects to craft next to, recorded in game
    },
    char = {
        trainerWarned = {},  -- [prof .. max] = true
    },
}

function FG:OnInitialize()
    self.db = LibStub("AceDB-3.0"):New("FieldGuideDB", defaults, true)
    ns.db = self.db
    ns.ApplyTheme()
    ns.InitProfNames()
    self:RegisterChatCommand("fg", "SlashCommand")
    self:RegisterChatCommand("fieldguide", "SlashCommand")
end

function FG:OnEnable()
    self:ScanSkills()
    ns.Data:Init()
    ns.Crafts:Init()
    ns.Tooltip:Init()
    ns.Tracker:Init()
    ns.Minimap:Init()
    ns.SpawnMap:InitMapButton()
    ns.Options:Init()
    -- After the other addons have loaded their saved nodes
    C_Timer.After(5, function() ns.SpawnMap:ImportAddons() end)
end

function FG:SlashCommand(msg)
    msg = (msg or ""):lower():match("^%s*(%S*)")
    if msg == "" then
        ns.Window:Toggle()
    elseif msg == "options" or msg == "config" then
        ns.Options:Open()
    elseif msg == "reset" then
        ns.Tracker:ResetSession()
        self:Print(L["Session reset."])
    else
        self:Print(L["Usage: /fg [options | reset]"])
    end
end
