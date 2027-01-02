-- FieldGuide - "open book" theme: cover, parchment pages, gems, banner of the tracking panel, red buttons.
-- Every texture of Media\Book is the addon's own drawing.
local _, ns = ...

local ART = ns.MEDIA .. "Book\\"
local WHITE = "Interface\\Buttons\\WHITE8X8"
ns.BOOK_ART = ART

local GOLD, INK = { 1.000, 0.847, 0.290 }, { 0.140, 0.065, 0.015 }

---------------------------------------------------------------------------
-- Ink: colours of the game (item quality, difficulty...) made for dark grounds are darkened to stay readable on parchment
---------------------------------------------------------------------------
local function Lum(r, g, b)
    local function f(v) return v <= 0.04 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4 end
    return 0.2126 * f(r) + 0.7152 * f(g) + 0.0722 * f(b)
end
local DARK = 0.060      -- contrast of 4.5 at least on the pages
local known = {}
function ns.Ink(r, g, b)
    local key = math.floor(r * 255 + 0.5) * 65536 + math.floor(g * 255 + 0.5) * 256 + math.floor(b * 255 + 0.5)
    local c = known[key]
    if not c then
        if math.min(r, g, b) > 0.75 then
            c = INK
        else
            -- Yellow would turn into the same olive as green
            if r > 0.7 and g > 0.7 and b < 0.5 then g = g * 0.74 end
            while Lum(r, g, b) > DARK do r, g, b = r * 0.96, g * 0.96, b * 0.96 end
            c = { r, g, b }
        end
        known[key] = c
    end
    return c[1], c[2], c[3]
end
local function Code(a, r, g, b)
    local x, y, z = ns.Ink(tonumber(r, 16) / 255, tonumber(g, 16) / 255, tonumber(b, 16) / 255)
    return ("|c%s%02x%02x%02x"):format(a, math.floor(x * 255 + 0.5), math.floor(y * 255 + 0.5), math.floor(z * 255 + 0.5))
end

-- Text written on the pages. fs.raw = true: on a dark ground (selected line, red button), colours left as they are
function ns.InkText(fs)
    if not (ns.Book() or ns.LightStyle and ns.LightStyle()) then return fs end
    local Color, Set = fs.SetTextColor, fs.SetText
    function fs:SetTextColor(r, g, b, a)
        if not self.raw then r, g, b = ns.Ink(r, g, b) end
        Color(self, r, g, b, a)
    end
    function fs:SetText(t)
        if type(t) == "string" and not ns.IsSecret(t) and not self.raw then
            t = t:gsub("|c(%x%x)(%x%x)(%x%x)(%x%x)", Code)
        end
        Set(self, t)
    end
    return fs
end

-- Colour of a text on a lit (dark) ground, and back
function ns.LitText(fs, r, g, b)
    if ns.Book() then
        fs.raw = true
        r, g, b = GOLD[1], GOLD[2], GOLD[3]
    elseif ns.LightStyle and ns.LightStyle() then     -- light window: cream text on the lit green
        fs.raw = true
        r, g, b = 0.969, 0.937, 0.863
    end
    fs:SetTextColor(r, g, b)
end
function ns.PlainText(fs, c)
    fs.raw = nil
    fs:SetTextColor(c[1], c[2], c[3])
end

-- Cover: blue for the Alliance, dark red for the Horde, unless another colour is chosen
---------------------------------------------------------------------------
local COVER = {
    blue = { 0.215, 0.390, 0.690 }, red = { 0.420, 0.055, 0.045 }, green = { 0.130, 0.400, 0.190 }, purple = { 0.390, 0.210, 0.600 },
    teal = { 0.090, 0.420, 0.450 }, brown = { 0.450, 0.280, 0.140 }, black = { 0.190, 0.180, 0.190 },
}
-- Covers whose banner is black, and those whose buttons are of brown leather instead of red
local BLACK_CLOTH = { red = true, brown = true, black = true }
local LEATHER = { red = true, brown = true }
function ns.LeatherButtons() return LEATHER[ns.CoverKey()] or false end
local function Cloth()
    local k = ns.CoverKey()
    if BLACK_CLOTH[k] then return { 0.200, 0.180, 0.170 } end
    local c = COVER[k]
    return { c[1] * 0.8, c[2] * 0.8, c[3] * 0.8 }
