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
    if not v or v == "" or v:find("@", 1, true) then v = "?" end    -- never an invented number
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
-- Window themes (from VendorFlip): "sidebar" and "sidebar2" share the violet palette,
-- "classic" is the flat ElvUI look in orange, "blizzard" the look of the game's own windows. Tables are filled in place by ns.ApplyTheme,
-- so modules may keep references to them.
ns.ACCENT, ns.ACCENT_DARK, ns.PAL, ns.HEX = {}, {}, {}, {}
-- Same colours for what is not on the window's ground: tooltips, chat, tracking panel, dungeon map.
-- They differ from the others in the book theme only, where the window is light and these are dark.
ns.BACCENT, ns.BPAL, ns.BHEX = {}, {}, {}
ns.PAPER = 0.84     -- shade of the pages in the book theme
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
    -- The game's own windows: stone background, metal and gold borders, gold titles, red buttons
    gold = {
        accent = { 1.000, 0.820, 0.000 }, accentDark = { 0.480, 0.060, 0.040 }, light = { 1.000, 0.900, 0.450 },
        win = { 0.110, 0.095, 0.080 }, header = { 0.070, 0.060, 0.050 }, strip = { 0.090, 0.078, 0.065 },
        card = { 0.095, 0.082, 0.068 }, box = { 0.130, 0.112, 0.092 }, input = { 0.040, 0.035, 0.030 },
        border = { 0.470, 0.415, 0.320 }, hover = { 0.230, 0.190, 0.110 }, sel = { 0.330, 0.240, 0.050 },
        text = { 1.000, 1.000, 1.000 }, muted = { 0.800, 0.740, 0.620 }, dim = { 0.620, 0.570, 0.480 },
    },
    -- Open book: dark ink and dark red on parchment
    parchment = {
        accent = { 0.440, 0.075, 0.030 }, accentDark = { 0.480, 0.075, 0.035 }, light = { 0.380, 0.180, 0.020 },
        win = { 0.930, 0.830, 0.640 }, header = { 0.930, 0.830, 0.640 }, strip = { 0.870, 0.735, 0.500 },
        card = { 0.965, 0.885, 0.710 }, box = { 0.965, 0.885, 0.710 }, input = { 0.975, 0.915, 0.770 },
        border = { 0.640, 0.440, 0.170 }, hover = { 0.890, 0.750, 0.500 }, sel = { 0.440, 0.075, 0.030 },
        text = { 0.140, 0.065, 0.015 }, muted = { 0.290, 0.160, 0.055 }, dim = { 0.340, 0.210, 0.085 },
    },
}
-- Styles that can be put on the modern layouts (option "Style")
-- Field notebook: ink on light parchment, forest green and rust
PALETTES.carnet = {
        accent = { 0.247, 0.420, 0.290 },
        accentDark = { 0.247, 0.420, 0.290 },
        light = { 0.643, 0.314, 0.165 },
        win = { 0.937, 0.894, 0.800 },
        header = { 0.902, 0.847, 0.714 },
        strip = { 0.886, 0.827, 0.690 },
        card = { 0.969, 0.937, 0.863 },
        box = { 0.969, 0.937, 0.863 },
        input = { 0.953, 0.910, 0.812 },
        border = { 0.788, 0.706, 0.541 },
        hover = { 0.910, 0.859, 0.733 },
        sel = { 0.247, 0.420, 0.290 },
        text = { 0.180, 0.141, 0.102 },
        muted = { 0.369, 0.310, 0.227 },
        dim = { 0.478, 0.408, 0.314 },
    }
-- Its companion for what lies on the game itself (tooltips, tracking panel): cream on leather
PALETTES.carnetDark = {
        accent = { 0.851, 0.706, 0.373 },
        accentDark = { 0.247, 0.420, 0.290 },
        light = { 0.910, 0.851, 0.706 },
        win = { 0.290, 0.204, 0.141 },
        header = { 0.243, 0.169, 0.118 },
        strip = { 0.243, 0.169, 0.118 },
        card = { 0.337, 0.251, 0.180 },
        box = { 0.337, 0.251, 0.180 },
        input = { 0.227, 0.165, 0.114 },
        border = { 0.557, 0.416, 0.227 },
        hover = { 0.369, 0.275, 0.200 },
        sel = { 0.369, 0.275, 0.200 },
        text = { 0.969, 0.937, 0.863 },
        muted = { 0.878, 0.824, 0.698 },
        dim = { 0.769, 0.698, 0.565 },
    }
-- Night: dark blue and warm amber
PALETTES.nuit = {
        accent = { 0.914, 0.635, 0.231 },
        accentDark = { 0.604, 0.392, 0.078 },
        light = { 0.941, 0.788, 0.529 },
        win = { 0.071, 0.082, 0.106 },
        header = { 0.055, 0.067, 0.086 },
        strip = { 0.071, 0.082, 0.106 },
        card = { 0.098, 0.114, 0.145 },
        box = { 0.098, 0.114, 0.145 },
        input = { 0.055, 0.067, 0.086 },
        border = { 0.169, 0.192, 0.235 },
        hover = { 0.137, 0.157, 0.200 },
        sel = { 0.227, 0.184, 0.110 },
        text = { 0.910, 0.918, 0.933 },
        muted = { 0.627, 0.659, 0.706 },
        dim = { 0.498, 0.533, 0.588 },
    }
-- Colour blocks: navy and orange
PALETTES.blocs = {
        accent = { 0.988, 0.639, 0.067 },
        accentDark = { 0.702, 0.416, 0.000 },
        light = { 1.000, 0.816, 0.478 },
        win = { 0.078, 0.129, 0.239 },
        header = { 0.063, 0.106, 0.200 },
        strip = { 0.078, 0.129, 0.239 },
        card = { 0.122, 0.188, 0.341 },
        box = { 0.122, 0.188, 0.341 },
        input = { 0.063, 0.106, 0.200 },
        border = { 0.165, 0.247, 0.431 },
        hover = { 0.149, 0.224, 0.416 },
        sel = { 0.184, 0.247, 0.400 },
        text = { 0.945, 0.980, 0.933 },
        muted = { 0.718, 0.765, 0.855 },
        dim = { 0.557, 0.608, 0.722 },
    }