end
-- Colours of the tracking panel: those written for the blue and the black cloth, or worked out from the cover
local SHADE = { win = 0.30, header = 0.25, strip = 0.25, card = 0.22, box = 0.22, input = 0.18, hover = 0.55, sel = 0.55 }
function ns.BannerPalette(set)
    local k = ns.CoverKey()
    if BLACK_CLOTH[k] then return set.red end
    if set[k] then return set[k] end
    local p, c = {}, COVER[k]
    for key, v in pairs(set.blue) do
        local s = SHADE[key]
        p[key] = s and { c[1] * s, c[2] * s, c[3] * s } or v
    end
    set[k] = p
    return p
end
function ns.CoverKey()
    local k = ns.db and ns.db.profile.window.cover
    if COVER[k or ""] then return k end
    return UnitFactionGroup("player") == "Horde" and "red" or "blue"
end
function ns.CoverColor() return COVER[ns.CoverKey()] end
function ns.SetCover(k)
    ns.db.profile.window.cover = k
    if not ns.Book() then return end
    C_Timer.After(0, function()
        ns.ApplyTheme()
        ns.Window:Rebuild()
    end)
end

local function Tex(parent, name, layer, sub)
    local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub or 0)
    t:SetTexture(ART .. name)
    return t
end

-- Three slices of a texture over a frame's width; "cut" is the share of each end, "w" their width on screen
local function Slices(parent, name, layer, sub, cut, w)
    local l, m, r = Tex(parent, name, layer, sub), Tex(parent, name, layer, sub), Tex(parent, name, layer, sub)
    l:SetTexCoord(0, cut, 0, 1)
    m:SetTexCoord(cut, 1 - cut, 0, 1)
    r:SetTexCoord(1 - cut, 1, 0, 1)
    l:SetWidth(w)
    r:SetWidth(w)
    m:SetPoint("TOPLEFT", l, "TOPRIGHT")
    m:SetPoint("BOTTOMRIGHT", r, "BOTTOMLEFT")
    return l, m, r
end

---------------------------------------------------------------------------
-- The book around the window
---------------------------------------------------------------------------
-- Room taken by the cover on each side of the pages
ns.BOOK_EDGE = 40
function ns.BookFrame(f)
    if not ns.Book() then return end
    f:SetBackdrop(nil)
    f.flat = true
    if f.bg then f.bg:Hide() end
    local E = ns.BOOK_EDGE
    local s = CreateFrame("Frame", nil, f)
    s:SetFrameLevel(f:GetFrameLevel())
    s:SetPoint("TOPLEFT", -E, E)
    s:SetPoint("BOTTOMRIGHT", E, -E)
    f.book = s
    -- The cover moves the window too
    s:EnableMouse(true)
    s:RegisterForDrag("LeftButton")
    s:SetScript("OnDragStart", function() local h = f:GetScript("OnDragStart") if h then h(f) end end)
    s:SetScript("OnDragStop", function() local h = f:GetScript("OnDragStop") if h then h(f) end end)
    f:SetClampRectInsets(-E, E, E + 24, -E)

    local c = ns.CoverColor()
    local cover = Tex(s, "Cloth", "BACKGROUND", 0)
    cover:SetPoint("TOPLEFT", 8, -8)
    cover:SetPoint("BOTTOMRIGHT", -8, 8)
    cover:SetVertexColor(c[1], c[2], c[3], 1)

    -- Pages: the right one is the mirror of the left one; the edges of the other sheets show around them
    local P = 10
    local left, right = Tex(s, "Page", "BACKGROUND", 2), Tex(s, "Page", "BACKGROUND", 2)
    left:SetPoint("TOPLEFT", f, "TOPLEFT", -P, P)
    left:SetPoint("BOTTOMRIGHT", f, "BOTTOM", 0, -P)
    right:SetTexCoord(1, 0, 0, 1)
    for _, t in ipairs({ left, right }) do t:SetVertexColor(ns.PAPER, ns.PAPER, ns.PAPER, 1) end
    right:SetPoint("TOPRIGHT", f, "TOPRIGHT", P, P)
    right:SetPoint("BOTTOMLEFT", f, "BOTTOM", 0, -P)
    local fold = s:CreateTexture(nil, "BACKGROUND", nil, 3)
    fold:SetColorTexture(0.227, 0.110, 0.016, 0.85)
    fold:SetWidth(2)
    fold:SetPoint("TOP", f, "TOP", 0, -14)
    fold:SetPoint("BOTTOM", f, "BOTTOM", 0, 2)
    s.paper = { cover, left, right }
    function s:Paint(alpha) for _, t in ipairs(self.paper) do t:SetAlpha(alpha) end end

    -- Gold frame, corners and gems
    local T = 22
    for _, side in ipairs({ "TOP", "BOTTOM" }) do
        local t = Tex(s, "EdgeH", "BORDER", 1)
        t:SetHeight(T)
        t:SetPoint(side .. "LEFT", 20, 0)
        t:SetPoint(side .. "RIGHT", -20, 0)
    end
    for _, side in ipairs({ "LEFT", "RIGHT" }) do
        local t = Tex(s, "EdgeV", "BORDER", 1)
        t:SetWidth(T)
        t:SetPoint("TOP" .. side, 0, -20)
        t:SetPoint("BOTTOM" .. side, 0, 20)
    end
    -- Over the pages, under what is written on them
    for _, k in ipairs({ { "TOPLEFT", 0, 1, 0, 1, -1, 1 }, { "TOPRIGHT", 1, 0, 0, 1, 1, 1 }, { "BOTTOMLEFT", 0, 1, 1, 0, -1, -1 }, { "BOTTOMRIGHT", 1, 0, 1, 0, 1, -1 } }) do
        local t = Tex(s, "Corner", "BORDER", 3)
        t:SetSize(84, 84)
        t:SetTexCoord(k[2], k[3], k[4], k[5])
        t:SetPoint(k[1], k[6] * 5, k[7] * 5)
    end
    for _, side in ipairs({ "LEFT", "RIGHT" }) do
        local t = Tex(s, "GemV", "BORDER", 3)
        t:SetSize(36, 72)
        t:SetPoint("CENTER", s, side, side == "LEFT" and T / 2 or -T / 2, 0)
    end
    local t = Tex(s, "GemH", "BORDER", 3)
    t:SetSize(72, 36)
    t:SetPoint("CENTER", s, "BOTTOM", 0, T / 2)

    -- The medallion of the addon closes the cover
    local logo = CreateFrame("Frame", nil, s)
    logo:SetFrameLevel(f:GetFrameLevel() + 40)
    logo:SetSize(92, 92)
    logo:SetPoint("CENTER", s, "TOP", 0, -12)
    local icon = logo:CreateTexture(nil, "ARTWORK")
    icon:SetAllPoints()
    icon:SetTexture(ns.MEDIA .. "Logo")
    return s
end