ns.STYLES = { "auto", "carnet", "nuit", "blocs" }
-- Fonts of each style: body and titles (Latin alphabets only; other languages keep the game's font)
local STYLE_FONTS = {
    carnet = { "Carnet-Body", "Carnet-Title" },
    nuit = { "Nuit-Body", "Nuit-Title" },
    blocs = { "Blocs-Body", "Blocs-Title" },
}
local LATIN = { enUS = true, enGB = true, frFR = true, deDE = true, esES = true, esMX = true, itIT = true, ptBR = true }

-- Banner of the tracking panel in the book theme: white and gold on the colour of the cover
local BANNER = {
    blue = {
        accent = { 1.000, 0.847, 0.290 }, accentDark = { 0.480, 0.075, 0.035 }, light = { 1.000, 0.910, 0.560 },
        win = { 0.060, 0.110, 0.230 }, header = { 0.050, 0.090, 0.190 }, strip = { 0.050, 0.090, 0.190 },
        card = { 0.045, 0.090, 0.200 }, box = { 0.045, 0.090, 0.200 }, input = { 0.040, 0.075, 0.160 },
        border = { 0.850, 0.630, 0.230 }, hover = { 0.110, 0.210, 0.420 }, sel = { 0.110, 0.210, 0.420 },
        text = { 1.000, 1.000, 1.000 }, muted = { 0.870, 0.880, 0.920 }, dim = { 0.700, 0.740, 0.830 },
    },
    red = {
        accent = { 1.000, 0.847, 0.290 }, accentDark = { 0.230, 0.130, 0.055 }, light = { 1.000, 0.910, 0.560 },
        win = { 0.090, 0.080, 0.072 }, header = { 0.070, 0.062, 0.056 }, strip = { 0.070, 0.062, 0.056 },
        card = { 0.060, 0.053, 0.048 }, box = { 0.060, 0.053, 0.048 }, input = { 0.050, 0.044, 0.040 },
        border = { 0.850, 0.630, 0.230 }, hover = { 0.200, 0.165, 0.120 }, sel = { 0.200, 0.165, 0.120 },
        text = { 1.000, 1.000, 1.000 }, muted = { 0.900, 0.870, 0.820 }, dim = { 0.740, 0.700, 0.640 },
    },
}
ns.LAYOUTS = { "sidebar", "sidebar2", "classic", "fiche", "home", "blizzard", "book" }
local LAYOUT_PALETTE = { sidebar = "violet", sidebar2 = "violet", classic = "orange", fiche = "violet", home = "violet",
    blizzard = "gold", book = "parchment" }

local function Hex(c)
    return ("|cff%02x%02x%02x"):format(math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
end
ns.Hex = Hex

function ns.Layout()
    local l = ns.db and ns.db.profile.window.layout
    return LAYOUT_PALETTE[l or ""] and l or "sidebar"
end

function ns.LayoutName(key)
    return ns.L[({ sidebar = "Sidebar", sidebar2 = "Two sidebars", classic = "Classic", fiche = "Sidebar and sheet",
        home = "Home page", blizzard = "Blizzard windows", book = "Open book" })[key]]
end

-- Style put on the modern layouts, or nil (the layout's own colours). The game's windows and the book keep theirs.
function ns.Style()
    local st = ns.db and ns.db.profile.window.style
    if not st or st == "auto" or not STYLE_FONTS[st] then return nil end
    local l = ns.Layout()
    if l == "blizzard" or l == "book" then return nil end
    return st
end

function ns.StyleName(key)
    return ns.L[({ auto = "Layout colours", carnet = "Field notebook", nuit = "Night", blocs = "Colour blocks" })[key]]
end

function ns.SetStyle(key)
    if (ns.db.profile.window.style or "auto") == key then return end
    ns.db.profile.window.style = key
    C_Timer.After(0, function()
        ns.ApplyTheme()
        ns.Window:Rebuild()
        if ns.FireStyle then ns.FireStyle() end
    end)
end

-- Fonts of the style, when the client's language uses the Latin alphabet
local function StyleFont(i)
    local st = ns.Style()
    if not st or not LATIN[GetLocale()] then return nil end
    return ns.MEDIA .. "Fonts\\" .. STYLE_FONTS[st][i] .. ".ttf"
end
function ns.TitleFont() return StyleFont(2) or ns.Font() end
-- A light window: the style draws dark text on a light ground
function ns.LightStyle() return ns.Style() == "carnet" end

-- Another look, applied at once
function ns.SetLayout(key)
    if key == ns.Layout() or not LAYOUT_PALETTE[key] then return end
    ns.db.profile.window.layout = key
    -- Deferred: the button clicked belongs to the window that is built again
    C_Timer.After(0, function()
        ns.ApplyTheme()
        ns.Window:Rebuild()
    end)
end

function ns.ApplyTheme()
    local pal = PALETTES[ns.Style() or LAYOUT_PALETTE[ns.Layout()]]
    -- Colours copied into the same tables, so references kept by modules follow the theme
    for k, v in pairs(pal) do
        local t = ns.PAL[k] or {}
        t[1], t[2], t[3] = v[1], v[2], v[3]
        ns.PAL[k] = t
    end
    for i = 1, 3 do ns.ACCENT[i], ns.ACCENT_DARK[i] = pal.accent[i], pal.accentDark[i] end
    local book = ns.Book()
    if book then    -- parchment a little darker than the drawing, easier on the eyes
        for _, k in ipairs({ "win", "header", "strip", "card", "box", "input", "hover" }) do
            local t = ns.PAL[k]
            t[1], t[2], t[3] = t[1] * ns.PAPER, t[2] * ns.PAPER, t[3] * ns.PAPER
        end
    end
    if book and ns.LeatherButtons() then     -- lit lines and buttons in brown leather: no red on these covers
        for _, t in ipairs({ ns.ACCENT_DARK, ns.PAL.sel }) do t[1], t[2], t[3] = 0.230, 0.130, 0.055 end
    end
    local dark = book and ns.BannerPalette(BANNER) or (ns.Style() == "carnet" and PALETTES.carnetDark) or pal
    for k, v in pairs(dark) do
        local t = ns.BPAL[k] or {}
        t[1], t[2], t[3] = v[1], v[2], v[3]
        ns.BPAL[k] = t
    end
    for i = 1, 3 do ns.BACCENT[i] = dark.accent[i] end
    for _, k in ipairs({ "accent", "light", "text", "muted", "dim" }) do ns.HEX[k], ns.BHEX[k] = Hex(pal[k]), Hex(dark[k]) end
end
-- Flat box in the modern themes; in the Blizzard theme, the game's tooltip border on boxes large enough to carry it
local WHITE = "Interface\\Buttons\\WHITE8X8"
local FLAT = { bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 }
local GAME = { bgFile = WHITE, edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } }
function ns.Blizzard() return ns.Layout() == "blizzard" end
function ns.Book() return ns.Layout() == "book" end
-- pal: ns.BPAL for what is not on the window's ground
function ns.Backdrop(f, key, alpha, pal)
    pal = pal or ns.PAL
    local c, b = pal[key] or pal.win, pal.border
    -- Book: the columns are written straight on the page, the boxes let the parchment through
    if pal == ns.PAL and ns.Book() and not alpha then
        if key == "header" or key == "strip" then return end
        if key == "card" or key == "box" then alpha = 0.55 end
    end
    f:SetBackdrop(FLAT)
    f:SetBackdropColor(c[1], c[2], c[3], alpha or 1)
    f:SetBackdropBorderColor(b[1], b[2], b[3], 1)
    if not ns.Blizzard() then return end
    local large
    local function Fit(self)
        if self.flat then return end    -- drawn by the game's own art
        local w, h = self:GetSize()
        local now = (w or 0) >= 22 and (h or 0) >= 22
        if now == large then return end
        large = now
        local r, g, bl, a = self:GetBackdropColor()
        local r2, g2, b2, a2 = self:GetBackdropBorderColor()
        self:SetBackdrop(now and GAME or FLAT)
        self:SetBackdropColor(r or c[1], g or c[2], bl or c[3], a or 1)
        self:SetBackdropBorderColor(r2 or b[1], g2 or b[2], b2 or b[3], a2 or 1)
    end
    f:HookScript("OnSizeChanged", Fit)
    Fit(f)
end

-- The game's own window around a frame (Blizzard theme only): the client's templates, so the metal, the title bar,
-- the round portrait and the red cross are exactly those of the character window.
-- opt = { portrait = texture or nil, close = function }
local LEVELS = { NineSlice = 500, PortraitContainer = 400, TitleContainer = 510, CloseButton = 511 }
function ns.GameFrame(f, title, opt)
    if not ns.Blizzard() then return end
    opt = opt or {}
    local ok, skin = pcall(CreateFrame, "Frame", nil, f, opt.portrait and "PortraitFrameTemplate" or "DefaultPanelTemplate")
    if not ok or not skin or type(skin.NineSlice) ~= "table" then
        -- Client without these templates: border of the game's dialogs
        if ok and skin then skin:Hide() end
        skin = CreateFrame("Frame", nil, f, BackdropTemplateMixin and "BackdropTemplate")
        skin:SetPoint("TOPLEFT", -10, 10)
        skin:SetPoint("BOTTOMRIGHT", 10, -10)
        skin:SetFrameLevel(f:GetFrameLevel())
        skin:SetBackdrop({ edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border", edgeSize = 32 })
        return nil
    end
    skin:ClearAllPoints()
    skin:SetPoint("TOPLEFT", -5, 22)
    skin:SetPoint("BOTTOMRIGHT", 5, -5)
    if type(skin.CloseButton) ~= "table" and opt.close then
        local made, x = pcall(CreateFrame, "Button", nil, skin, "UIPanelCloseButtonDefaultAnchors")
        if made then skin.CloseButton = x end
    end
    local base = f:GetFrameLevel()
    skin:SetFrameLevel(base)
    for key, level in pairs(LEVELS) do
        if type(skin[key]) == "table" then skin[key]:SetFrameLevel(base + level) end
    end
    if type(skin.CloseButton) == "table" then skin.CloseButton:SetScript("OnClick", opt.close) end
    if skin.SetTitle then skin:SetTitle(title or "") end
    if opt.portrait and skin.SetPortraitToAsset then skin:SetPortraitToAsset(opt.portrait) end
    -- The frame paints its own stone, darker, so that the texts stay easy to read
    if type(skin.Bg) == "table" then skin.Bg:Hide() end
    if type(skin.TopTileStreaks) == "table" then skin.TopTileStreaks:Hide() end
    f:SetBackdrop(nil)
    f.flat = true
    -- The title bar moves the window too
    skin:EnableMouse(true)
    skin:RegisterForDrag("LeftButton")
    skin:SetScript("OnDragStart", function() local h = f:GetScript("OnDragStart") if h then h(f) end end)
    skin:SetScript("OnDragStop", function() local h = f:GetScript("OnDragStop") if h then h(f) end end)
    if f.SetClampRectInsets then f:SetClampRectInsets(-8, 8, opt.portrait and 30 or 24, -8) end
    -- Ground of the frame carried under the inner side of the metal
    local ground = f.bg or f.stone
    if ground then
        ground:ClearAllPoints()
        ground:SetPoint("TOPLEFT", opt.portrait and -3 or 1, 1)
        ground:SetPoint("BOTTOMRIGHT", 3, -7)
    end
    f.skin = skin
    return skin
end

-- Texture of the client's atlas, when this client has it
local function HasAtlas(name)
    return C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(name) ~= nil
end
function ns.Atlas(parent, name, layer, sub)
    if not ns.Blizzard() or not HasAtlas(name) then return nil end
    local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub or 0)
    t:SetAtlas(name)
    return t
end

-- Inner panel of the game's windows: carved frame on a dark ground
function ns.GamePanel(f)
    local border = ns.Atlas(f, "common-insideframe", "BORDER")
    if not border then return end
    border:SetPoint("TOPLEFT", 1, -1)
    border:SetPoint("BOTTOMRIGHT", -1, 1)
    f.flat = true
    f:SetBackdrop({ bgFile = WHITE })
    f:SetBackdropColor(0.05, 0.04, 0.03, 0.55)
end

-- Red button of the game
function ns.GameButton(b)
    if ns.Book() then return ns.BookButton(b) end
    if not ns.Blizzard() then return end
    b.flat = true
    b:SetBackdrop(nil)
    local function Skin(file, layer)
        local t = {}
        for i, c in ipairs({ { 0, 0.09375 }, { 0.09375, 0.53125 }, { 0.53125, 0.625 } }) do
            t[i] = b:CreateTexture(nil, layer)
            t[i]:SetTexture("Interface\\Buttons\\UI-Panel-Button-" .. file)
            t[i]:SetTexCoord(c[1], c[2], 0, 0.6875)
        end
        t[1]:SetPoint("TOPLEFT") t[1]:SetPoint("BOTTOMLEFT") t[1]:SetWidth(12)
        t[3]:SetPoint("TOPRIGHT") t[3]:SetPoint("BOTTOMRIGHT") t[3]:SetWidth(12)
        t[2]:SetPoint("TOPLEFT", t[1], "TOPRIGHT") t[2]:SetPoint("BOTTOMRIGHT", t[3], "BOTTOMLEFT")
        return t
    end
    local up = Skin("Up", "BACKGROUND")
    local glow = b:CreateTexture(nil, "HIGHLIGHT")
    glow:SetTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")
    glow:SetTexCoord(0, 0.625, 0, 0.6875)
    glow:SetBlendMode("ADD")
    glow:SetAllPoints()
    b:HookScript("OnMouseDown", function() for _, t in ipairs(up) do t:SetTexture("Interface\\Buttons\\UI-Panel-Button-Down") end end)
    b:HookScript("OnMouseUp", function() for _, t in ipairs(up) do t:SetTexture("Interface\\Buttons\\UI-Panel-Button-Up") end end)
    if b.text then b.text:SetTextColor(1, 0.82, 0) end
end

-- Background of a window: flat colour, or the game's stone
function ns.PaintBackground(t, alpha)
    if ns.Blizzard() then
        t:SetTexture("Interface\\FrameGeneral\\UI-Background-Rock", "REPEAT", "REPEAT")
        if t.SetHorizTile then t:SetHorizTile(true) t:SetVertTile(true) end
        t:SetVertexColor(0.55, 0.55, 0.55, alpha or 1)
    else
        t:SetColorTexture(ns.PAL.win[1], ns.PAL.win[2], ns.PAL.win[3], alpha or 1)
    end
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

-- Font: use ElvUI's font when available, the game's own in the Blizzard and book themes
function ns.Font()
    local own = StyleFont(1)
    if own then return own end
    if ns.Blizzard() or ns.Book() then return STANDARD_TEXT_FONT end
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
        tt:AddLine(ns.BHEX.accent .. "FieldGuide|r  |cfff2f2f2" .. ns.pin.label .. "|r")
        if ns.pin.purpose then tt:AddLine(ns.pin.purpose, 1, 1, 1, true) end
        tt:Show()
        busy = false
    end)
end

-- The pin of the map goes away when the player gets there, whoever has put it down. The map itself is asked each time:
-- nothing to remember, so this also works after a reload and for a pin that was there before.
do
    local ARRIVED = 15          -- yards
    local HERE = 20             -- seconds a pin put down right next to the player stays
    local key, since, away
    -- Yards between the player and a point of a map (0-1), or nil
    local function Yards(map, x, y)
        local HBD = LibStub("HereBeDragons-2.0", true)
        if HBD then
            local px, py, here = HBD:GetPlayerWorldPosition()
            local qx, qy, there = HBD:GetWorldCoordinatesFromZone(x, y, map)
            if qx and px and not ns.IsSecret(px) then
                if here == there then return math.sqrt((px - qx) ^ 2 + (py - qy) ^ 2) end
            end
        end
        -- The library cannot tell: the game's own figures (nothing on another continent)
        local pos = C_Map.GetPlayerMapPosition(map, "player")
        local w, h
        if C_Map.GetMapWorldSize then w, h = C_Map.GetMapWorldSize(map) end
        if not pos or not w or ns.IsSecret(w) then return nil end
        local u, v = pos:GetXY()
        if not u or ns.IsSecret(u) then return nil end
        return math.sqrt(((u - x) * w) ^ 2 + ((v - y) * h) ^ 2)
    end
    local function Look()
        local wp = C_Map.GetUserWaypoint()
        local pos = wp and wp.position
        if not pos then key = nil return end
        local x, y
        if type(pos.GetXY) == "function" then x, y = pos:GetXY() else x, y = pos.x, pos.y end
        if not x or ns.IsSecret(x) or ns.IsSecret(wp.uiMapID) then return end
        local k = ("%d:%.4f:%.4f"):format(wp.uiMapID, x, y)
        if k ~= key then key, since, away = k, GetTime(), false end
        local d = Yards(wp.uiMapID, x, y)
        if not d then return end
        if d > ARRIVED then away = true return end
        if not away and GetTime() - since < HERE then return end
        if C_SuperTrack and C_SuperTrack.IsSuperTrackingUserWaypoint and C_SuperTrack.IsSuperTrackingUserWaypoint() then
            C_SuperTrack.SetSuperTrackedUserWaypoint(false)
        end
        C_Map.ClearUserWaypoint()
        key, ns.pin = nil, nil
    end
    if C_Map and C_Map.GetUserWaypoint and C_Map.ClearUserWaypoint then C_Timer.NewTicker(0.25, Look) end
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
        window = { scale = 1, alpha = 1, session = true, layout = "home", cover = "faction", style = "auto" },
        spawns = { enabled = true, bundled = true, recorded = true },
        guide = { priority = "balanced", ahSource = "auto", gathered = "free" },
        leveling = { enabled = false, mode = "fast", auto = false, party = true, escort = true, map = true, minimap = true, panel = true, panelLook = "full", markNpc = true, markIcon = 1, superTrack = true, arrow = true, arrowFree = true, arrowScale = 1, avoid = true, autoAccept = true, autoTurnin = true, confirmSkip = true, buffGrind = true, bashing = true, hideGame = false, hideAddons = false, trackers = {}, lock = false,
            hearth = true, routeStyle = "solo", autoShare = true, next = 3, scale = 1, alpha = 0.92, width = 290,
            harvest = true, detour = 0.15, dungeonPos = true, dungeonMap = true, dungeonFollow = true, dungeonZoom = 1 },
    },
    global = {
        questPlaces = {},    -- [quest][objective] = { map, x, y }: places read in game for the quests the data cannot place
        dungeonBosses = {},  -- [instance][encounter] = { name, x, y, z }: bosses met where the data have none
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
        leveling = { skipped = {}, pace = 1 },   -- levelling guide: quests left out, pace against the estimates, flight points
    },
}

function FG:OnInitialize()
    -- Settings belong to each character. Up to now they were shared by the account ("Default"):
    -- a character that used them starts with a copy of them, then goes its own way.
    self.db = LibStub("AceDB-3.0"):New("FieldGuideDB", defaults)
    -- The old levelling styles are gone: the guide always goes for the best XP per hour (Solo / In group / Quests and dungeons)
    self.db.profile.leveling.mode = "fast"
    ns.db = self.db
    if self.db:GetCurrentProfile() == "Default" then
        self.db:SetProfile(self.db.keys.char)
        self.db:CopyProfile("Default", true)
    end
    ns.Leveling:Prepare()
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
    ns.Leveling:Init()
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
    elseif msg == "guide" or msg == "leveling" or msg == "level" then
        ns.Leveling:Toggle()
    elseif msg == "reset" then
        ns.Tracker:ResetSession()
        self:Print(L["Session reset."])
    else
        self:Print(L["Usage: /fg [guide | options | reset]"])
    end
end