---------------------------------------------------------------------------
-- The banner of the tracking panel: cloth hanging from a rod; it follows every change of size
---------------------------------------------------------------------------
function ns.BannerFrame(f)
    if not ns.Book() then return end
    f:SetBackdrop(nil)
    f.flat = true
    local TOP, TAIL = 24, 30
    -- Bounds of the whole drawing: the handles that resize the panel are placed on them
    local s = CreateFrame("Frame", nil, f)
    s:SetFrameLevel(f:GetFrameLevel())
    s:SetPoint("TOPLEFT", -4, TOP)
    s:SetPoint("BOTTOMRIGHT", 4, -TAIL)
    f.banner = s
    local c = Cloth()
    local cloth, tail = Tex(f, "Cloth", "BACKGROUND", 0), Tex(f, "Tail", "BACKGROUND", 0)
    cloth:SetPoint("TOPLEFT", 0, TOP - 10)
    cloth:SetPoint("BOTTOMRIGHT")
    tail:SetHeight(TAIL)
    tail:SetPoint("TOPLEFT", f, "BOTTOMLEFT", -3, 0)
    tail:SetPoint("TOPRIGHT", f, "BOTTOMRIGHT", 3, 0)
    cloth:SetVertexColor(c[1], c[2], c[3], 1)
    tail:SetVertexColor(c[1], c[2], c[3], 1)
    for _, side in ipairs({ "LEFT", "RIGHT" }) do
        local t = Tex(f, "Cord", "BACKGROUND", 3)
        t:SetWidth(10)
        t:SetPoint("TOP" .. side, side == "LEFT" and -5 or 5, TOP - 10)
        t:SetPoint("BOTTOM" .. side, side == "LEFT" and -5 or 5, 1 - TAIL)
    end
    local trim = Tex(f, "Trim", "BACKGROUND", 2)
    trim:SetAllPoints(tail)
    local l, _, r = Slices(f, "Rod", "BACKGROUND", 5, 0.25, 26)
    l:SetHeight(26)
    r:SetHeight(26)
    l:SetPoint("TOPLEFT", s, "TOPLEFT", -8, 1)
    r:SetPoint("TOPRIGHT", s, "TOPRIGHT", 8, 1)
    function s:Paint(alpha)
        cloth:SetAlpha(alpha)
        tail:SetAlpha(alpha)
    end
    f:SetClampRectInsets(-12, 12, TOP, -TAIL)
    return s
end

-- Button with a gold border: red, or brown leather with the red and brown covers
function ns.BookButton(b)
    b.flat = true
    b:SetBackdrop(nil)
    local l, m, r = Slices(b, ns.LeatherButtons() and "ButtonDark" or "Button", "BACKGROUND", 0, 0.125, 12)
    l:SetPoint("TOPLEFT", -1, 1)
    l:SetPoint("BOTTOMLEFT", -1, -1)
    r:SetPoint("TOPRIGHT", 1, 1)
    r:SetPoint("BOTTOMRIGHT", 1, -1)
    local function Tone(v) for _, t in ipairs({ l, m, r }) do t:SetVertexColor(v, v, v, 1) end end
    Tone(0.94)
    b:HookScript("OnEnter", function() Tone(1) end)
    b:HookScript("OnLeave", function() Tone(0.94) end)
    b:HookScript("OnMouseDown", function() Tone(0.7) end)
    b:HookScript("OnMouseUp", function() Tone(1) end)
    if b.text then ns.LitText(b.text, 1, 1, 1) end
end

-- Mark of a step: "!" take, "?" hand in, swords do or kill, wing discover
local MARK = { accept = 0, turnin = 1, objective = 2, grind = 2, boss = 2, flight = 3 }
function ns.SetMark(t, kind)
    local i = MARK[kind or ""]
    t:SetShown(i ~= nil)
    if not i then return end
    t:SetTexture(ART .. "Marks")
    t:SetTexCoord(i / 4, (i + 1) / 4, 0, 1)
    t:SetVertexColor(1, 1, 1, 1)
end

-- The game's own profession icons
local ICON = { leveling = "INV_Misc_Map_01", all = "INV_Misc_Bag_08", herb = "Trade_Herbalism", ore = "Trade_Mining", skin = "INV_Misc_Pelt_Wolf_01",
    fish = "Trade_Fishing", lock = "Spell_Nature_MoonKey", cook = "INV_Misc_Food_15", alch = "Trade_Alchemy", bs = "Trade_BlackSmithing",
    tail = "Trade_Tailoring", ench = "Trade_Engraving", eng = "Trade_Engineering", lw = "Trade_LeatherWorking", fa = "Spell_Holy_SealOfSacrifice", poison = "Trade_BrewPoison" }
function ns.ProfIcon(parent, key, size)
    local ring = parent:CreateTexture(nil, "ARTWORK", nil, 0)
    ring:SetTexture(WHITE)
    ring:SetVertexColor(0.40, 0.24, 0.06, 1)
    ring:SetSize(size + 2, size + 2)
    local t = parent:CreateTexture(nil, "ARTWORK", nil, 1)
    t:SetTexture("Interface\\Icons\\" .. (ICON[key] or "INV_Misc_Bag_08"))
    t:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    t:SetPoint("CENTER", ring)
    t:SetSize(size, size)
    return ring
end
