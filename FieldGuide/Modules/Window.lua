-- FieldGuide - main window (ElvUI-like flat style)
local _, ns = ...
local L, FG = ns.L, ns.FG

local Window = {}
ns.Window = Window

local WHITE = "Interface\\Buttons\\WHITE8X8"
local BD = { bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 }
local TEMPLATE = BackdropTemplateMixin and "BackdropTemplate" or nil
local W, H = 1000, 660
local MIN_W, MIN_H, MAX_W, MAX_H = 620, 624, 2400, 1600
local GAP, BAR_PAD, CARD_H, CARD_MIN = 10, 8, 88, 200
local LIST_W, ROW_H = 270, 26
local FONT
local A, AD = ns.ACCENT, ns.ACCENT_DARK
local P, HEX = ns.PAL, ns.HEX
local MUTED = P.muted
local T, TA = ns.BPAL, ns.BACCENT     -- colours of the tooltips

local state = { faction = "all", tab = "all", cont = "all", harv = false, grey = false, myZone = false, q = "", sel = nil, status = nil }

---------------------------------------------------------------------------
-- Widget helpers
---------------------------------------------------------------------------
-- Flat box in a palette colour (ns.PAL key), with the palette border
local function Box(parent, key, kind, alpha, pal)
    local f = CreateFrame(kind or "Frame", nil, parent, TEMPLATE)
    ns.Backdrop(f, key, alpha, pal)
    return f
end

-- Number of columns that fit in a width, and the width of each column
local function Grid(width, count, minCell, gap)
    gap = gap or 8
    local cols = math.max(1, math.min(count, math.floor((width + gap) / (minCell + gap))))
    return cols, (width - (cols - 1) * gap) / cols
end

local function Text(parent, size, color, justify, plain)
    local fs = parent:CreateFontString(nil, "OVERLAY")
    if not plain then ns.InkText(fs) end
    fs:SetFont(size >= 17 and ns.TitleFont() or FONT, size, "")
    local c = color or P.text
    fs:SetTextColor(c[1], c[2], c[3])
    fs:SetJustifyH(justify or "LEFT")
    fs:SetWordWrap(false)
    return fs
end

local function Tip(frame, text)
    frame:SetScript("OnEnter", function(self)
        -- Anchored on the left edge and kept on screen (a centred tooltip was cut off at the screen edge)
        GameTooltip:SetOwner(self, "ANCHOR_NONE")
        GameTooltip:ClearAllPoints()
        GameTooltip:SetPoint("TOPLEFT", self, "BOTTOMLEFT", 0, -4)
        GameTooltip:SetClampedToScreen(true)
        GameTooltip:SetText(type(text) == "function" and text() or text, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", GameTooltip_Hide)
end

local function HoverBorder(btn)
    btn:HookScript("OnEnter", function(self) self:SetBackdropBorderColor(A[1], A[2], A[3], 1) end)
    btn:HookScript("OnLeave", function(self) self:SetBackdropBorderColor(P.border[1], P.border[2], P.border[3], 1) end)
end

local MEDIA = ns.MEDIA

-- Small tinted icon from the addon's own textures
local function Icon(parent, name, size, color)
    local t = parent:CreateTexture(nil, "ARTWORK")
    t:SetSize(size, size)
    t:SetTexture(MEDIA .. name)
    local c = color or MUTED
    t:SetVertexColor(c[1], c[2], c[3], 1)
    return t
end

-- Segmented button group (same height as the search box)
local function SegGroup(parent, items, onClick, isToggle)
    local g = Box(parent, "input")
    g:SetHeight(32)
    g.buttons = {}
    local x = 2
    for _, it in ipairs(items) do
        local b = CreateFrame("Button", nil, g, TEMPLATE)
        b:SetBackdrop({ bgFile = WHITE })
        b:SetHeight(26)
        b.text = Text(b, 13, MUTED, "CENTER")
        b.text:SetText(it.label)
        local tw = math.ceil(b.text:GetStringWidth())
        local w = tw + 24
        b.text:SetPoint("CENTER")
        b:SetWidth(w)
        b:SetPoint("LEFT", g, "LEFT", x, 0)
        x = x + w + 2
        b.key, b.label = it.key, it.label
        b:SetScript("OnClick", function() onClick(it.key) end)
        if it.tip then Tip(b, it.tip) end
        g.buttons[#g.buttons + 1] = b
    end
    g:SetWidth(x)
    function g:Update(isOn)
        for _, b in ipairs(self.buttons) do
            local on = isOn(b.key)
            if on then
                b:SetBackdropColor(AD[1], AD[2], AD[3], 1)
                ns.LitText(b.text, 1, 1, 1)
            else
                b:SetBackdropColor(0, 0, 0, 0)
                ns.PlainText(b.text, MUTED)
            end
        end
    end
    return g
end

-- Vertical scroll area: mouse wheel, draggable thumb, click on the track to jump
local function ScrollArea(parent)
    local sf = CreateFrame("ScrollFrame", nil, parent)
    local child = CreateFrame("Frame", nil, sf)
    child:SetSize(1, 1)
    sf:SetScrollChild(child)
    sf.child = child
    local function MaxScroll() return math.max(0, sf.child:GetHeight() - sf:GetHeight()) end
    local function SetScroll(v)
        sf:SetVerticalScroll(math.min(MaxScroll(), math.max(0, v)))
        sf:UpdateThumb()
    end
    sf.SetScroll = SetScroll
    -- Bring the band [top, top + h] into view, centered when it was outside
    function sf:Reveal(top, h)
        local cur, viewH = self:GetVerticalScroll(), self:GetHeight()
        if top >= cur and top + h <= cur + viewH then return end
        SetScroll(top - (viewH - h) / 2)
    end

    -- Track along the right edge (wider than the visible bar, easier to grab)
    local track = CreateFrame("Button", nil, sf)
    track:SetPoint("TOPRIGHT")
    track:SetPoint("BOTTOMRIGHT")
    track:SetWidth(12)
    track:SetFrameLevel(sf:GetFrameLevel() + 20)
    local thumb = CreateFrame("Button", nil, track)
    thumb:SetWidth(12)
    thumb:SetFrameLevel(track:GetFrameLevel() + 1)
    thumb.bar = thumb:CreateTexture(nil, "OVERLAY")
    thumb.bar:SetPoint("TOPRIGHT", -1, 0)
    thumb.bar:SetPoint("BOTTOMRIGHT", -1, 0)
    thumb.bar:SetWidth(4)
    local function Paint(hover)
        if hover then
            thumb.bar:SetColorTexture(A[1], A[2], A[3], 1)
            thumb.bar:SetWidth(6)
        else
            thumb.bar:SetColorTexture(P.border[1] + 0.06, P.border[2] + 0.06, P.border[3] + 0.08, 1)
            thumb.bar:SetWidth(4)
        end
    end
    Paint(false)
    sf.thumb = thumb

    function sf:UpdateThumb()
        local viewH, contentH = self:GetHeight(), self.child:GetHeight()
        -- A taller view (window resized) lowers the scroll range: keep the offset inside it
        local maxScroll = math.max(0, contentH - viewH)
        if self:GetVerticalScroll() > maxScroll then self:SetVerticalScroll(maxScroll) end
        if contentH <= viewH + 1 then track:Hide() return end
        track:Show()
        local h = math.max(20, viewH * viewH / contentH)
        local pos = self:GetVerticalScroll() / (contentH - viewH)
        thumb:SetHeight(h)
        thumb:ClearAllPoints()
        thumb:SetPoint("TOPRIGHT", track, "TOPRIGHT", 0, -(viewH - h) * pos)
    end

    -- Drag the thumb: the scroll follows the cursor
    local function StopDrag()
        thumb:SetScript("OnUpdate", nil)
        thumb.dragging = nil
        if not thumb:IsMouseOver() then Paint(false) end
    end
    thumb:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" then return end
        local scale = self:GetEffectiveScale()
        local _, startY = GetCursorPosition()
        startY = startY / scale
        local startScroll = sf:GetVerticalScroll()
        self.dragging = true
        self:SetScript("OnUpdate", function()
            if not IsMouseButtonDown("LeftButton") then StopDrag() return end
            local _, y = GetCursorPosition()
            local free = sf:GetHeight() - thumb:GetHeight()
            if free <= 0 then return end
            SetScroll(startScroll + (startY - y / scale) * MaxScroll() / free)
        end)
    end)
    thumb:SetScript("OnMouseUp", StopDrag)
    thumb:SetScript("OnEnter", function() Paint(true) end)
    thumb:SetScript("OnLeave", function(self) if not self.dragging then Paint(false) end end)
    -- Click on the track: one page up or down
    track:SetScript("OnClick", function(self)
        local _, y = GetCursorPosition()
        y = y / self:GetEffectiveScale()
        local top = thumb:GetTop() or 0
        local page = sf:GetHeight() * 0.9
        SetScroll(sf:GetVerticalScroll() + (y > top and -page or page))
    end)

    sf:EnableMouseWheel(true)
    sf:SetScript("OnMouseWheel", function(self, delta) SetScroll(self:GetVerticalScroll() - delta * 52) end)
    sf:SetScript("OnSizeChanged", function(self, w) self.child:SetWidth(w) self:UpdateThumb() end)
    return sf
end

-- Pools for dynamic detail widgets
local pools = {}
local function Acquire(kind, factory)
    pools[kind] = pools[kind] or { free = {}, used = {} }
    local p = pools[kind]
    local w = table.remove(p.free) or factory()
    p.used[#p.used + 1] = w
    w:Show()
    return w
end
local function ReleaseAll()
    for _, p in pairs(pools) do
        for _, w in ipairs(p.used) do
            w:Hide()
            w:ClearAllPoints()
            -- Per-use settings back to their defaults
            if w.map and w.map.SetAlpha then w.map:SetAlpha(1) end
            if w.link then w.link:SetText("") w.go = nil end
            p.free[#p.free + 1] = w
        end
        wipe(p.used)
    end
end

---------------------------------------------------------------------------
-- Entries
---------------------------------------------------------------------------
local function MobEntries()
    local out = {}
    for _, prof in ipairs({ "ore", "herb" }) do
        local mobs = ns.db.global.learnedMobs[prof]
        if mobs and next(mobs) then
            out[#out + 1] = { key = "mobs_" .. prof, type = prof, mobs = mobs, req = 0,
                name = prof == "ore" and L["Creatures (mining)"] or L["Creatures (herbalism)"] }
        end
    end
    return out
end

local function EntryName(r)
    return r.name or ns.Data:Name(r)
end

-- Lower-case name without accents or colour codes, for alphabetical sorting
local ACCENTS = {
    ["à"] = "a", ["â"] = "a", ["ä"] = "a", ["á"] = "a", ["ã"] = "a", ["ç"] = "c", ["é"] = "e", ["è"] = "e", ["ê"] = "e", ["ë"] = "e",
    ["î"] = "i", ["ï"] = "i", ["í"] = "i", ["ô"] = "o", ["ö"] = "o", ["ó"] = "o", ["õ"] = "o", ["ù"] = "u", ["û"] = "u", ["ü"] = "u",
    ["ú"] = "u", ["ñ"] = "n", ["ß"] = "ss", ["œ"] = "oe", ["É"] = "e", ["È"] = "e", ["Ê"] = "e", ["À"] = "a", ["Â"] = "a", ["Ç"] = "c",
    ["Î"] = "i", ["Ô"] = "o", ["Ö"] = "o", ["Ü"] = "u", ["Ä"] = "a", ["Ë"] = "e", ["Ï"] = "i", ["Û"] = "u", ["Ù"] = "u",
    ["Á"] = "a", ["Í"] = "i", ["Ó"] = "o", ["Ú"] = "u", ["Ñ"] = "n", ["Œ"] = "oe", ["ò"] = "o", ["ì"] = "i", ["Ò"] = "o",
    ["Ì"] = "i", ["æ"] = "ae", ["Æ"] = "ae", ["ÿ"] = "y",
}
local GROUP_ORDER = { guide = -1, special = 1, quest = 2, raidloot = 3, vendor = 4, rvendor = 5, rquest = 6, rworld = 7, rtrainer = 8, rother = 9 }
local GROUP_LABEL = { special = "Special leathers and scales", quest = "Nat Pagle quest", raidloot = "Raid loot", vendor = "Sold by vendors",
    rvendor = "At vendors", rquest = "Quest rewards", rworld = "Loot and world objects",
    rtrainer = "At your profession trainer", rother = "Source not known yet", guide = "Levelling guide" }

-- Name colour of a recipe: its item quality, as in the game (white until the item is loaded)
local function QualityColor(r)
    if not r.item then return P.text end
    local _, _, quality = ns.GetItemInfo(r.item)
    return ns.QualityColor(quality) or P.text
end

-- Learning state of a recipe, shown on its required skill: known (grey), learnable now (green),
-- skill too low or profession not learned (red, as for the gathering professions)
-- With the game's colours: the colour of the craft at your skill (red = requirement not reached yet)
local function RecipeBand(r)
    local rank = FG:Skill(r.type)
    if not rank then return "none", ns.BAND.red end
    local diff = ns.Crafts.Difficulty(r.levels, rank)
    if diff then return diff, ns.BAND[diff] end
    if ns.Crafts:IsKnown(r) then return "grey", ns.BAND.grey end
    if (r.req or 0) > rank then return "red", ns.BAND.red end
    return "green", ns.BAND.green
end

-- Chance of a skill point per craft at the current skill: "100 %", "62 %", "0 %";
-- "Orange at 5" while the recipe cannot be learned yet
local function TierText(levels, diff, rank)
    if diff == "red" then return L["Orange at %d"]:format(levels[1]) end
    local chance = ns.Crafts.Chance(levels, rank) or 0
    return ("%d %%"):format(math.floor(chance * 100 + 0.5))
end

-- The four thresholds in their colours: "1 55 75 95"
local function LevelsText(levels)
    if not levels then return nil end
    local keys = { "orange", "yellow", "green", "grey" }
    local parts = {}
    for i, k in ipairs(keys) do parts[i] = "|c" .. ns.BAND[k][4] .. levels[i] .. "|r" end
    return table.concat(parts, "  ")
end

local function SortKey(name)
    name = tostring(name or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    for k, v in pairs(ACCENTS) do name = name:gsub(k, v) end
    return name:lower()
end

-- Other words a search finds an entry by: what it gives and the recipes of your professions that use it
-- (gathering), the crafted item and the reagents (recipes). Rebuilt for each list (names load over time).
local searchCache, searchGen = {}, 0
local function SearchText(r)
    local c = searchCache[r]
    if c and c[1] == searchGen then return c[2] end
    local words = {}
    local function addItem(id)
        local n = id and ns.GetItemInfo(id)
        if n then words[#words + 1] = n end
    end
    if r.craft then
        addItem(r.product)
        for i = 1, #(r.reagents or {}), 2 do addItem(r.reagents[i]) end
    else
        local ids = {}
        if r.item then ids[#ids + 1] = r.item end
        for _, id in ipairs(r.extra or {}) do ids[#ids + 1] = id end
        for _, id in ipairs(r.gives or {}) do ids[#ids + 1] = id end
        for _, id in ipairs(ids) do
            addItem(id)
            for _, u in ipairs(ns.Crafts:UsedIn(id)) do words[#words + 1] = u[2] end
        end
    end
    local text = SortKey(table.concat(words, "\n"))
    searchCache[r] = { searchGen, text }
    return text
end

local function Matches(r, q, here)
    -- "All" lists the gathering professions; each crafting profession has its own tab
    if state.tab == "all" then
        if ns.IS_CRAFT[r.type] then return false end
    elseif r.type ~= state.tab then
        return false
    end
    if r.mobs then return q == "" or SortKey(EntryName(r)):find(q, 1, true) end
    local band
    if r.craft then
        band = RecipeBand(r)
        -- Vendor faction: recipes sold only to the other faction are hidden (drops and world objects stay)
        if state.faction ~= "all" and r.group == "rvendor" and #ns.Crafts:Vendors(r, state.faction) == 0
            and not (r.drop or r.object) then return false end
    else
        local rank = FG:EffSkill(r.type)
        band = r.loot and "none" or ns.Band(r.req, rank, ns.Data:Thresholds(r))
    end
    if state.harv and band == "red" then return false end
    if state.grey and band == "grey" then return false end
    local zones = ns.Data:Zones(r)
    if state.cont ~= "all" then
        local ok = false
        for _, id in ipairs(zones) do if ns.Data.Continent(id) == state.cont then ok = true break end end
        if not ok then return false end
    end
    if state.myZone then
        local ok = false
        for _, id in ipairs(zones) do if id == here then ok = true break end end
        if not ok then return false end
    end
    if q ~= "" then
        if SortKey(EntryName(r)):find(q, 1, true) then return true end
        for _, id in ipairs(zones) do
            if SortKey(ns.ZoneName(id)):find(q, 1, true) then return true end
        end
        return SearchText(r):find(q, 1, true) ~= nil
    end
    return true
end

function Window:BuildList()
    -- Accents and case are ignored: "baton des ames" finds "Bâton des âmes"
    local q = SortKey(state.q or "")
    searchGen = searchGen + 1
    local here = ns.CurrentZone()
    local list = {}
    for _, r in ipairs(ns.Data.Resources) do
        if Matches(r, q, here) then list[#list + 1] = r end
    end
    for _, r in ipairs(MobEntries()) do
        if Matches(r, q, here) then list[#list + 1] = r end
    end
    -- Profession tab: its levelling guide first (not filtered, hidden while searching), learned or not
    if state.tab ~= "all" and ns.L["PROF_" .. state.tab] and q == "" then
        self.guideEntries = self.guideEntries or {}
        local g = self.guideEntries[state.tab]
        if not g then
            g = { key = "guide_" .. state.tab, type = state.tab, guide = true, group = "guide", req = 0, name = L["Levelling guide"] }
            self.guideEntries[state.tab] = g
        end
        list[#list + 1] = g
    end
    -- Profession order, then required level, then name (alphabetical, accents ignored)
    local rank, names = {}, {}
    for i, p in ipairs(ns.ALLPROFS) do rank[p] = i end
    for _, r in ipairs(list) do names[r] = SortKey(EntryName(r)) end
    table.sort(list, function(a, b)
        if a.type ~= b.type then return (rank[a.type] or 99) < (rank[b.type] or 99) end
        local ga, gb = GROUP_ORDER[a.group or ""] or 0, GROUP_ORDER[b.group or ""] or 0
        if ga ~= gb then return ga < gb end -- grouped entries (special skins, quest fish) after the others
        if a.req ~= b.req then return a.req < b.req end
        return names[a] < names[b]
    end)
    return list
end

-- Square buttons of the header (options, close)
local function HeaderButtons(parent, f)
    local close = Box(parent, "win", "Button")
    close:SetSize(26, 26)
    local x = Icon(close, "Close", 12)
    x:SetPoint("CENTER")
    if ns.Blizzard() then
        close:SetBackdrop(nil)
        x:SetTexture("Interface\\Buttons\\UI-Panel-MinimizeButton-Up")
        x:SetSize(32, 32)
        x:SetVertexColor(1, 1, 1, 1)
    end
    close:HookScript("OnEnter", function() x:SetVertexColor(1, ns.Blizzard() and 1 or 0.42, ns.Blizzard() and 0.7 or 0.42, 1) end)
    close:HookScript("OnLeave", function()
        if ns.Blizzard() then x:SetVertexColor(1, 1, 1, 1) else x:SetVertexColor(MUTED[1], MUTED[2], MUTED[3], 1) end
    end)
    close:SetScript("OnClick", function() f:Hide() end)
    if not ns.Blizzard() then HoverBorder(close) end
    if ns.Book() then
        ns.GameButton(close)
        x:SetVertexColor(1, 0.85, 0.29, 1)
        close:SetScript("OnEnter", nil)
        close:SetScript("OnLeave", nil)
    end
    if f.skin then  -- the game's window has its own red cross
        close.flat = true
        close:SetWidth(1)
        close:EnableMouse(false)
        close:SetAlpha(0)
    end

    local opt = Box(parent, "win", "Button")
    opt:SetSize(26, 26)
    opt:SetPoint("RIGHT", close, "LEFT", -4, 0)
    local gear = Icon(opt, "Gear", 14)
    gear:SetPoint("CENTER")
    opt:HookScript("OnEnter", function() gear:SetVertexColor(A[1], A[2], A[3], 1) end)
    opt:HookScript("OnLeave", function() gear:SetVertexColor(MUTED[1], MUTED[2], MUTED[3], 1) end)
    opt:SetScript("OnClick", function() ns.Options:Open() end)
    Tip(opt, L["Options"])
    HoverBorder(opt)

    -- Look of the window: small menu under the button
    local look = Box(parent, "win", "Button")
    look:SetSize(26, 26)
    look:SetPoint("RIGHT", opt, "LEFT", -4, 0)
    local disc = Icon(look, "Theme", 14)
    disc:SetPoint("CENTER")
    look:HookScript("OnEnter", function() disc:SetVertexColor(A[1], A[2], A[3], 1) end)
    look:HookScript("OnLeave", function() disc:SetVertexColor(MUTED[1], MUTED[2], MUTED[3], 1) end)
    Tip(look, L["Window theme"])
    HoverBorder(look)
    local menu
    look:SetScript("OnClick", function()
        if menu then menu:SetShown(not menu:IsShown()) return end
        menu = Box(f, "win")
        menu:SetFrameStrata("DIALOG")
        menu:SetPoint("TOPRIGHT", look, "BOTTOMRIGHT", 0, -4)
        menu:EnableMouse(true)
        local w = 0
        local rows = {}
        for i, key in ipairs(ns.LAYOUTS) do
            local r = CreateFrame("Button", nil, menu)
            rows[i] = r
            r:SetHeight(26)
            r:SetPoint("TOPLEFT", 4, -4 - (i - 1) * 26)
            local hover = r:CreateTexture(nil, "BACKGROUND")
            hover:SetAllPoints()
            hover:SetColorTexture(P.hover[1], P.hover[2], P.hover[3], 1)
            hover:Hide()
            r:SetScript("OnEnter", function() hover:Show() end)
            r:SetScript("OnLeave", function() hover:Hide() end)
            local on = key == ns.Layout()
            if on then
                local check = Icon(r, "Check", 12)
                check:SetPoint("LEFT", 6, 0)
                check:SetVertexColor(A[1], A[2], A[3], 1)
            end
            local text = Text(r, 13, on and P.text or MUTED)
            text:SetPoint("LEFT", 26, 0)
            text:SetText(ns.LayoutName(key))
            w = math.max(w, text:GetStringWidth())
            r:SetScript("OnClick", function() menu:Hide() ns.SetLayout(key) end)
        end
        -- Styles, for the modern layouts
        local y = -4 - #rows * 26 - 6
        local styled = ns.Layout() ~= "blizzard" and ns.Layout() ~= "book"
        if styled then
            local sep = menu:CreateTexture(nil, "ARTWORK")
            sep:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
            sep:SetHeight(1)
            sep:SetPoint("TOPLEFT", 8, y)
            sep:SetPoint("TOPRIGHT", -8, y)
            local head = Text(menu, 11, P.dim)
            head:SetPoint("TOPLEFT", 10, y - 8)
            head:SetText(L["Style"])
            y = y - 24
            local cur = ns.db.profile.window.style or "auto"
            for _, key in ipairs(ns.STYLES) do
                local r = CreateFrame("Button", nil, menu)
                rows[#rows + 1] = r
                r:SetHeight(26)
                r:SetPoint("TOPLEFT", 4, y)
                y = y - 26
                local hover = r:CreateTexture(nil, "BACKGROUND")
                hover:SetAllPoints()
                hover:SetColorTexture(P.hover[1], P.hover[2], P.hover[3], 1)
                hover:Hide()
                r:SetScript("OnEnter", function() hover:Show() end)
                r:SetScript("OnLeave", function() hover:Hide() end)
                local on = key == cur
                if on then
                    local check = Icon(r, "Check", 12)
                    check:SetPoint("LEFT", 6, 0)
                    check:SetVertexColor(A[1], A[2], A[3], 1)
                end
                local text = Text(r, 13, on and P.text or MUTED)
                text:SetPoint("LEFT", 26, 0)
                text:SetText(ns.StyleName(key))
                w = math.max(w, text:GetStringWidth())
                r:SetScript("OnClick", function() menu:Hide() ns.SetStyle(key) end)
            end
        end
        for _, r in ipairs(rows) do r:SetWidth(math.ceil(w) + 38) end
        menu:SetSize(math.ceil(w) + 46, -y + 4)
    end)
    return close, look
end

-- Search box with placeholder and clear button
local function SearchBox(parent, width, height)
    local search = Box(parent, "input", "EditBox")
    search:SetSize(width, height)
    search:SetFont(FONT, 14, "")
    search:SetTextColor(P.text[1], P.text[2], P.text[3])
    search:SetAutoFocus(false)
    local mag = Icon(search, "Search", 13)
    mag:SetPoint("LEFT", 9, 0)
    local ph = Text(search, 14, MUTED)
    ph:SetPoint("LEFT", 26, 0)
    ph:SetText(L["Search..."])
    search:SetTextInsets(26, 26, 0, 0)
    -- Clear button, shown only when there is text
    local clear = CreateFrame("Button", nil, search)
    clear:SetSize(18, 18)
    clear:SetPoint("RIGHT", -6, 0)
    clear.icon = Icon(clear, "Close", 10)
    clear.icon:SetPoint("CENTER")
    clear:Hide()
    clear:SetScript("OnEnter", function(self) self.icon:SetVertexColor(A[1], A[2], A[3], 1) end)
    clear:SetScript("OnLeave", function(self) self.icon:SetVertexColor(MUTED[1], MUTED[2], MUTED[3], 1) end)
    clear:SetScript("OnClick", function()
        search:SetText("")
        search:ClearFocus()
    end)
    search:SetScript("OnEscapePressed", search.ClearFocus)
    search:SetScript("OnEnterPressed", search.ClearFocus)
    search:SetScript("OnTextChanged", function(self)
        local t = self:GetText() or ""
        ph:SetShown(t == "")
        clear:SetShown(t ~= "")
        state.q = t
        if t ~= "" and Window.pageShown then Window:ShowPage(nil) end
        Window:Refresh()
    end)
    HoverBorder(search)
    return search
end

-- Vertical list of choices (right column of the "two sidebars" theme), same Update() as SegGroup
local function VList(parent, title, items, onClick)
    local g = CreateFrame("Frame", nil, parent)
    g.buttons = {}
    local head = Text(g, 11, MUTED)
    head:SetPoint("TOPLEFT", 4, 0)
    head:SetText(title:upper())
    local y = 18
    for _, it in ipairs(items) do
        local b = CreateFrame("Button", nil, g, TEMPLATE)
        b:SetBackdrop({ bgFile = WHITE })
        b:SetBackdropColor(0, 0, 0, 0)
        b:SetHeight(22)
        b:SetPoint("TOPLEFT", 0, -y)
        b:SetPoint("RIGHT")
        b.box = Box(b, "input")
        b.box:SetSize(10, 10)
        b.box:SetPoint("LEFT", 6, 0)
        b.fill = b.box:CreateTexture(nil, "ARTWORK")
        b.fill:SetPoint("TOPLEFT", 2, -2)
        b.fill:SetPoint("BOTTOMRIGHT", -2, 2)
        b.fill:SetColorTexture(A[1], A[2], A[3], 1)
        b.text = Text(b, 13, MUTED)
        b.text:SetPoint("LEFT", 24, 0)
        b.text:SetPoint("RIGHT", -4, 0)
        b.text:SetText(it.label)
        b.key = it.key
        b:SetScript("OnClick", function() onClick(it.key) end)
        b:HookScript("OnEnter", function(self) self:SetBackdropColor(P.hover[1], P.hover[2], P.hover[3], 1) end)
        b:HookScript("OnLeave", function(self) self:SetBackdropColor(0, 0, 0, 0) end)
        if it.tip then
            b:HookScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_LEFT")
                GameTooltip:SetText(type(it.tip) == "function" and it.tip() or it.tip, 1, 1, 1, 1, true)
                GameTooltip:Show()
            end)
            b:HookScript("OnLeave", GameTooltip_Hide)
        end
        g.buttons[#g.buttons + 1] = b
        y = y + 24
    end
    g:SetHeight(y)
    function g:Update(isOn)
        for _, b in ipairs(self.buttons) do
            local on = isOn(b.key)
            b.fill:SetShown(on and true or false)
            if on then b.text:SetTextColor(P.text[1], P.text[2], P.text[3]) else b.text:SetTextColor(MUTED[1], MUTED[2], MUTED[3]) end
        end
    end
    return g
end

local DOT = {
    herb = { 0.25, 0.75, 0.25 }, ore = { 0.79, 0.64, 0.29 }, skin = { 0.75, 0.48, 0.29 }, fish = { 0.23, 0.63, 0.91 },
    cook = { 0.95, 0.60, 0.30 }, alch = { 0.55, 0.85, 0.35 }, bs = { 0.70, 0.72, 0.78 }, tail = { 0.85, 0.50, 0.85 },
    ench = { 0.60, 0.50, 1.00 }, eng = { 0.95, 0.80, 0.30 }, lw = { 0.70, 0.50, 0.30 }, fa = { 0.95, 0.35, 0.35 },
}

-- One colour for each category of tabs
local CATEGORY = { character = { 0.36, 0.70, 1.00 }, gathering = { 0.45, 0.82, 0.40 }, crafting = { 0.96, 0.66, 0.32 } }

-- Label of a tab (gathering tabs keep their short names, crafts use the profession name)
local GATHER_TABS = { { "all", "All" }, { "herb", "Herbs" }, { "ore", "Ores" }, { "skin", "Skinning" }, { "fish", "Fishing" },
    { "lock", "PROF_lock" } }
local function TabLabel(key)
    if key == "leveling" then return L["Levelling 1-60"] end
    if key == "home" then return L["Home"] end
    for _, t in ipairs(GATHER_TABS) do if t[1] == key then return L[t[2]] end end
    return L["PROF_" .. key]
end

-- Left column of the sidebar themes: logo, title, search, profession tabs, session
-- Book theme: the left page. "nav" is its first column (contents), "leaf" the second one (filters and list)
local NAV_W, SIDE_W, NAV_ROW = 200, 180, 22
local BOOK_NAV, BOOK_PAD, BOOK_FOLD, BOOK_TOP = 200, 16, 20, 16
function Window:CreateNav(f)
    local nav = Box(f, "header")
    local book = ns.Book()
    local fiche = ns.Layout() == "fiche"
    nav:SetPoint("TOPLEFT")
    nav:SetPoint("BOTTOMLEFT")
    nav:SetWidth(NAV_W)
    local icon = nav:CreateTexture(nil, "ARTWORK")
    icon:SetSize(24, 24)
    icon:SetPoint("TOPLEFT", 12, -12)
    icon:SetTexture(MEDIA .. "Logo")
    local title = Text(nav, 17)
    title:SetPoint("TOPLEFT", icon, "TOPRIGHT", 8, 1)
    title:SetText("Field" .. HEX.accent .. "Guide|r")
    local version = Text(nav, 11, P.dim)
    version:SetPoint("BOTTOMLEFT", title, "BOTTOMRIGHT", 5, 1)
    version:SetText("v" .. ns.VERSION)
    local sub = Text(nav, 11, MUTED)
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
    sub:SetText(L["Field guide"])
    if book then    -- the medallion is on the cover, the page has its title
        nav:ClearAllPoints()
        nav:SetPoint("TOPLEFT", BOOK_PAD - 6, 0)
        nav:SetPoint("BOTTOMLEFT", BOOK_PAD - 6, 0)
        nav:SetWidth(BOOK_NAV + 12)
        icon:Hide()
        sub:Hide()
        title:ClearAllPoints()
        title:SetPoint("TOPLEFT", 10, -BOOK_TOP)
        title:SetText(HEX.accent .. L["Contents"] .. "|r")
    end
    if f.skin then  -- the round portrait takes the corner of the logo
        icon:Hide()
        title:ClearAllPoints()
        title:SetPoint("TOPLEFT", 60, -9)
        ns.GamePanel(nav)
    end

    local search = SearchBox(nav, NAV_W - 20, 28)
    search:SetPoint("TOPLEFT", 10, -50)
    if book then
        search:ClearAllPoints()
        search:SetPoint("TOPLEFT", 6, -42)
        search:SetPoint("RIGHT", -6, 0)
    end
    self.searchBox = search

    -- Profession tabs: one button per profession, grouped "Gathering" / "Crafting"
    local tabs = { buttons = {} }
    local y = book and 78 or 92
    -- Heading of a category: tinted band with a bar and a title in its colour
    local function Section(text, category)
        local c = CATEGORY[category]
        if book then    -- dark red title underlined in gold
            local fs = Text(nav, 14, A)
            fs:SetPoint("TOPLEFT", 6, -y)
            fs:SetText(text)
            local rule = nav:CreateTexture(nil, "ARTWORK")
            rule:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
            rule:SetPoint("TOPLEFT", 6, -y - 18)
            rule:SetPoint("RIGHT", -6, 0)
            rule:SetHeight(2)
            y = y + 23
            return
        end
        -- Blizzard theme: the engraved plate of the character window
        local plate = ns.Atlas(nav, "UI-Character-Info-Title", "BACKGROUND", 2)
        if plate then
            plate:SetPoint("TOPLEFT", 6, -y + 5)
            plate:SetPoint("TOPRIGHT", -6, -y + 5)
            plate:SetHeight(26)
            local fs = Text(nav, 13, c, "CENTER")
            fs:SetPoint("CENTER", plate, "CENTER", 0, 1)
            fs:SetText(text)
            y = y + 22
            return
        end
        local band = nav:CreateTexture(nil, "BACKGROUND", nil, 2)
        band:SetColorTexture(c[1], c[2], c[3], 0.14)
        band:SetPoint("TOPLEFT", 6, -y + 3)
        band:SetPoint("RIGHT", -6, 0)
        band:SetHeight(18)
        local bar = nav:CreateTexture(nil, "ARTWORK")
        bar:SetColorTexture(c[1], c[2], c[3], 1)
        bar:SetPoint("TOPLEFT", band)
        bar:SetPoint("BOTTOMLEFT", band)
        bar:SetWidth(3)
        local fs = Text(nav, 11, c)
        fs:SetPoint("LEFT", band, "LEFT", 10, 0)
        fs:SetText(text:upper())
        y = y + 18
    end
    local function NavButton(key)
        local b = CreateFrame("Button", nil, nav, TEMPLATE)
        b:SetBackdrop({ bgFile = WHITE })
        b:SetBackdropColor(0, 0, 0, 0)
        -- "Sidebar and sheet": a skill bar under each profession, the current step under the levelling guide
        local rowH = fiche and (key == "leveling" and 40 or (key ~= "all" and NAV_ROW + 6) or NAV_ROW) or NAV_ROW
        b:SetHeight(rowH)
        b:SetPoint("TOPLEFT", 6, -y)
        b:SetPoint("RIGHT", -6, 0)
        if #tabs.buttons % 2 == 0 then
            local line = ns.Atlas(b, "UI-Character-Info-Line-Bounce", "BACKGROUND", -1)
            if line then line:SetAllPoints() line:SetAlpha(0.6) end
        end
        b.mark = b:CreateTexture(nil, "OVERLAY")
        b.mark:SetColorTexture(A[1], A[2], A[3], 1)
        b.mark:SetPoint("TOPLEFT")
        b.mark:SetPoint("BOTTOMLEFT")
        b.mark:SetWidth(2)
        b.dot = b:CreateTexture(nil, "ARTWORK")
        b.dot:SetSize(7, 7)
        b.dot:SetPoint("LEFT", 12, 0)
        b.dot:SetTexture(MEDIA .. "Dot")
        local d = DOT[key] or MUTED
        b.dot:SetVertexColor(d[1], d[2], d[3], 1)
        b.dot:SetShown(key ~= "all" and not book)
        b.text = Text(b, 13, book and P.text or MUTED)
        b.text:SetPoint("LEFT", key == "all" and not book and 12 or 26, 0)
        if book then
            ns.ProfIcon(b, key, 16):SetPoint("LEFT", 3, 0)
            b.mark:SetAlpha(0)
        end
        b.text:SetPoint("RIGHT", -40, 0)
        b.text:SetText(TabLabel(key))
        b.rank = Text(b, book and 13 or 11, book and P.text or P.dim, "RIGHT")
        b.rank:SetPoint("RIGHT", -8, 0)
        if fiche and key ~= "all" then
            b.dot:ClearAllPoints()
            b.dot:SetPoint("TOPLEFT", 12, key == "leveling" and -8 or -6)
            b.text:ClearAllPoints()
            b.text:SetPoint("TOPLEFT", 26, key == "leveling" and -5 or -3)
            b.text:SetPoint("RIGHT", -40, 0)
            b.rank:ClearAllPoints()
            b.rank:SetPoint("TOPRIGHT", -8, key == "leveling" and -6 or -4)
            if key == "leveling" then
                b.sub = Text(b, 11, MUTED)
                b.sub:SetPoint("TOPLEFT", 26, -22)
                b.sub:SetPoint("RIGHT", -8, 0)
            else
                b.barBg = b:CreateTexture(nil, "ARTWORK")
                b.barBg:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
                b.barBg:SetPoint("BOTTOMLEFT", 26, 5)
                b.barBg:SetPoint("BOTTOMRIGHT", -8, 5)
                b.barBg:SetHeight(2)
                b.bar = b:CreateTexture(nil, "OVERLAY")
                b.bar:SetPoint("BOTTOMLEFT", b.barBg)
                b.bar:SetHeight(2)
                local d = DOT[key] or A
                b.bar:SetColorTexture(d[1], d[2], d[3], 1)
            end
        end
        b.key = key
        b:SetScript("OnClick", function() Window:OpenTab(key) end)
        b:SetScript("OnEnter", function(self) if not self.on then self:SetBackdropColor(P.hover[1], P.hover[2], P.hover[3], 1) end end)
        b:SetScript("OnLeave", function(self) if not self.on then self:SetBackdropColor(0, 0, 0, 0) end end)
        tabs.buttons[#tabs.buttons + 1] = b
        y = y + rowH + 1
    end
    -- Levelling guide of the character: its own page
    Section(L["Character"], "character")
    NavButton("leveling")
    y = y + 8
    Section(L["Gathering"], "gathering")
    for _, t in ipairs(GATHER_TABS) do if ns.ShownProf(t[1]) then NavButton(t[1]) end end
    y = y + 8
    Section(L["Crafting"], "crafting")
    for _, p in ipairs(ns.CRAFTS) do if ns.ShownProf(p) then NavButton(p) end end
    function tabs:Update(isOn)
        for _, b in ipairs(self.buttons) do
            local on = isOn(b.key)
            if Window.pageShown or b.key == "leveling" then on = Window.pageShown == b.key end
            b.on = on
            b.mark:SetShown(on)
            if on then
                b:SetBackdropColor(P.sel[1], P.sel[2], P.sel[3], 1)
                ns.LitText(b.text, P.text[1], P.text[2], P.text[3])
            else
                b:SetBackdropColor(0, 0, 0, 0)
                ns.PlainText(b.text, book and P.text or MUTED)
            end
            if book then if on then ns.LitText(b.rank) else ns.PlainText(b.rank, P.text) end
            elseif ns.LightStyle() then if on then ns.LitText(b.rank, 1, 1, 1) else ns.PlainText(b.rank, P.dim) end end
            local rank = b.key == "leveling" and UnitLevel("player") or b.key ~= "all" and FG:Skill(b.key)
            b.rank:SetText(rank and not ns.IsSecret(rank) and tostring(rank) or book and b.key ~= "all" and "-" or "")
            if b.bar then
                local r, max = FG:Skill(b.key)
                local w = b.barBg:GetWidth() or 0
                b.bar:SetShown(r ~= nil and w > 0)
                if r and w > 0 then b.bar:SetWidth(math.max(1, w * math.min(1, r / math.max(1, max or 300)))) end
            end
            if b.sub then b.sub:SetText(Window:StepLine() or L["Start the guide"]) end
        end
    end
    self.tabGroups = { tabs }
    self.navBottom = y
    if fiche then return nav end    -- the session goes to the footer

    -- Session statistics at the bottom of the column
    local session = Box(nav, "input")
    session:SetPoint("BOTTOMLEFT", 10, 10)
    session:SetPoint("BOTTOMRIGHT", -10, 10)
    session:SetHeight(64)
    session.title = Text(session, 11, MUTED)
    session.title:SetPoint("TOPLEFT", 10, -8)
    session.title:SetText(L["Session"]:upper())
    session.text = Text(session, 13)
    session.text:SetPoint("TOPLEFT", 10, -24)
    session.text:SetPoint("RIGHT", -8, 0)
    session.money = Text(session, 13)
    session.money:SetPoint("TOPLEFT", 10, -42)
    session.money:SetPoint("RIGHT", -8, 0)
    session.multi = true
    self.session = session
    if book then
        session:ClearAllPoints()
        session:SetPoint("BOTTOMLEFT", 6, 18)
        session:SetPoint("BOTTOMRIGHT", -6, 18)
        session:SetHeight(56)
        session.title:SetPoint("TOPLEFT", 10, -5)
        session.text:SetPoint("TOPLEFT", 10, -20)
        session.money:SetPoint("TOPLEFT", 10, -37)
        -- Second column: the filters, then the list
        local leaf = CreateFrame("Frame", nil, f)
        leaf:SetPoint("TOPLEFT", f, "TOPLEFT", BOOK_PAD + BOOK_NAV + 14, -BOOK_TOP)
        leaf:SetPoint("BOTTOMRIGHT", f, "BOTTOM", -BOOK_FOLD, 18)
        self.leaf = leaf
        self.nav = nav
    end
    return nav
end

-- Book theme: with a page open (levelling, options), the contents take the whole left page
function Window:LayoutLeaf()
    local leaf = self.leaf
    if not leaf then return end
    local whole = (self.pageShown or self.optionsShown) and true or false
    leaf:SetShown(not whole)
    self.nav:SetWidth(whole and self.frame:GetWidth() / 2 - BOOK_PAD - BOOK_FOLD + 6 or BOOK_NAV + 12)
    if whole then return end
    local x, y, max = 0, 0, leaf:GetWidth()
    for _, g in ipairs({ self.conts, self.facs, self.chips }) do
        local w = g:GetWidth()
        if x > 0 and x + w > max then x, y = 0, y + 38 end
        g:ClearAllPoints()
        g:SetPoint("TOPLEFT", x, -y)
        x = x + w + 8
    end
    self.listBg:ClearAllPoints()
    self.listBg:SetPoint("TOPLEFT", 0, -(y + 40))
    self.listBg:SetPoint("BOTTOMRIGHT")
end

-- Right column of the "two sidebars" theme: continent, display and vendor faction filters
function Window:CreateSide(f)
    local side = Box(f, "header")
    side:SetPoint("TOPRIGHT")
    side:SetPoint("BOTTOMRIGHT")
    side:SetWidth(SIDE_W)
    local y = 16
    for _, g in ipairs({ self.conts, self.chips, self.facs }) do
        g:SetParent(side)
        g:ClearAllPoints()
        g:SetPoint("TOPLEFT", 10, -y)
        g:SetPoint("RIGHT", side, "RIGHT", -10, 0)
        y = y + g:GetHeight() + 14
    end
    return side
end

---------------------------------------------------------------------------
-- "Home page" layout: a home page that leads to one page per subject
---------------------------------------------------------------------------
-- Current step of the levelling guide, in a few words (nil when the guide is not running)
function Window:StepLine()
    local lv = ns.Leveling and ns.Leveling.module
    local G = lv and lv.Guide
    if not (G and G.plan and G.Step and G.Title) then return nil end
    local ok, st = pcall(G.Step)
    if not ok or not st then return nil end
    local ok2, t = pcall(G.Title, st)
    return ok2 and t or nil
end

-- Toolbar of the pages: back to the home page, title, search, and the filters in a panel of their own
function Window:CreateHomeBar(f, bar, head)
    local back = Box(bar, "input", "Button")
    back:SetHeight(28)
    back.text = Text(back, 13)
    back.text:SetPoint("CENTER")
    back.text:SetText("‹  " .. L["Home"])
    back:SetWidth(math.ceil(back.text:GetStringWidth()) + 24)
    back:SetScript("OnClick", function() Window:ShowPage("home") end)
    HoverBorder(back)
    local search = SearchBox(bar, 220, 28)
    self.searchBox = search
    local fb = Box(bar, "input", "Button")
    fb:SetHeight(28)
    fb.text = Text(fb, 13)
    fb.text:SetPoint("CENTER")
    fb.text:SetText(L["Filters"])
    fb:SetWidth(math.ceil(fb.text:GetStringWidth()) + 28)
    HoverBorder(fb)
    local panel = Box(f, "win")
    panel:SetFrameStrata("DIALOG")
    panel:EnableMouse(true)
    panel:SetPoint("TOPLEFT", fb, "BOTTOMLEFT", 0, -4)
    panel:Hide()
    local y, w = 10, 0
    for _, it in ipairs({ { L["Continent"], self.conts }, { L["Show"], self.chips }, { L["Vendor faction"], self.facs } }) do
        local label = Text(panel, 11, P.dim)
        label:SetPoint("TOPLEFT", 12, -y)
        label:SetText(it[1]:upper())
        it[2]:SetParent(panel)
        it[2]:ClearAllPoints()
        it[2]:SetPoint("TOPLEFT", 10, -(y + 16))
        w = math.max(w, it[2]:GetWidth())
        y = y + 16 + it[2]:GetHeight() + 12
    end
    panel:SetSize(math.ceil(w) + 20, y)
    fb:SetScript("OnClick", function() panel:SetShown(not panel:IsShown()) end)
    self.homeBack, self.filterBtn, self.filterPanel = back, fb, panel
    self.barItems = { back, head, search, fb }
end

-- The cards: on the home page, below the levelling card, all of them; on a page, the one of the open profession
function Window:PlaceProg()
    local prog = self.prog
    prog:ClearAllPoints()
    if self.layout == "home" and self.pageShown == "home" and self.homeView then
        prog:SetParent(self.homeView)
        prog:SetPoint("TOPLEFT", self.homeLevel, "BOTTOMLEFT", -GAP, -6)
        prog:SetPoint("TOPRIGHT", self.homeLevel, "BOTTOMRIGHT", GAP, -6)
    else
        prog:SetParent(self.main)
        prog:SetPoint("TOPLEFT", self.bar, "BOTTOMLEFT", 0, 0)
        prog:SetPoint("TOPRIGHT", self.bar, "BOTTOMRIGHT", 0, 0)
    end
    self:LayoutCards()
end

function Window:ShowHome()
    local view = self.homeView
    if not view then
        view = CreateFrame("Frame", nil, self.main)
        view:SetPoint("TOPLEFT", self.bar, "BOTTOMLEFT", 0, 0)
        view:SetPoint("BOTTOMRIGHT", self.footer, "TOPRIGHT", 0, 0)
        self.homeView = view
        -- Levelling: level, progress, current step, a button to its page
        local card = Box(view, "card")
        card:SetPoint("TOPLEFT", GAP, -GAP)
        card:SetPoint("TOPRIGHT", -GAP, -GAP)
        card:SetHeight(96)
        self.homeLevel = card
        card.head = Text(card, 11, A)
        card.head:SetPoint("TOPLEFT", 16, -12)
        card.head:SetText(L["Levelling 1-60"]:upper())
        card.level = Text(card, 30)
        card.level:SetPoint("TOPLEFT", 16, -28)
        card.barBg = Box(card, "input")
        card.barBg:SetPoint("BOTTOMLEFT", 16, 16)
        card.barBg:SetSize(200, 6)
        card.bar = card.barBg:CreateTexture(nil, "ARTWORK")
        card.bar:SetPoint("TOPLEFT", 1, -1)
        card.bar:SetHeight(4)
        card.bar:SetColorTexture(A[1], A[2], A[3], 1)
        card.stepHead = Text(card, 11, P.light)
        card.stepHead:SetPoint("TOPLEFT", 250, -14)
        card.stepHead:SetText(L["Current step"]:upper())
        card.step = Text(card, 17)
        card.step:SetPoint("TOPLEFT", 250, -32)
        card.step:SetPoint("RIGHT", -200, 0)
        card.sub = Text(card, 12, MUTED)
        card.sub:SetPoint("TOPLEFT", 250, -56)
        card.sub:SetPoint("RIGHT", -200, 0)
        local open = CreateFrame("Button", nil, card, TEMPLATE)
        open:SetBackdrop(BD)
        open:SetBackdropColor(AD[1], AD[2], AD[3], 1)
        open:SetBackdropBorderColor(AD[1], AD[2], AD[3], 1)
        open:SetSize(170, 34)
        open:SetPoint("RIGHT", -16, 0)
        open.text = Text(open, 13, P.text, "CENTER")
        open.text:SetPoint("CENTER")
        ns.LitText(open.text, P.text[1], P.text[2], P.text[3])
        open.text:SetText(L["Open the route"])
        open:SetScript("OnClick", function() Window:ShowPage("leveling") end)
        card:EnableMouse(true)
        card:SetScript("OnMouseUp", function(_, b) if b == "LeftButton" then Window:ShowPage("leveling") end end)
        -- Professions the character does not know, apart from the known ones: a heading and a card each
        self.homeLearn = CreateFrame("Frame", nil, view)
        self.homeLearn:SetHeight(1)
        self.homeLearn.head = Text(self.homeLearn, 11, A)
        self.homeLearn.head:SetPoint("TOPLEFT", 2, -4)
        self.homeLearn.head:SetText(L["Other professions"]:upper())
        self.homeLearn.cards = {}
        -- The next steps of the route, when the guide runs
        local nxt = Box(view, "card")
        nxt.head = Text(nxt, 11, A)
        nxt.head:SetPoint("TOPLEFT", 14, -10)
        nxt.head:SetText(L["Route ahead"]:upper())
        nxt.lines = Text(nxt, 13)
        nxt.lines:SetPoint("TOPLEFT", 14, -28)
        nxt.lines:SetPoint("RIGHT", -14, 0)
        nxt.lines:SetWordWrap(true)
        nxt.lines:SetSpacing(4)
        nxt:Hide()
        self.homeNext = nxt
    end
    view:Show()
    self:PlaceProg()
    self.prog:Show()
    self.homeLearn:ClearAllPoints()
    self.homeLearn:SetPoint("TOPLEFT", self.prog, "BOTTOMLEFT", GAP, -8)
    self.homeLearn:SetPoint("RIGHT", view, "RIGHT", -GAP, 0)
    self:UpdateHome()
end

-- Nearest trainer who teaches a profession from the start, for the character's faction: { name, mapID, x, y }
local function FirstTrainer(prof)
    local _, loc = ns.Tracker:RankStep(prof, 0)
    if loc and loc[2] then return loc end
    local mine = UnitFactionGroup("player") == "Horde" and "H" or "A"
    local ok, list = pcall(ns.Crafts.Trainers, ns.Crafts, { type = prof, req = 1 })
    for _, t in ipairs(ok and list or {}) do
        if t.map and (t.faction == "" or t.faction == mine) then return { t.name, t.map, t.x, t.y } end
    end
    return nil
end

local OTHER_W, OTHER_H = 300, 54
function Window:UpdateOtherProfs()
    local box = self.homeLearn
    local missing = {}
    for _, p in ipairs(ns.ALLPROFS) do
        if ns.ShownProf(p) and not FG:Skill(p) then missing[#missing + 1] = p end
    end
    for _, c in pairs(box.cards) do c:Hide() end
    box.head:SetShown(#missing > 0)
    if #missing == 0 then box:SetHeight(1) return end
    local width = math.max(OTHER_W, self:MainWidth() - 2 * GAP)
    local cols = math.max(1, math.floor((width + GAP) / (OTHER_W + GAP)))
    local cw = math.floor((width - (cols - 1) * GAP) / cols)
    for i, p in ipairs(missing) do
        local c = box.cards[p]
        if not c then
            c = Box(box, "card", "Button")
            c.name = Text(c, 14)
            c.name:SetPoint("TOPLEFT", 12, -10)
            c.state = Text(c, 12, MUTED)
            c.state:SetPoint("TOPRIGHT", -12, -12)
            c.state:SetText(L["Not learned"])
            c.where = CreateFrame("Button", nil, c)
            c.where:SetPoint("TOPLEFT", 12, -30)
            c.where:SetPoint("RIGHT", -12, 0)
            c.where:SetHeight(18)
            c.where.text = Text(c.where, 12, MUTED)
            c.where.text:SetPoint("LEFT")
            c.where.text:SetPoint("RIGHT")
            c.where:SetScript("OnClick", function(w)
                local pin = w.pin
                if pin then Window:PinStatus(pin[2], pin[3], pin[4], ns.PlacePin(pin[2], pin[3], pin[4], pin[1], w.purpose)) end
            end)
            c:SetScript("OnClick", function() Window:OpenTab(p) end)
            HoverBorder(c)
            box.cards[p] = c
        end
        c.name:SetText(L["PROF_" .. p])
        c.name:SetTextColor(MUTED[1], MUTED[2], MUTED[3])
        local loc = FirstTrainer(p)
        c.where.pin, c.where.purpose = loc, L["PROF_" .. p]
        c.where.text:SetText(loc and (L["Trainer"] .. ns.COLON .. loc[1] .. " · " .. ns.ZoneName(loc[2])) or "")
        c.where:SetShown(loc ~= nil)
        c:ClearAllPoints()
        local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
        c:SetPoint("TOPLEFT", box, "TOPLEFT", col * (cw + GAP), -(20 + row * (OTHER_H + GAP)))
        c:SetSize(cw, OTHER_H)
        c:Show()
    end
    box:SetHeight(20 + math.ceil(#missing / cols) * (OTHER_H + GAP))
end

function Window:UpdateHome()
    local card = self.homeLevel
    if not card then return end
    local level = UnitLevel("player") or 1
    local okX, xp = pcall(UnitXP, "player")
    local okM, max = pcall(UnitXPMax, "player")
    xp, max = okX and tonumber(xp) or 0, okM and tonumber(max) or 1
    card.level:SetText(L["Level %d"]:format(level))
    local frac = level >= 60 and 1 or (max > 0 and xp / max or 0)
    card.bar:SetWidth(math.max(1, 198 * frac))
    local step = self:StepLine()
    card.step:SetText(step or L["The guide is not running"])
    card.sub:SetText(step and L["Click to open the route and its next steps"] or L["Open the route to start it"])
    self:UpdateOtherProfs()
    -- Next steps of the route
    local lv = ns.Leveling and ns.Leveling.module
    local G, Pn = lv and lv.Guide, lv and lv.Panel
    local t = {}
    if G and G.plan and G.plan.steps and Pn and Pn.KindLabel then
        for i = (G.plan.at or 1) + 1, math.min(#G.plan.steps, (G.plan.at or 1) + 6) do
            local st = G.plan.steps[i]
            local ok, title = pcall(G.Title, st)
            if ok and title then t[#t + 1] = HEX.muted .. Pn.KindLabel(st) .. ns.COLON .. "|r" .. title end
        end
    end
    local nxt = self.homeNext
    nxt:SetShown(#t > 0)
    if #t > 0 then
        nxt:ClearAllPoints()
        nxt:SetPoint("TOPLEFT", self.homeLearn, "BOTTOMLEFT", 0, -12)
        nxt:SetPoint("RIGHT", self.homeView, "RIGHT", -GAP, 0)
        nxt.lines:SetWidth(math.max(1, self:MainWidth() - 2 * GAP - 28))
        -- As many steps as the page has room for under the cards
        local top = self.homeLearn:GetBottom()
        local bottom = self.homeView:GetBottom()
        local room = top and bottom and (top - 12 - bottom - GAP) or 1e4
        while #t > 0 do
            nxt.lines:SetText(table.concat(t, "\n"))
            if 38 + (nxt.lines:GetStringHeight() or 0) <= room then break end
            t[#t] = nil
        end
        nxt:SetShown(#t > 0)
        nxt:SetHeight(38 + math.ceil(nxt.lines:GetStringHeight() or 0))
    end
end

---------------------------------------------------------------------------
-- Construction
---------------------------------------------------------------------------
function Window:Create()
    FONT = ns.Font()
    local layout = ns.Layout()
    self.layout = layout
    local f = Box(UIParent, "win", nil, ns.db.profile.window.alpha)
    _G.FieldGuideFrame = f
    self.frame = f
    f:SetSize(W, H)
    f:SetScale(Window:Scale())
    f:SetFrameStrata("MEDIUM")
    f:SetToplevel(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        Window:PinTopLeft()
    end)
    if not tContains(UISpecialFrames, "FieldGuideFrame") then tinsert(UISpecialFrames, "FieldGuideFrame") end
    f.bg = f:CreateTexture(nil, "BACKGROUND", nil, 1)
    f.bg:SetPoint("TOPLEFT", 1, -1)
    f.bg:SetPoint("BOTTOMRIGHT", -1, 1)
    ns.PaintBackground(f.bg)
    ns.BookFrame(f)
    ns.GameFrame(f, "FieldGuide", { portrait = ns.MEDIA .. "Logo", close = function() f:Hide() end })

    -- Filters saved per character (faction defaults to the player's own)
    local saved = ns.db.char.filters
    if type(saved) ~= "table" then saved = {} ns.db.char.filters = saved end
    state.faction = saved.faction or UnitFactionGroup("player") or "all"
    state.tab, state.cont = saved.tab or "all", saved.cont or "all"
    state.harv, state.grey, state.myZone = saved.harv or false, saved.grey or false, saved.myZone or false
    state.sel = saved.sel

    -- Filters: segmented buttons in the toolbar, or vertical lists in the right column
    local twoBars = layout == "sidebar2"
    local Group = twoBars and function(parent, title, items, onClick) return VList(parent, title, items, onClick) end
        or function(parent, _, items, onClick, isToggle) return SegGroup(parent, items, onClick, isToggle) end
    local filterParent = f
    self.conts = Group(filterParent, L["Continent"], {
        { key = "all", label = twoBars and L["All continents"] or L["All"], tip = not twoBars and L["All continents"] or nil },
        { key = "EK", label = twoBars and ns.ZoneName(ns.Data.EASTERN_ID) or L["East"], tip = not twoBars and ns.ZoneName(ns.Data.EASTERN_ID) or nil },
        { key = "KA", label = ns.ZoneName(ns.Data.KALIMDOR_ID) },
    }, function(k) state.cont = k Window:Refresh() end)
    self.chips = Group(filterParent, L["Show"], {
        { key = "harv", label = L["Harvestable"], tip = L["Harvestable_tip"] },
        { key = "grey", label = L["No grey"], tip = L["No grey_tip"] },
        { key = "myZone", label = L["My zone"], tip = function()
            local z = ns.CurrentZone()
            return L["My zone_tip"]:format(z and ns.ZoneName(z) or "?")
        end },
    }, function(k) state[k] = not state[k] Window:Refresh() end, true)
    self.facs = Group(filterParent, L["Vendor faction"], {
        { key = "all", label = twoBars and L["All factions"] or L["All"], tip = not twoBars and L["All factions"] or nil },
        { key = "Alliance", label = FACTION_ALLIANCE or "Alliance" },
        { key = "Horde", label = FACTION_HORDE or "Horde" },
    }, function(k) state.faction = k Window:Refresh(true) end)

    -- Columns: navigation on the left (sidebar themes), filters on the right (two sidebars)
    local home = layout == "home"
    local nav = layout ~= "classic" and not home and self:CreateNav(f) or nil
    local side = twoBars and self:CreateSide(f) or nil
    self.navW, self.sideW = nav and NAV_W or 0, side and SIDE_W or 0
    local main = CreateFrame("Frame", nil, f)
    self.main = main
    main:SetPoint("TOPLEFT", f, "TOPLEFT", self.navW, 0)
    main:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -self.sideW, 0)
    if self.leaf then       -- the right page
        main:ClearAllPoints()
        main:SetPoint("TOPLEFT", f, "TOP", BOOK_FOLD - 6, -8)
        main:SetPoint("BOTTOMRIGHT", -BOOK_PAD + 4, 16)
    end

    local top
    if layout == "classic" then
        -- Header: logo, title, version, session, options, close
        local header = Box(main, "header")
        header:SetPoint("TOPLEFT")
        header:SetPoint("TOPRIGHT")
        header:SetHeight(36)
        local icon = header:CreateTexture(nil, "ARTWORK")
        icon:SetSize(22, 22)
        icon:SetPoint("LEFT", 8, 0)
        icon:SetTexture(MEDIA .. "Logo")
        local title = Text(header, 18)
        self.title = title
        title:SetPoint("LEFT", icon, "RIGHT", 8, 0)
        title:SetText("Field" .. HEX.accent .. "Guide|r " .. HEX.muted .. "- " .. L["Field guide"] .. "|r")
        -- Version in a smaller font, on the title baseline
        local version = Text(header, 11, P.dim)
        self.version = version
        version:SetPoint("BOTTOMLEFT", title, "BOTTOMRIGHT", 6, 1)
        version:SetText("v" .. ns.VERSION)
        local close, opt = HeaderButtons(header, f)
        close:SetPoint("RIGHT", -6, 0)
        local session = Box(header, "input")
        session:SetHeight(26)
        session:SetPoint("RIGHT", opt, "LEFT", -8, 0)
        session.text = Text(session, 13, MUTED)
        session.text:SetPoint("LEFT", 10, 0)
        self.session = session
        top = header
    end

    -- Toolbar
    local bar = CreateFrame("Frame", nil, main)
    if top then
        bar:SetPoint("TOPLEFT", top, "BOTTOMLEFT", 0, 0)
        bar:SetPoint("TOPRIGHT", top, "BOTTOMRIGHT", 0, 0)
    else
        bar:SetPoint("TOPLEFT")
        bar:SetPoint("TOPRIGHT")
    end
    bar:SetHeight(48)
    self.bar = bar
    local line = bar:CreateTexture(nil, "ARTWORK")
    line:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
    line:SetPoint("BOTTOMLEFT")
    line:SetPoint("BOTTOMRIGHT")
    line:SetHeight(1)

    if layout == "classic" then
        self.searchBox = SearchBox(bar, 200, 32)
        local gatherItems, craftItems = {}, {}
        for _, t in ipairs(GATHER_TABS) do
            if ns.ShownProf(t[1]) then gatherItems[#gatherItems + 1] = { key = t[1], label = L[t[2]] } end
        end
        for _, p in ipairs(ns.CRAFTS) do
            if ns.ShownProf(p) then craftItems[#craftItems + 1] = { key = p, label = L["PROF_" .. p] } end
        end
        -- One group per category, with a line in its colour
        local function Group(items, category)
            local g, c = SegGroup(bar, items, function(k) Window:OpenTab(k) end), CATEGORY[category]
            local line = g:CreateTexture(nil, "OVERLAY")
            line:SetColorTexture(c[1], c[2], c[3], 1)
            line:SetPoint("TOPLEFT")
            line:SetPoint("TOPRIGHT")
            line:SetHeight(2)
            return g
        end
        local character = Group({ { key = "leveling", label = TabLabel("leveling") } }, "character")
        local tabs = Group(gatherItems, "gathering")
        local craftTabs = Group(craftItems, "crafting")
        self.tabGroups = { tabs, craftTabs, character }
        for _, g in ipairs({ self.conts, self.chips, self.facs }) do g:SetParent(bar) end
        self.barItems = { self.searchBox, character, tabs, craftTabs, self.conts, self.chips, self.facs }
        self.barReserve = 0
    else
        -- Title of the open tab, then the filters (sidebar) and the header buttons on the right
        local head = CreateFrame("Frame", nil, bar)
        head:SetHeight(32)
        head.text = Text(head, 17, ns.Book() and A or nil)
        head.text:SetPoint("LEFT", 2, 0)
        self.barTitle = head
        local close = HeaderButtons(bar, f)
        close:SetPoint("TOPRIGHT", -GAP, -(BAR_PAD + 3))
        self.barItems = { head }
        if home then self:CreateHomeBar(f, bar, head) end
        if home then
            -- nothing: the filters are in their own panel
        elseif self.leaf then
            for _, g in ipairs({ self.conts, self.chips, self.facs }) do g:SetParent(self.leaf) end
        elseif not twoBars then
            for _, g in ipairs({ self.conts, self.chips, self.facs }) do
                g:SetParent(bar)
                self.barItems[#self.barItems + 1] = g
            end
        end
        self.barReserve = 94
        self:SetBarTitle()
    end

    if home then    -- no tab buttons: the home page leads to each page
        self.tabGroups = { { buttons = {}, Update = function() end } }
    end
    self.tabs = self.tabGroups[1]

    -- Default width: whole toolbar on one line (long labels in some languages)
    local full = GAP + self.barReserve
    for _, item in ipairs(self.barItems) do full = full + item:GetWidth() + GAP end
    W = math.max(W, math.ceil(full) + self.navW + self.sideW)
    self.minW = W
    -- Narrowest width: list + a usable detail panel, or the widest toolbar element
    local minW = MIN_W
    for _, item in ipairs(self.barItems) do minW = math.max(minW, math.ceil(item:GetWidth() + 2 * GAP + self.barReserve)) end
    minW = minW + self.navW + self.sideW
    if self.leaf then
        -- Two equal pages: the contents and the widest filter on the left, a readable sheet on the right
        local widest = 0
        for _, g in ipairs({ self.conts, self.chips, self.facs }) do widest = math.max(widest, g:GetWidth()) end
        minW = 2 * math.ceil(math.max(BOOK_PAD + BOOK_NAV + 14 + widest + BOOK_FOLD, 440 + BOOK_PAD + BOOK_FOLD))
        W = math.max(1120, minW)
        self.minW = W
    end
    local saved = ns.db.profile.window
    f:SetSize(math.max(minW, saved.w or W), math.max(MIN_H, saved.h or H))
    f:SetResizable(true)
    self.minResizeW = minW
    if f.SetResizeBounds then
        f:SetResizeBounds(minW, MIN_H, MAX_W, MAX_H)
    else
        f:SetMinResize(minW, MIN_H)
        f:SetMaxResize(MAX_W, MAX_H)
    end

    -- Progression strip: one card per learned profession (gathering, then crafting)
    local prog = Box(main, "strip")
    prog:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, 0)
    prog:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT", 0, 0)
    prog:SetHeight(104)
    self.prog = prog
    self.cards = {}
    for _, prof in ipairs(ns.ALLPROFS) do
        local c = Box(prog, "card")
        c.isCraft = ns.IS_CRAFT[prof]
        c:SetHeight(CARD_H)
        c.name = Text(c, 14)
        c.name:SetPoint("TOPLEFT", 10, -8)
        c.name:SetText(L["PROF_" .. prof])
        c.level = Text(c, 13, MUTED, "RIGHT")
        c.level:SetPoint("TOPRIGHT", -10, -9)
        c.barBg = Box(c, "input")
        c.barBg:SetPoint("TOPLEFT", 10, -28)
        c.barBg:SetPoint("TOPRIGHT", -10, -28)
        c.barBg:SetHeight(6)
        c.bar = c.barBg:CreateTexture(nil, "ARTWORK")
        c.bar:SetPoint("TOPLEFT", 1, -1)
        c.bar:SetHeight(4)
        -- Next target (gathering) or next recipe to buy (crafting): name, then its zone
        c.target = Text(c, 13)
        c.target:SetPoint("TOPLEFT", 10, -40)
        c.target:SetPoint("RIGHT", -10, 0)
        c.zone = CreateFrame("Button", nil, c)
        c.zone:SetPoint("TOPLEFT", 10, -56)
        c.zone:SetPoint("RIGHT", -10, 0)
        c.zone:SetHeight(14)
        c.zone.icon = Icon(c.zone, "Map", 11, A)
        c.zone.icon:SetPoint("LEFT")
        c.zone.text = Text(c.zone, 12, MUTED)
        c.zone.text:SetPoint("LEFT", 15, 0)
        c.zone.text:SetPoint("RIGHT")
        -- A line of a card: the recipe or target opens its sheet, the map line places a map pin
        -- (or shows the spawn points of a gathering target in its zone)
        local function LineClick(self)
            if self.pin then
                local pin = self.pin
                Window:PinStatus(pin[2], pin[3], pin[4], ns.PlacePin(pin[2], pin[3], pin[4], pin[1], self.purpose))
            elseif self.res and self.srcPin then
                -- Recipe not known yet: a pin on where to get it (vendor or trainer)
                local sp = self.srcPin
                Window:PinStatus(sp[2], sp[3], sp[4], ns.PlacePin(sp[2], sp[3], sp[4], sp[1], self.srcPurpose))
            elseif self.res then
                -- Recipe known: its sheet
                Window:Select(self.res)
                if self.mapID and not c.isCraft then Window:ShowZonePoints(self.res, self.mapID) end
            elseif self.tab then
                Window:OpenTab(self.tab)
            end
        end
        local function LineTip(self)
            if not (self.pin or self.res or self.tab) then return end
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            if self.pin then
                GameTooltip:AddLine(self.purpose, 1, 1, 1, true)
                GameTooltip:AddLine(("%s, %s  %.1f, %.1f"):format(self.pin[1], ns.ZoneName(self.pin[2]), self.pin[3], self.pin[4]), T.text[1], T.text[2], T.text[3])
                GameTooltip:AddLine(L["Click to place a map pin."], T.muted[1], T.muted[2], T.muted[3])
            elseif self.res and self.mapID and not c.isCraft then
                GameTooltip:AddLine(EntryName(self.res), 1, 1, 1)
                GameTooltip:AddLine(L["Click to open its sheet and show its spawn points on the map."], T.muted[1], T.muted[2], T.muted[3], true)
            else
                GameTooltip:AddLine(self.res and EntryName(self.res) or self.tabName or L["PROF_" .. prof], 1, 1, 1)
                local note = c.isCraft and ns.Crafts:NamesakeNote(self.res)
                if note then GameTooltip:AddLine(note, TA[1], TA[2], TA[3], true) end
                local sp = self.res and self.srcPin
                if sp then
                    -- Not known yet: where to get it
                    GameTooltip:AddLine(("%s, %s  %.1f, %.1f"):format(sp[1], ns.ZoneName(sp[2]), sp[3], sp[4]), T.text[1], T.text[2], T.text[3])
                    GameTooltip:AddLine(L["Click to place a map pin."], T.muted[1], T.muted[2], T.muted[3])
                else
                    GameTooltip:AddLine(L["Click to open its sheet."], T.muted[1], T.muted[2], T.muted[3], true)
                end
            end
            GameTooltip:Show()
        end
        c.zone:SetScript("OnClick", LineClick)
        c.zone:SetScript("OnEnter", function(self)
            if not (self.pin or self.res) then return end
            c.zone.text:SetTextColor(A[1], A[2], A[3])
            LineTip(self)
        end)
        c.zone:SetScript("OnLeave", function()
            c.zone.text:SetTextColor(MUTED[1], MUTED[2], MUTED[3])
            GameTooltip:Hide()
        end)
        -- First line: next rank, recipe or target
        c.targetBtn = CreateFrame("Button", nil, c)
        c.targetBtn:SetPoint("TOPLEFT", 6, -38)
        c.targetBtn:SetPoint("RIGHT", -6, 0)
        c.targetBtn:SetHeight(17)
        c.targetBtn:SetScript("OnClick", LineClick)
        c.targetBtn:SetScript("OnEnter", LineTip)
        c.targetBtn:SetScript("OnLeave", GameTooltip_Hide)
        -- One alert line (all alerts are listed in the card tooltip)
        c.alertBtn = CreateFrame("Button", nil, c)
        c.alertBtn:SetPoint("TOPLEFT", 10, -70)
        c.alertBtn:SetPoint("RIGHT", -10, 0)
        c.alertBtn:SetHeight(16)
        c.alert = Text(c.alertBtn, 12)
        c.alert:SetPoint("LEFT")
        c.alert:SetPoint("RIGHT")
        c.alertBtn:SetScript("OnClick", function(self)
            local loc = self.loc
            if loc then Window:PinStatus(loc[2], loc[3], loc[4], ns.PlacePin(loc[2], loc[3], loc[4], loc[1], self.purpose))
            else LineClick(self) end
        end)
        -- Clickable reminder: "Artisan :" stays coloured, the rest looks like the zone line (grey, accent on hover)
        function c.alertBtn:Render(hover)
            if not self.loc then return end
            local rest = hover and HEX.accent or HEX.muted
            c.alert:SetText(HEX.light .. self.prefix .. "|r" .. rest .. self.rest .. "|r")
        end
        c.alertBtn:SetScript("OnEnter", function(self)
            if self.res or self.tab then return LineTip(self) end
            self:Render(true)
            local h = c:GetScript("OnEnter")
            if h then h(c) end
        end)
        c.alertBtn:SetScript("OnLeave", function(self)
            self:Render(false)
            GameTooltip_Hide()
        end)
        c:EnableMouse(true)
        c:SetScript("OnEnter", function(self)
            if not self.tipLines or #self.tipLines == 0 then return end
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
            GameTooltip:AddLine(L["PROF_" .. prof], 1, 1, 1)
            for _, l in ipairs(self.tipLines) do GameTooltip:AddLine(l[1], l[2], l[3], l[4], true) end
            GameTooltip:Show()
        end)
        c:SetScript("OnLeave", GameTooltip_Hide)
        -- Home page: a card opens its profession
        c:SetScript("OnMouseUp", function(_, button)
            if button == "LeftButton" and Window.layout == "home" and Window.pageShown == "home" then Window:OpenTab(prof) end
        end)
        c:Hide()
        self.cards[prof] = c
    end

    -- Footer
    local footer = Box(main, "header")
    footer:SetPoint("BOTTOMLEFT")
    footer:SetPoint("BOTTOMRIGHT")
    footer:SetHeight(24)
    self.footer = footer
    self.count = Text(footer, 12, MUTED)
    self.count:SetPoint("LEFT", 10, 0)
    -- Hide or show the spawn points on the world map (visible while a herb or ore has points)
    local sb = CreateFrame("Button", nil, footer)
    self.spawnBtn = sb
    sb:SetHeight(20)
    sb:SetPoint("LEFT", self.count, "RIGHT", 16, 0)
    sb.icon = Icon(sb, "Map", 12, A)
    sb.icon:SetPoint("LEFT")
    sb.text = Text(sb, 12)
    sb.text:SetPoint("LEFT", 16, 0)
    sb:SetScript("OnClick", function() ns.SpawnMap:Toggle() end)
    sb:SetScript("OnEnter", function(self) self.text:SetTextColor(A[1], A[2], A[3]) end)
    sb:SetScript("OnLeave", function(self) self.text:SetTextColor(P.text[1], P.text[2], P.text[3]) end)
    sb:Hide()
    self.statusText = Text(footer, 12, A, "RIGHT")
    self.statusText:SetPoint("RIGHT", side and -6 or -24, 0) -- clear of the resize grip
    if layout == "fiche" or home then
        -- Session on one line at the right of the footer, the status before it
        local session = CreateFrame("Frame", nil, footer)
        session:SetHeight(20)
        session:SetPoint("RIGHT", -24, 0)
        session.text = Text(session, 12, MUTED)
        session.text:SetPoint("RIGHT")
        self.session = session
        self.statusText:ClearAllPoints()
        self.statusText:SetPoint("RIGHT", session, "LEFT", -14, 0)
    end

    -- List
    local listBg = CreateFrame("Frame", nil, main)
    listBg:SetPoint("TOPLEFT", prog, "BOTTOMLEFT", 0, 0)
    listBg:SetPoint("BOTTOMLEFT", footer, "TOPLEFT", 0, 0)
    listBg:SetWidth(ns.db.profile.window.listW or LIST_W)
    self.listBg = listBg
    if self.leaf then listBg:SetParent(self.leaf) end
    local sep = listBg:CreateTexture(nil, "ARTWORK")
    sep:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
    sep:SetPoint("TOPRIGHT")
    sep:SetPoint("BOTTOMRIGHT")
    sep:SetWidth(1)
    sep:SetShown(not self.leaf)
    -- Levelling guide kept above the scrolling list (always visible)
    self.pinned = CreateFrame("Frame", nil, listBg)
    self.pinned:SetPoint("TOPLEFT", 1, -1)
    self.pinned:SetPoint("RIGHT", -2, 0)
    self.pinned:SetHeight(1)
    self.pinned:Hide()
    self.list = ScrollArea(listBg)
    self.list:SetPoint("TOPLEFT", 1, -1)
    self.list:SetPoint("BOTTOMRIGHT", -2, 1)
    self.rows = {}
    self.empty = Text(listBg, 13, MUTED)
    self.empty:SetPoint("TOPLEFT", 12, -14)
    self.empty:SetPoint("RIGHT", -12, 0)
    self.empty:SetWordWrap(true)
    self.empty:SetText(L["No results with these filters."])

    -- Splitter: drag the list's right border to change its width
    local split = CreateFrame("Button", nil, main)
    split:SetPoint("TOPLEFT", listBg, "TOPRIGHT", -3, 0)
    split:SetPoint("BOTTOMLEFT", listBg, "BOTTOMRIGHT", -3, 0)
    split:SetWidth(7)
    self.split = split
    split:SetFrameLevel(listBg:GetFrameLevel() + 10)
    split.line = split:CreateTexture(nil, "OVERLAY")
    split.line:SetPoint("TOP")
    split.line:SetPoint("BOTTOM")
    split.line:SetWidth(2)
    split.line:SetColorTexture(A[1], A[2], A[3], 1)
    split.line:Hide()
    split:SetScript("OnEnter", function(self)
        self.line:Show()
        if SetCursor then SetCursor("UI_RESIZE_CURSOR") end
    end)
    split:SetScript("OnLeave", function(self)
        if not self:GetScript("OnUpdate") then self.line:Hide() end
        if ResetCursor then ResetCursor() end
    end)
    local function StopSplit()
        if not split:GetScript("OnUpdate") then return end
        split:SetScript("OnUpdate", nil)
        if not split:IsMouseOver() then split.line:Hide() end
        ns.db.profile.window.listW = listBg:GetWidth()
        Window:Refresh(true)
    end
    split:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" then return end
        local scale = f:GetEffectiveScale()
        local startX, startW = GetCursorPosition() / scale, listBg:GetWidth()
        self:SetScript("OnUpdate", function()
            if not IsMouseButtonDown("LeftButton") then StopSplit() return end
            local x = GetCursorPosition() / scale
            listBg:SetWidth(Window:ClampListWidth(startW + (x - startX)))
        end)
    end)
    split:SetScript("OnMouseUp", StopSplit)

    -- Detail
    self.detail = ScrollArea(main)
    self.detail:SetPoint("TOPLEFT", listBg, "TOPRIGHT", 0, -1)
    self.detail:SetPoint("BOTTOMRIGHT", footer, "TOPRIGHT", -2, 1)
    if self.leaf then
        self.detail:SetPoint("TOPLEFT", prog, "BOTTOMLEFT", 0, -1)
        split:Hide()
    end

    -- Resize grip (bottom-right corner)
    local grip = CreateFrame("Button", nil, f)
    grip:SetSize(16, 16)
    grip:SetPoint("BOTTOMRIGHT", -2, 2)
    if self.leaf then grip:SetPoint("BOTTOMRIGHT", -8, 10) end
    grip:SetFrameLevel(footer:GetFrameLevel() + 5)
    local gt = Icon(grip, "Resize", 14)
    gt:SetPoint("CENTER")
    grip:SetScript("OnEnter", function() gt:SetVertexColor(A[1], A[2], A[3], 1) end)
    grip:SetScript("OnLeave", function() gt:SetVertexColor(MUTED[1], MUTED[2], MUTED[3], 1) end)
    -- Manual sizing from the top-left anchor (StartSizing can make the window jump bigger),
    -- always kept inside the screen so the corner stays reachable
    local function StopSizing()
        if not grip:GetScript("OnUpdate") then return end
        grip:SetScript("OnUpdate", nil)
        ns.db.profile.window.w, ns.db.profile.window.h = f:GetWidth(), f:GetHeight()
        Window:PinTopLeft()
        Window:Refresh(true)
    end
    -- Sizing from a handle: wide = the width follows the cursor, tall = the height
    local sizer
    local function Sizer(handle, wide, tall)
        handle:SetScript("OnMouseDown", function(_, button)
            if button ~= "LeftButton" then return end
            Window:PinTopLeft()
            sizer = handle
            local scale = f:GetEffectiveScale()
            local cx, cy = GetCursorPosition()
            local sx, sy, sw, sh = cx / scale, cy / scale, f:GetWidth(), f:GetHeight()
            grip:SetScript("OnUpdate", function()
                if not IsMouseButtonDown("LeftButton") then StopSizing() return end
                local x, y = GetCursorPosition()
                x, y = x / scale, y / scale
                local left, top = f:GetLeft() or 0, f:GetTop() or MIN_H
                local pad = f.book and ns.BOOK_EDGE or 0
                local screenW = UIParent:GetWidth() * UIParent:GetEffectiveScale() / scale
                local w = wide and math.max(Window.minResizeW, math.min(sw + (x - sx), MAX_W, screenW - left - pad)) or sw
                local h = tall and math.max(MIN_H, math.min(sh - (y - sy), MAX_H, top - pad)) or sh
                f:SetSize(w, h)
            end)
        end)
        handle:SetScript("OnMouseUp", StopSizing)
    end
    Sizer(grip, true, true)
    -- Book: the grip is larger and darker, and the right side, the bottom and the corner of the cover size the window too
    if f.book then
        grip:SetSize(22, 22)
        gt:SetSize(20, 20)
        local ink = { 0.35, 0.17, 0.04 }
        gt:SetVertexColor(ink[1], ink[2], ink[3], 1)
        grip:SetScript("OnLeave", function() gt:SetVertexColor(ink[1], ink[2], ink[3], 1) end)
        local E = ns.BOOK_EDGE or 24
        local function Handle(wide, tall)
            local h = CreateFrame("Button", nil, f.book)
            h:SetFrameLevel(f.book:GetFrameLevel() + 45)
            Sizer(h, wide, tall)
            h:SetScript("OnEnter", function() gt:SetVertexColor(A[1], A[2], A[3], 1) end)
            h:SetScript("OnLeave", function() gt:SetVertexColor(ink[1], ink[2], ink[3], 1) end)
            return h
        end
        local corner = Handle(true, true)
        f.book.sizers = { corner }
        corner:SetSize(E + 14, E + 14)
        corner:SetPoint("BOTTOMRIGHT", f.book, "BOTTOMRIGHT", 0, 0)
        local right = Handle(true, false)
        f.book.sizers[2] = right
        right:SetPoint("TOPRIGHT", f.book, "TOPRIGHT", 0, -40)
        right:SetPoint("BOTTOMLEFT", corner, "TOPLEFT", 14, 0)
        local bottom = Handle(false, true)
        f.book.sizers[3] = bottom
        bottom:SetPoint("BOTTOMLEFT", f.book, "BOTTOMLEFT", 40, 0)
        bottom:SetPoint("TOPRIGHT", corner, "TOPLEFT", 0, -(14))
    end
    f:SetScript("OnSizeChanged", function()
        Window:Layout()
        if Window.resizePending then return end
        Window.resizePending = true
        C_Timer.After(0.1, function()
            Window.resizePending = nil
            if f:IsShown() then Window:Refresh(true) end
        end)
    end)
    self:Layout()

    if ns.db.profile.window.point then
        local p = ns.db.profile.window.point
        f:SetPoint(p[1], UIParent, p[2], p[3], p[4])
    else
        f:SetPoint("CENTER")
    end
    f:SetScript("OnShow", function() Window:PinTopLeft() Window:Refresh(true) end)
    f:Hide()
    if home then self:ShowPage("home", true) end
    FG:RegisterEvent("ZONE_CHANGED_NEW_AREA", function() if f:IsShown() then Window:Refresh() end end)
end

-- New theme: the window is built again with the new palette and layout, no interface reload
function Window:Rebuild()
    local old = self.frame
    if not old then return end
    local shown = old:IsShown()
    local options, page = self.optionsShown, self.pageShown
    self:PinTopLeft()
    ns.Options:Release()
    self.optView, self.optionsShown, self.pageView, self.pageShown = nil, nil, nil, nil
    ns.Leveling:Release()
    old:SetScript("OnShow", nil)
    old:SetScript("OnHide", nil)
    old:SetScript("OnSizeChanged", nil)
    old:Hide()
    old:ClearAllPoints()
    -- Widgets kept by the old window (pooled detail widgets, list headers, layout-specific parts)
    wipe(pools)
    if ns.OptionsView then ns.OptionsView:Release() end
    self.frame, self.title, self.version, self.barTitle, self.session = nil, nil, nil, nil, nil
    self.questHeader, self.groupHeaders, self.lastSel, self.resizePending = nil, nil, nil, nil
    self.leaf, self.nav, self.pinRow, self.pinHeader = nil, nil, nil, nil
    if self.filterPanel then self.filterPanel:Hide() end
    self.homeView, self.homeLevel, self.homeLearn, self.homeBack, self.filterBtn, self.filterPanel = nil, nil, nil, nil, nil, nil
    self:Create()
    if shown then self.frame:Show() end
    if options then self:ShowOptions(true) elseif page then self:ShowPage(page) end
end

-- Widget helpers for the pages of other modules
-- Wrapped text: gives it its width first, so that the height read right after is the right one
local function Fit(fs, width)
    fs:SetWidth(math.max(1, width))
    return math.ceil(fs:GetStringHeight() or 0)
end
ns.UI = { Fit = Fit, Box = Box, Text = function(...) FONT = FONT or ns.Font() return Text(...) end, Tip = Tip, HoverBorder = HoverBorder, Icon = Icon, ScrollArea = ScrollArea }
-- The same for what is drawn on a dark ground whatever the theme (tracking panel, dungeon map)
ns.BUI = setmetatable({
    Box = function(parent, key, kind, alpha) return Box(parent, key, kind, alpha, ns.BPAL) end,
    Text = function(parent, size, color, justify) FONT = FONT or ns.Font() return Text(parent, size, color or ns.BPAL.text, justify, true) end,
    Icon = function(parent, name, size, color) return Icon(parent, name, size, color or ns.BPAL.muted) end,
    HoverBorder = function(btn)
        local a, b = ns.BACCENT, ns.BPAL.border
        btn:HookScript("OnEnter", function(self) self:SetBackdropBorderColor(a[1], a[2], a[3], 1) end)
        btn:HookScript("OnLeave", function(self) self:SetBackdropBorderColor(b[1], b[2], b[3], 1) end)
    end,
}, { __index = ns.UI })

-- Options page in place of the progression strip, the list and the detail
function Window:ShowOptions(on)
    if not self.frame then self:Create() end
    if on == nil then on = not (self.optionsShown and self.frame:IsShown()) end
    if on and self.pageShown then self:ShowPage(nil) end
    self.optionsShown = on or nil
    if on and not self.frame:IsShown() then
        FG:ScanSkills()
        self.frame:Show()
    end
    for _, w in ipairs({ self.prog, self.listBg, self.split, self.detail }) do w:SetShown(not on) end
    if on then self.count:SetText("") end
    if on then
        local view = self.optView
        if not view then
            view = CreateFrame("Frame", nil, self.main)
            view:SetPoint("TOPLEFT", self.bar, "BOTTOMLEFT", 0, 0)
            view:SetPoint("BOTTOMRIGHT", self.footer, "TOPRIGHT", 0, 0)
            self.optView = view
        end
        view:Show()
        ns.Options:Fill(view)
    elseif self.optView then
        ns.Options:Release()
        self.optView:Hide()
        if self.frame:IsShown() then self:Refresh() end
    end
    if self.leaf then self.split:Hide() end
    self:LayoutLeaf()
    if self:SetBarTitle() then self:LayoutBar() end
end

-- Page of the levelling guide, in the same place as the options
function Window:ShowPage(key, quiet)
    if not self.frame then self:Create() end
    if key and self.optionsShown then self:ShowOptions(false) end
    self.pageShown = key
    if key and not quiet and not self.frame:IsShown() then self.frame:Show() end
    for _, w in ipairs({ self.prog, self.listBg, self.split, self.detail }) do w:SetShown(not key) end
    if self.homeBack then self.homeBack:SetShown(key ~= "home") end
    if self.filterBtn then self.filterBtn:SetShown(not key) if key and self.filterPanel then self.filterPanel:Hide() end end
    if key == "home" then
        if self.pageView then self.pageView:Hide() end
        self:ShowHome()
        self:SetBarTitle()
        self:LayoutBar()
        self:Refresh()
        return
    elseif self.homeView then
        self.homeView:Hide()
        self:PlaceProg()
    end
    -- The filters are about professions: put away here (the right column of "two sidebars" keeps them)
    if self.layout ~= "sidebar2" then
        for _, w in ipairs({ self.conts, self.chips, self.facs }) do w:SetShown(not key) end
    end
    if key then
        if not self.pageView then
            local view = CreateFrame("Frame", nil, self.main)
            view:SetPoint("TOPLEFT", self.bar, "BOTTOMLEFT", 0, 0)
            view:SetPoint("BOTTOMRIGHT", self.footer, "TOPRIGHT", 0, 0)
            self.pageView = view
        end
        self.pageView:Show()
        ns.Leveling:Fill(self.pageView)
    elseif self.pageView then
        self.pageView:Hide()
    end
    if self.leaf then self.split:Hide() end
    self:LayoutLeaf()
    self:SetBarTitle()
    self:LayoutBar()
    self:Refresh()
end

-- Title of the open tab in the toolbar (sidebar themes)
function Window:SetBarTitle()
    local head = self.barTitle
    if not head then return end
    head.text:SetText(self.optionsShown and L["Options"] or TabLabel(self.pageShown or state.tab))
    local w = math.ceil(head.text:GetStringWidth() or 80) + 8
    if w ~= head.w then
        head.w = w
        head:SetWidth(w)
        return true
    end
end

-- Open a profession tab (filters kept, selection reset to the first entry)
-- Opens the window (if needed) on an entry, or on a tab when there is no entry
function Window:ShowEntry(r, tab)
    if not self.frame then self:Create() end
    if not self.frame:IsShown() then
        FG:ScanSkills()
        self.frame:Show()
    end
    if r then self:Select(r) elseif tab then self:OpenTab(tab) end
end

function Window:OpenTab(key)
    if self.optionsShown then
        self:ShowOptions(false)
        if state.tab == key and key ~= "leveling" then return end
    end
    if key == "leveling" then self:ShowPage(key) return end
    if self.pageShown then
        self:ShowPage(nil)
        if state.tab == key then return end
    end
    if state.tab == key then return end
    state.tab = key
    state.sel = nil
    state.status = nil
    self:Refresh()
end


---------------------------------------------------------------------------
-- Rows
---------------------------------------------------------------------------
local READY_ICON = "Interface\\RaidFrame\\ReadyCheck-Ready"
local NOT_READY_ICON = "Interface\\RaidFrame\\ReadyCheck-NotReady"

local function CreateRow(parent)
    local b = CreateFrame("Button", nil, parent, TEMPLATE)
    b:SetBackdrop({ bgFile = WHITE })
    b:SetHeight(ROW_H)
    b.dot = b:CreateTexture(nil, "ARTWORK")
    b.dot:SetSize(8, 8)
    b.dot:SetPoint("LEFT", 12, 0)
    b.dot:SetTexture(MEDIA .. "Dot")
    b.name = Text(b, 14)
    b.name:SetPoint("LEFT", 28, 0)
    b.name:SetPoint("RIGHT", -44, 0)
    b.req = Text(b, 13, MUTED, "RIGHT")
    b.req:SetPoint("RIGHT", -12, 0)
    local line = b:CreateTexture(nil, "BORDER")
    line:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
    line:SetPoint("BOTTOMLEFT")
    line:SetPoint("BOTTOMRIGHT")
    line:SetHeight(1)
    b:SetScript("OnEnter", function(self) if not self.selected then self:SetBackdropColor(P.hover[1], P.hover[2], P.hover[3], 1) end end)
    b:SetScript("OnLeave", function(self) if not self.selected then self:SetBackdropColor(0, 0, 0, 0) end end)
    return b
end


---------------------------------------------------------------------------
-- Detail
---------------------------------------------------------------------------
local function SectionTitle(parent, y, text)
    local fs = Acquire("title", function() return Text(parent, 12, MUTED) end)
    fs:SetPoint("TOPLEFT", 16, -y)
    fs:SetText(text:upper())
    return y + 20
end

local function NewChip(parent)
    local b = Box(parent, "box", "Button")
    b:SetHeight(24)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(16, 16)
    b.icon:SetPoint("LEFT", 4, 0)
    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    b.text = Text(b, 13)
    b.text:SetPoint("LEFT", b.icon, "RIGHT", 6, 0)
    b:SetScript("OnEnter", function(self)
        if not self.itemID then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetItemByID(self.itemID)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", GameTooltip_Hide)
    return b
end

local function NewInfoRow(parent)
    local b = Box(parent, "box")
    b:SetHeight(26)
    b.left = Text(b, 13)
    b.left:SetPoint("LEFT", 10, 0)
    b.right = Text(b, 13, P.text, "RIGHT")
    b.right:SetPoint("RIGHT", -10, 0)
    b.right:SetPoint("LEFT", b.left, "RIGHT", 12, 0)
    return b
end

local function NewRecipeRow(parent)
    local b = Box(parent, "box", "Button")
    b:SetHeight(28)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(20, 20)
    b.icon:SetPoint("LEFT", 6, 0)
    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    b.link = Text(b, 12, A, "RIGHT")
    b.link:SetPoint("RIGHT", -10, 0)
    b.name = Text(b, 14)
    b.name:SetWordWrap(true)
    b.name:SetPoint("LEFT", 32, 0)
    -- Height from the text: long names wrap instead of being cut. Returns the row height.
    function b:Fit()
        local lw = (self.link:GetText() or "") ~= "" and (math.ceil(self.link:GetStringWidth() or 0) + 18) or 10
        self.name:SetWidth(math.max(40, self:GetWidth() - 32 - lw))
        self.name:SetHeight(0)
        local h = math.ceil(self.name:GetStringHeight() or 14)
        self.name:SetHeight(h)
        self:SetHeight(math.max(28, h + 12))
        return self:GetHeight()
    end
    b:SetScript("OnClick", function(self) if self.go then self.go() end end)
    b:SetScript("OnEnter", function(self)
        self:SetBackdropBorderColor(A[1], A[2], A[3], 1)
        if self.itemID then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetItemByID(self.itemID)
            GameTooltip:Show()
        end
    end)
    b:SetScript("OnLeave", function(self)
        self:SetBackdropBorderColor(P.border[1], P.border[2], P.border[3], 1)
        GameTooltip:Hide()
    end)
    return b
end

-- One vendor (or drop zone): click places a map pin when its position is known
local function NewVendorRow(parent)
    local b = CreateFrame("Button", nil, parent, TEMPLATE)
    b:SetBackdrop({ bgFile = WHITE })
    b:SetBackdropColor(0, 0, 0, 0)
    b:SetHeight(22)
    b.map = Icon(b, "Map", 13, A)
    b.map:SetPoint("TOPLEFT", 2, -4)
    b.text = Text(b, 13)
    b.text:SetWordWrap(true)
    b.text:SetPoint("TOPLEFT", 22, -4)
    -- Height from the text: long lines wrap instead of being cut. Returns the row height.
    function b:Fit()
        self.text:SetWidth(math.max(40, self:GetWidth() - 28))
        self.text:SetHeight(0)
        local h = math.ceil(self.text:GetStringHeight() or 14)
        self.text:SetHeight(h)
        self:SetHeight(math.max(22, h + 8))
        return self:GetHeight()
    end
    b:SetScript("OnClick", function(self)
        if self.mapID and self.x then
            Window:PinStatus(self.mapID, self.x, self.y, ns.PlacePin(self.mapID, self.x, self.y, self.label, self.purpose))
        end
    end)
    b:SetScript("OnEnter", function(self) self:SetBackdropColor(P.hover[1], P.hover[2], P.hover[3], 1) end)
    b:SetScript("OnLeave", function(self) self:SetBackdropColor(0, 0, 0, 0) end)
    return b
end

local function NewStat(parent)
    local b = Box(parent, "box")
    b:SetHeight(50)
    b.label = Text(b, 12, MUTED)
    b.label:SetPoint("TOPLEFT", 10, -7)
    b.value = Text(b, 18)
    b.value:SetPoint("TOPLEFT", 10, -24)
    b.value:SetPoint("RIGHT", -8, 0)
    return b
end

local function NewZone(parent)
    local b = Box(parent, "box", "Button")
    b:SetHeight(38)
    b.name = Text(b, 14)
    b.name:SetPoint("TOPLEFT", 10, -5)
    b.name:SetPoint("RIGHT", -30, 0)
    b.info = Text(b, 12, MUTED)
    b.info:SetWordWrap(true)
    b.info:SetPoint("TOPLEFT", 10, -21)
    -- Height needed by the text (long lines wrap)
    function b:Needed()
        self.info:SetWidth(math.max(40, self:GetWidth() - 40))
        self.info:SetHeight(0)
        local h = math.ceil(self.info:GetStringHeight() or 12)
        self.info:SetHeight(h)
        return math.max(38, 21 + h + 6)
    end
    b.map = Icon(b, "Map", 16, A)
    b.map:SetPoint("RIGHT", -10, 0)
    b:SetScript("OnClick", function(self)
        if not self.clickable then return end
        if self.active then Window:HideZonePoints(self.res) else Window:ShowZonePoints(self.res, self.mapID) end
    end)
    b:SetScript("OnEnter", function(self)
        if not self.clickable then return end
        self:SetBackdropBorderColor(A[1], A[2], A[3], 1)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine(ns.ZoneName(self.mapID), 1, 1, 1)
        GameTooltip:AddLine(self.active and L["Click to hide these points from the world map."]
            or L["Click to show these points on the world map."], 0.64, 0.64, 0.64, true)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function(self)
        if not self.active then self:SetBackdropBorderColor(P.border[1], P.border[2], P.border[3], 1) end
        GameTooltip:Hide()
    end)
    return b
end

local function TimeOfDayText(r)
    if r.time == "night" then return L["Mostly at night"] end
    if r.time == "day" then return L["Not between 00:00 and 06:00"] end
    if r.season == "summer" then return L["Spring to autumn (seasonal)"] end
    if r.season == "winter" then return L["Autumn to spring (seasonal)"] end
    return L["Day and night"]
end

local function LureText(r, rank)
    local diff = r.req - (rank or 0)
    if diff <= 0 then return L["None needed"] end
    for _, lure in ipairs(ns.Data.Lures) do
        if lure[2] >= diff then
            return (ns.GetItemInfo(lure[1]) or "?") .. " (+" .. lure[2] .. ")"
        end
    end
    local last = ns.Data.Lures[#ns.Data.Lures]
    return (ns.GetItemInfo(last[1]) or "?") .. " (+" .. last[2] .. ")"
end

-- Scroll of the sheet after a rebuild: back to the top for another entry, kept for the same one
-- (refreshes from bag, skill or item-info events must not move the reader)
function Window:DetailScroll()
    local key = self.detailShown
    if key and key == self.detailKey then
        local keep = self.detailKeep or 0
        self.detail:SetVerticalScroll(math.min(keep, math.max(0, self.detail.child:GetHeight() - self.detail:GetHeight())))
    else
        self.detail:SetVerticalScroll(0)
    end
    self.detailKey = key
    self.detail:UpdateThumb()
end

function Window:BuildDetail(r)
    self.detailKeep = self.detail:GetVerticalScroll()
    self.detailShown = r and r.key
    ReleaseAll()
    local content = self.detail.child
    if not r then content:SetHeight(1) self.detailKey = nil self.detail:UpdateThumb() return end
    local cw = self.detail:GetWidth() - 32
    local y = 14
    if r.guide then
        y = self:BuildGuideDetail(r, content, cw, y)
        content:SetHeight(y + 10)
        self:DetailScroll()
        return
    end
    if r.craft then
        y = self:BuildRecipeDetail(r, content, cw, y)
        content:SetHeight(y + 10)
        self:DetailScroll()
        return
    end

    -- Points on the world map are shown per zone: counts for the zone boxes
    local SM = ns.SpawnMap
    local byMap = SM:Count(r)
    local anyPoint = byMap and next(byMap) ~= nil

    local rank, max, mod = FG:Skill(r.type)
    local eff = FG:EffSkill(r.type)
    local band = r.mobs and "orange" or (r.loot and "grey") or ns.Band(r.req, eff, ns.Data:Thresholds(r))
    local col = r.loot and P.text or ns.BAND[band]

    local typeFs = Acquire("title", function() return Text(content, 12, MUTED) end)
    typeFs:SetPoint("TOPLEFT", 16, -y)
    typeFs:SetText(L["PROF_" .. r.type]:upper())
    local nameFs = Acquire("bigname", function() return Text(content, 22) end)
    nameFs:SetPoint("TOPLEFT", 16, -(y + 16))
    nameFs:SetWordWrap(true)
    nameFs:SetWidth(cw)
    nameFs:SetHeight(0)
    nameFs:SetText(EntryName(r))
    nameFs:SetTextColor(col[1], col[2], col[3])
    local nh = math.ceil(nameFs:GetStringHeight() or 24)
    nameFs:SetHeight(nh)
    y = y + 24 + nh + 4

    -- Points on the world map: what is shown (with a link to hide it), or how to show it
    if byMap then
        local showing = SM:IsShowing(r)
        local line = Acquire("spawnline", function()
            local f = CreateFrame("Frame", nil, content)
            f:SetHeight(16)
            f.icon = Icon(f, "Map", 13, A)
            f.icon:SetPoint("TOPLEFT", 0, -1)
            f.btn = CreateFrame("Button", nil, f)
            f.btn:SetHeight(16)
            f.btn:SetPoint("TOPRIGHT")
            f.btn.text = Text(f.btn, 12)
            f.btn.text:SetPoint("RIGHT")
            f.btn:SetScript("OnEnter", function(b) b.text:SetTextColor(A[1], A[2], A[3]) end)
            f.btn:SetScript("OnLeave", function(b) b.text:SetTextColor(P.text[1], P.text[2], P.text[3]) end)
            f.btn:SetScript("OnClick", function(b)
                if b.mapID then Window:ShowZonePoints(b.res, b.mapID) else Window:HideZonePoints(b.res) end
            end)
            f.text = Text(f, 12, A)
            f.text:SetWordWrap(true)
            f.text:SetPoint("TOPLEFT", 18, 0)
            return f
        end)
        line:SetPoint("TOPLEFT", 16, -y)
        line:SetWidth(cw)
        line.btn.res, line.btn.mapID = r, nil
        if showing then
            line.text:SetText(L["SPAWN_SHOWN_ZONE"]:format(SM.counts.total, ns.ZoneName(SM.currentMap)))
            line.text:SetTextColor(A[1], A[2], A[3])
            line.btn.text:SetText(L["Hide from the map"])
            line.btn:Show()
        elseif not anyPoint then
            line.text:SetText(L[r.type == "skin" and "SPAWN_NONE_SKIN" or "SPAWN_NONE"])
            line.text:SetTextColor(MUTED[1], MUTED[2], MUTED[3])
            line.btn:Hide()
        elseif r.entrance then
            -- Instance only: the link shows the entrance
            local e = r.entrance
            line.text:SetText(L["Instance entrance: %s"]:format(ns.ZoneName(e.map) .. (" %.1f, %.1f"):format(e.x, e.y)))
            line.text:SetTextColor(MUTED[1], MUTED[2], MUTED[3])
            line.btn.mapID = e.map
            line.btn.text:SetText(L["Show on the map"])
            line.btn:Show()
        elseif r.quest and r.spot and byMap[r.spot.map] then
            -- Quest fish: no zone list, the link shows its fishing zone
            line.text:SetText(L["Fishing zones"] .. ns.COLON .. ns.ZoneName(r.spot.map) .. "  ·  " .. L["%d fishing spots"]:format(byMap[r.spot.map]))
            line.text:SetTextColor(MUTED[1], MUTED[2], MUTED[3])
            line.btn.mapID = r.spot.map
            line.btn.text:SetText(L["Show on the map"])
            line.btn:Show()
        else
            line.text:SetText(L["SPAWN_CLICK_ZONE"])
            line.text:SetTextColor(MUTED[1], MUTED[2], MUTED[3])
            line.btn:Hide()
        end
        line.btn.text:SetTextColor(P.text[1], P.text[2], P.text[3])
        line.btn:SetWidth(line.btn:IsShown() and ((line.btn.text:GetStringWidth() or 60) + 4) or 1)
        line.icon:SetAlpha(showing and 1 or 0.5)
        -- Explicit width and height: the text wraps on as many lines as it needs
        line.text:SetWidth(cw - 18 - (line.btn:IsShown() and (line.btn:GetWidth() + 10) or 0))
        line.text:SetHeight(0)
        local h = math.max(16, math.ceil(line.text:GetStringHeight() or 14))
        line.text:SetHeight(h)
        line:SetHeight(h)
        y = y + h + 10
    end

    if r.quest then
        y = self:BuildQuestDetail(r, content, cw, y, rank, max)
        content:SetHeight(y + 10)
        self:DetailScroll()
        return
    end

    if r.mobs then
        y = SectionTitle(content, y, L["Also on creatures"])
        local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
        hint:SetPoint("TOPLEFT", 16, -y)
        hint:SetWidth(cw)
        hint:SetText(L["Creatures you have seen that can be gathered."])
        y = y + 22
        local names = {}
        for n in pairs(r.mobs) do names[#names + 1] = n end
        table.sort(names)
        for _, n in ipairs(names) do
            local row = Acquire("info", function() return NewInfoRow(content) end)
            row:SetPoint("TOPLEFT", 16, -y)
            row:SetWidth(cw)
            row.left:SetText(n)
            local zs = {}
            for id in pairs(r.mobs[n]) do zs[#zs + 1] = ns.ZoneName(id) end
            row.right:SetText(table.concat(zs, ", "))
            y = y + 30
        end
        content:SetHeight(y + 10)
        self.detail:UpdateThumb()
        return
    end

    -- Stats
    local stats = {
        { L["Required skill"], r.loot and L["None needed"] or tostring(r.req), r.loot and MUTED or col },
        { L["Your level"], rank and (rank .. "/" .. max .. ((mod and mod > 0) and (" |cff40c040+" .. mod .. "|r") or "")) or L["Not learned"], P.text },
    }
    -- Skill points: only when the character has the profession
    if FG:Skill(r.type) then stats[#stats + 1] = { L["Skill points"], L["GAIN_" .. band], col } end
    local cols, sw = Grid(cw, #stats, 130)
    for i, s in ipairs(stats) do
        local b = Acquire("stat", function() return NewStat(content) end)
        local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
        b:SetPoint("TOPLEFT", 16 + col * (sw + 8), -(y + row * 58))
        b:SetWidth(sw)
        b.label:SetText(s[1])
        b.value:SetText(s[2])
        b.value:SetTextColor(s[3][1], s[3][2], s[3][3])
    end
    y = y + math.ceil(#stats / cols) * 58 + 4

    -- What it gives
    local items = {}
    -- Fish: show what it becomes (cooked dish or alchemy oil), not the raw catch
    if r.item and r.type ~= "fish" then items[#items + 1] = { r.item } end
    for _, id in ipairs(r.extra or {}) do items[#items + 1] = { id, true } end
    for i, id in ipairs(r.gives or {}) do items[#items + 1] = { id, r.type == "skin" and i > 1 } end
    if #items > 0 then
        y = SectionTitle(content, y, L["What it gives"])
        local x = 0
        for _, it in ipairs(items) do
            local chip = Acquire("chip", function() return NewChip(content) end)
            local name, _, quality = ns.GetItemInfo(it[1])
            chip.itemID = it[1]
            chip.icon:SetTexture(ns.GetItemIcon(it[1]))
            local text = name or ("#" .. it[1])
            if it[2] then text = text .. " " .. HEX.muted .. "(" .. L["rare"] .. ")|r" end
            chip.text:SetText(text)
            local qc = ns.QualityColor(quality) or P.text
            chip.text:SetTextColor(qc[1], qc[2], qc[3])
            local w = math.ceil(chip.text:GetStringWidth()) + 34
            if x > 0 and x + w > cw then x = 0 y = y + 28 end
            chip:SetWidth(w)
            chip:SetPoint("TOPLEFT", 16 + x, -y)
            x = x + w + 6
        end
        y = y + 36
    end

    -- Recipes of your professions that use it (read from your profession windows)
    local used = {}
    if not r.mobs then
        local ids = {}
        if r.item then ids[#ids + 1] = r.item end
        for _, id in ipairs(r.extra or {}) do ids[#ids + 1] = id end
        for _, id in ipairs(r.gives or {}) do ids[#ids + 1] = id end
        local seen = {}
        for _, id in ipairs(ids) do
            for _, u in ipairs(ns.Crafts:UsedIn(id)) do
                local k = u[1] .. "\001" .. u[2]
                if not seen[k] then
                    seen[k] = true
                    used[#used + 1] = u
                end
            end
        end
        table.sort(used, function(a, b) if a[1] ~= b[1] then return a[1] < b[1] end return a[2] < b[2] end)
    end
    if #used > 0 then
        -- One line per recipe: opens its sheet (else the profession tab)
        y = SectionTitle(content, y, L["Used by your professions"])
        for _, u in ipairs(used) do
            local row = Acquire("recipe", function() return NewRecipeRow(content) end)
            row:SetPoint("TOPLEFT", 16, -y)
            row:SetWidth(cw)
            row.itemID = nil
            row.icon:SetTexture(nil)
            local d = DOT[u[1]] or MUTED
            row.icon:SetColorTexture(d[1], d[2], d[3], 1)
            row.icon:SetSize(8, 8)
            row.name:SetText(HEX.text .. L["PROF_" .. u[1]] .. "|r  " .. HEX.muted .. u[2] .. "|r")
            local prof = u[1]
            local entry = u[3] and ns.Crafts.EntryForSpell(u[3])
            row.link:SetText((entry and L["View in %s"] or L["Open in %s"]):format(L["PROF_" .. prof]) .. " \194\187")
            row.go = function() if entry then Window:Select(entry) else Window:OpenTab(prof) end end
            y = y + row:Fit() + 4
        end
        y = y + 4
    end

    -- Vendor-only items: where to buy them
    if r.buy then
        y = SectionTitle(content, y, L["Where to buy"])
        for _, v in ipairs(r.buy) do
            local row = Acquire("vendor", function() return NewVendorRow(content) end)
            row:SetPoint("TOPLEFT", 28, -y)
            row:SetWidth(cw - 12)
            row.mapID, row.x, row.y = v[2], v[3], v[4]
            row.label = v[1] or L["Vendor"]
            row.purpose = L["Sells %s"]:format(EntryName(r))
            local coords = v[3] and ("  " .. HEX.text .. ("%.1f, %.1f"):format(v[3], v[4]) .. "|r") or ""
            row.text:SetText(HEX.text .. (v[1] or L["Vendor"]) .. "|r  " .. HEX.muted .. ns.ZoneName(v[2]) .. "|r" .. coords)
            y = y + row:Fit() + 2
        end
        y = y + 8
    end

    -- Recipe, then one clickable line per vendor (player's faction first)
    if r.recipe or r.source then
        y = SectionTitle(content, y, L["Recipes and where to get them"])
        local rec = r.recipe
        if rec then
            local head = Acquire("recipe", function() return NewRecipeRow(content) end)
            head:SetPoint("TOPLEFT", 16, -y)
            head:SetWidth(cw)
            local name = ns.GetItemInfo(rec.item)
            if name and not rec.isRecipe then name = L["Recipe: %s"]:format(name) end
            head.itemID = rec.item
            head.icon:SetSize(20, 20)
            head.icon:SetTexture(ns.GetItemIcon(rec.item))
            head.name:SetText("|cff1eff00" .. (name or ("#" .. rec.item)) .. "|r")
            -- The recipe has its own sheet in the Cooking tab
            local entry = r.recipeEntry
            head.go = entry and function() Window:Select(entry) end or nil
            head.link:SetText(entry and L["Open in %s"]:format(L["PROF_cook"]) .. " \194\187" or "")
            y = y + head:Fit() + 4
            local mine = state.faction ~= "all" and state.faction or UnitFactionGroup("player")
            local order = { own = {}, neutral = {}, other = {} }
            for _, v in ipairs(rec.vendors or {}) do
                local bucket = (not v[3] and "neutral") or (v[3] == mine and "own") or "other"
                if bucket ~= "other" or state.faction == "all" then table.insert(order[bucket], v) end
            end
            local lines = {}
            for _, k in ipairs({ "own", "neutral", "other" }) do
                for _, v in ipairs(order[k]) do lines[#lines + 1] = { v[1], v[2], v[3], k == "other", v[4], v[5] } end
            end
            if rec.drop then lines[#lines + 1] = { L["Rare drop"], rec.drop } end
            if rec.object then
                local o = rec.object
                lines[#lines + 1] = { L["Found in the world"], o.map, nil, false, o.x, o.y, name, true }
            end
            if #lines == 0 then
                local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
                hint:SetPoint("TOPLEFT", 28, -y)
                hint:SetWidth(cw - 12)
                hint:SetText(L["No vendor for this faction."])
                y = y + 22
            end
            for _, v in ipairs(lines) do
                local row = Acquire("vendor", function() return NewVendorRow(content) end)
                row:SetPoint("TOPLEFT", 28, -y)
                row:SetWidth(cw - 12)
                row.mapID, row.x, row.y = v[2], v[5], v[6]
                -- Vendor: "Sells <recipe>"; world object: the recipe found there
                local recipeName = name or ("#" .. rec.item)
                if v[8] then
                    row.label, row.purpose = recipeName, L["Found in the world"]
                else
                    row.label, row.purpose = v[1], L["Sells %s"]:format(recipeName)
                end
                local fac = v[3] and (v[3] == "Horde" and (FACTION_HORDE or "Horde") or (FACTION_ALLIANCE or "Alliance")) or nil
                local c = v[4] and HEX.dim or HEX.text
                local coords = v[5] and ("  " .. HEX.text .. ("%.1f, %.1f"):format(v[5], v[6]) .. "|r") or ""
                row.text:SetText(c .. v[1] .. "|r  " .. HEX.muted .. ns.ZoneName(v[2]) .. (fac and (" · " .. fac) or "") .. "|r" .. coords)
                y = y + row:Fit() + 2
            end
        end
        if r.source and r.source.trainer == "alchemy" then
            local row = Acquire("info", function() return NewInfoRow(content) end)
            row:SetPoint("TOPLEFT", 16, -y)
            row:SetWidth(cw)
            row.left:SetText("|cff1eff00" .. L["Used in alchemy"] .. "|r")
            row.right:SetText(L["SRC_ALCHEMY_TRAINER"])
            y = y + 30
        end
        y = y + 8
    end

    -- Skinning above 300: bonuses needed; dungeon and raid sources
    if r.type == "skin" and r.req > ns.MaxCap then
        local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
        hint:SetPoint("TOPLEFT", 16, -y)
        hint:SetWidth(cw)
        hint:SetText(L["SKIN_BONUS_HINT"])
        y = y + math.max(18, math.ceil(hint:GetStringHeight() or 14) + 8)
    end
    if r.where then
        local inst, open = false, false
        for _, w in ipairs(r.where) do if w[1] then inst = true else open = true end end
        y = SectionTitle(content, y, (inst and open and L["Creatures and dungeons"]) or (inst and L["Dungeons and raids"]) or L["Creatures"])
        for _, w in ipairs(r.where) do
            local row = Acquire("info", function() return NewInfoRow(content) end)
            row:SetPoint("TOPLEFT", 16, -y)
            row:SetWidth(cw)
            local inst = w[1]
            local name = inst and ((C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(inst[1]) or {}).name or inst[2]) or ""
            local who = w[2] and (rawget(L, "BOSS_" .. w[2]) or w[2]) or ""
            row.left:SetText(name ~= "" and name or who)
            row.right:SetText((name ~= "" and who or "") .. (w[3] and ("  " .. HEX.muted .. L["Req"] .. " " .. w[3] .. "|r") or ""))
            y = y + 30
        end
        y = y + 4
    end

    -- Fishing above 300: requirements include pole and lure bonuses
    if r.type == "fish" then
        local high = r.req > ns.MaxCap
        for _, id in ipairs(ns.Data:Zones(r)) do
            if (ns.Data.FishZoneSkill[id] or 0) > ns.MaxCap then high = true end
        end
        if high then
            local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
            hint:SetPoint("TOPLEFT", 16, -y)
            hint:SetWidth(cw)
            hint:SetText(L["FISH_BONUS_HINT"])
            y = y + math.max(18, math.ceil(hint:GetStringHeight() or 14) + 8)
        end
    end

    -- Fishing details
    if r.type == "fish" then
        local hour = GetGameTime()
        local night = hour >= 18 or hour < 6
        local boxes = {
            { L["Time of day"], TimeOfDayText(r), night and L["It is currently night"] or L["It is currently day"] },
            { L["Recommended lure"], LureText(r, rank) },
        }
        local bcols, bw = Grid(cw, #boxes, 220)
        for i, s in ipairs(boxes) do
            local b = Acquire("stat", function() return NewStat(content) end)
            local col, row = (i - 1) % bcols, math.floor((i - 1) / bcols)
            b:SetPoint("TOPLEFT", 16 + col * (bw + 8), -(y + row * 58))
            b:SetWidth(bw)
            b.label:SetText(s[1] .. (s[3] and (" · " .. s[3]) or ""))
            b.value:SetText(s[2])
            b.value:SetTextColor(i == 2 and 0.12 or 0.95, i == 2 and 1 or 0.95, i == 2 and 0 or 0.95)
        end
        y = y + math.ceil(#boxes / bcols) * 58 + 4
    end

    -- Zones (not for resources found only inside an instance: the sheet lists the instance)
    if not r.inside then
        -- Zones
        local zoneTitle = (r.type == "skin" and L["Zones for these beasts"]) or (r.type == "fish" and L["Fishing zones"]) or L["Gathering zones"]
        y = SectionTitle(content, y, zoneTitle)
        local zones, seen = ns.Data:Zones(r)
        -- Zones that have points but are not in the guide's list are added after it (most points first)
        if byMap then
            local listed, extra = {}, {}
            for _, id in ipairs(zones) do listed[id] = true end
            for id, n in pairs(byMap) do
                if not listed[id] and n > 0 and ns.ZoneName(id) then extra[#extra + 1] = id end
            end
            table.sort(extra, function(x, z) return byMap[x] > byMap[z] end)
            if #extra > 0 then
                local merged = {}
                for _, id in ipairs(zones) do merged[#merged + 1] = id end
                for _, id in ipairs(extra) do merged[#merged + 1] = id end
                zones = merged
            end
        end
        local zcols, zw = Grid(cw, 2, 200)
        local rowBoxes, rowH = {}, 38
        for i, id in ipairs(zones) do
            local b = Acquire("zone", function() return NewZone(content) end)
            local col2 = (i - 1) % zcols
            b:SetPoint("TOPLEFT", 16 + col2 * (zw + 8), -y)
            b:SetWidth(zw)
            b.mapID = id
            b.name:SetText(ns.ZoneName(id))
            local info
            if seen[id] == "learned" then
                info = L["Recorded by you"]
            elseif r.type == "skin" then
                local lv = ns.Data.ZoneLevels[id]
                info = lv and L["Level %s"]:format(lv[1] .. "-" .. lv[2]) or ""
                local n = byMap and byMap[id]
                if n then info = info .. "  ·  " .. L["%d places skinned"]:format(n) end
            elseif r.type == "fish" then
                info = L["Fishing min. %d"]:format(math.max(ns.Data.FishZoneSkill[id] or 1, r.req))
                local n = byMap and byMap[id]
                if n then info = info .. "  ·  " .. L["%d fishing spots"]:format(n) end
            else
                info = ns.ZoneName(ns.Data.Continent(id) == "KA" and ns.Data.KALIMDOR_ID or ns.Data.EASTERN_ID)
                local n = byMap and byMap[id]
                if n then info = info .. "  ·  " .. L["%d spawn points"]:format(n) end
            end
            -- No known point in this zone: say so instead of a silent, unclickable box
            if byMap and not byMap[id] then info = info .. "  ·  " .. HEX.dim .. L["no known point"] .. "|r" end
            b.info:SetText(info)
            -- Zones with points: click shows them on the world map (only this zone)
            b.res = r
            b.clickable = byMap and (byMap[id] or 0) > 0
            b.active = b.clickable and SM:IsShowing(r, id)
            b:EnableMouse(b.clickable and true or false)
            b.map:SetShown(b.clickable and true or false)
            b.map:SetAlpha(b.active and 1 or 0.6)
            b:SetBackdropBorderColor(b.active and A[1] or P.border[1], b.active and A[2] or P.border[2], b.active and A[3] or P.border[3], 1)
            -- Boxes of a line share the height of the tallest one
            rowBoxes[#rowBoxes + 1] = b
            rowH = math.max(rowH, b:Needed())
            if col2 == zcols - 1 or i == #zones then
                for _, rb in ipairs(rowBoxes) do rb:SetHeight(rowH) end
                y = y + rowH + 6
                rowBoxes, rowH = {}, 38
            end
        end
    end
    y = y + 10

    content:SetHeight(y)
    self:DetailScroll()
end

-- Recipe sheet (crafting tabs): status, where to get it, ingredients to gather
-- Levelling guide of a crafting profession: route from the current skill to 300 (Modules/Guide.lua)
function Window:BuildGuideDetail(r, content, cw, y)
    local G = ns.Guide
    local prof = r.type
    if not ns.IS_CRAFT[prof] then return self:BuildGatherGuideDetail(r, content, cw, y) end
    local steps, ranks, stopAt, start, learned = G:Plan(prof)
    local set = ns.db.profile.guide

    local typeFs = Acquire("title", function() return Text(content, 12, MUTED) end)
    typeFs:SetPoint("TOPLEFT", 16, -y)
    typeFs:SetText(L["PROF_" .. prof]:upper())
    local nameFs = Acquire("bigname", function() return Text(content, 22) end)
    nameFs:SetPoint("TOPLEFT", 16, -(y + 16))
    nameFs:SetWidth(cw)
    nameFs:SetHeight(0)
    nameFs:SetText(L["Levelling guide"])
    nameFs:SetTextColor(A[1], A[2], A[3])
    y = y + 24 + math.ceil(nameFs:GetStringHeight() or 24) + 4

    local function Hint(text, indent, color)
        local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
        hint:SetPoint("TOPLEFT", indent or 16, -y)
        hint:SetWidth(cw - ((indent or 16) - 16))
        hint:SetText(text)
        local c = color or MUTED
        hint:SetTextColor(c[1], c[2], c[3])
        y = y + math.max(18, math.ceil(hint:GetStringHeight() or 14) + 6)
    end
    local function PinRow(text, mapID, x, yy, label, purpose)
        local row = Acquire("vendor", function() return NewVendorRow(content) end)
        row:SetPoint("TOPLEFT", 28, -y)
        row:SetWidth(cw - 12)
        row.mapID, row.x, row.y, row.label, row.purpose = mapID, x, yy, label, purpose
        row.map:SetAlpha((mapID and x) and 1 or 0.3)
        row.text:SetText(text)
        y = y + row:Fit() + 2
    end
    local function Price(copper, est) return (est and "\226\137\136 " or "") .. ns.FormatMoney(math.floor(copper + 0.5)) end

    if not steps then
        Hint(L["Learn this profession to get its levelling guide."])
        return y
    end
    if not learned then self:GuideLearnRow(prof, content, cw, y, Hint, PinRow) end

    -- Totals
    local crafts, total = 0, 0
    for _, st in ipairs(steps) do crafts, total = crafts + st.crafts, total + st.cost + (st.learn or 0) end
    local stats = {
        { L["Your level"], learned and tostring(start) or "-", P.text },
        { L["Target"], tostring(stopAt or 300), stopAt and ns.BAND.red or P.text },
        { L["Crafts"], "\226\137\136 " .. crafts, P.text },
        { L["Estimated cost"], ns.FormatMoney(math.floor(total + 0.5)), P.text },
    }
    local cols, sw = Grid(cw, #stats, 140)
    for i, st in ipairs(stats) do
        local b = Acquire("stat", function() return NewStat(content) end)
        local c, row = (i - 1) % cols, math.floor((i - 1) / cols)
        b:SetPoint("TOPLEFT", 16 + c * (sw + 8), -(y + row * 58))
        b:SetWidth(sw)
        b.label:SetText(st[1])
        b.value:SetText(st[2])
        b.value:SetTextColor(st[3][1], st[3][2], st[3][3])
    end
    y = y + math.ceil(#stats / cols) * 58 + 4
    local PRIO = { cost = L["Lowest cost"], balanced = L["Balanced"], speed = L["Fastest"] }
    Hint(L["Priority: %s - Auction prices: %s - Gathered: %s"]:format(PRIO[set.priority] or "?", G.SourceName(),
        set.gathered == "free" and L["free"] or L["at auction price"]))
    Hint(L["Estimates: the chance of a point follows the players' formula (orange 100%, then down to 0 at grey). Change the settings in the options."])
    Hint(L["Crafts and reagents are counted to reach each step 9 times out of 10, not only on average. The total leaves out what is already in your bags or bank."])
    if (G.bonus or 0) > 0 then Hint(L["%s: +%s%% chance of a point (Legacy perk)."]:format(ns.GetSpellName(1225451) or "Working Overtime", G.bonus)) end

    if #steps == 0 and not stopAt then
        Hint(L["Maximum skill reached."], nil, P.text)
        return y
    end

    -- Steps, with the ranks to train inserted where the route crosses them
    y = SectionTitle(content, y + 4, L["Steps"])
    if prof == "poison" and not learned then self:RogueSteps("poison", learned, Hint, PinRow) end
    self:SpecSteps(prof, Hint, PinRow)
    local ri = 1
    for _, st in ipairs(steps) do
        while ranks[ri] and ranks[ri] < st.to do
            -- Next rank: trainer, book or quest, with a pin on where to go
            local text, loc = ns.Crafts:TrainerStep(prof, true, ranks[ri])
            Hint(HEX.light .. ranks[ri] .. "|r  " .. (text or rawget(L, "TRAINER_" .. ranks[ri]) or ""), nil, A)
            if not self:RankQuestSteps(prof, ranks[ri], Hint, PinRow) and loc then
                PinRow(HEX.text .. loc[1] .. "|r  " .. HEX.muted .. ns.ZoneName(loc[2]) .. "|r", loc[2], loc[3], loc[4], loc[1], L["PROF_" .. prof])
            end
            ri = ri + 1
        end
        local c = st.c
        local row = Acquire("recipe", function() return NewRecipeRow(content) end)
        row:SetPoint("TOPLEFT", 16, -y)
        row:SetWidth(cw)
        row.itemID = c.product
        row.icon:SetSize(20, 20)
        row.icon:SetTexture(c.product and ns.GetItemIcon(c.product) or (ns.GetSpellIcon and ns.GetSpellIcon(c.spell)))
        local name = ns.GetSpellName(c.spell) or (c.product and ns.GetItemInfo(c.product)) or ("#" .. c.spell)
        local current = start >= st.from and start < st.to
        row.name:SetText((current and HEX.light or HEX.text) .. st.from .. " - " .. st.to .. "|r  " .. name
            .. "\n" .. HEX.muted .. L["%d crafts"]:format(st.crafts) .. " - " .. Price(st.cost, c.estimate)
            .. ((st.resale or 0) > 0 and (" - " .. L["resold to a vendor: %s"]:format(ns.FormatMoney(math.floor(st.resale + 0.5)))) or "") .. "|r")
        local entry = c.entry
        row.link:SetText(entry and (L["Open its sheet"] .. " \194\187") or "")
        row.go = entry and function() Window:Select(entry) end or nil
        y = y + row:Fit() + 2
        if current then row:SetBackdropBorderColor(A[1], A[2], A[3], 1) end
        -- How to get the recipe when it is not known yet
        if not c.known and c.how == "vendor" and c.where then
            local v = c.where
            -- Vendor found only inside a dungeon or a battleground: said on the step
            local inside = v.npc and ns.INSIDE_VENDORS and ns.INSIDE_VENDORS[v.npc]
            local where = ns.ZoneName(v.map) .. (inside == "dungeon" and (" - " .. L["inside a dungeon"])
                or inside == "battleground" and (" - " .. L["inside a battleground"]) or "")
            PinRow(L["Buy the recipe"] .. ns.COLON .. HEX.text .. v.name .. "|r  " .. HEX.muted .. where .. "|r"
                .. ((st.learn or 0) > 0 and ("  " .. ns.FormatMoney(st.learn)) or ""), v.map, v.x, v.y, v.name, L["PROF_" .. prof] .. " - " .. name)
        elseif not c.known and c.how == "trainer" then
            local t = c.where
            if t and t.map then
                PinRow(L["Learn it at the trainer"] .. ns.COLON .. HEX.text .. t.name .. "|r  " .. HEX.muted .. ns.ZoneName(t.map) .. "|r",
                    t.map, t.x, t.y, t.name, L["PROF_" .. prof] .. " - " .. name)
            else
                Hint(L["Learn it at the trainer"], 28)
            end
        end
        -- Reagents of the step
        for j = 1, #c.reagents, 2 do
            local id, n = c.reagents[j], c.reagents[j + 1] * st.crafts
            local u = G.Unit(id)
            local parts = {}
            if u.gathered then parts[#parts + 1] = L["gathered"] end
            if u.ah then parts[#parts + 1] = L["AH"] .. " " .. ns.FormatMoney(math.floor(u.ah * n + 0.5)) end
            if u.vendor then parts[#parts + 1] = L["Vendor"] .. " " .. Price(u.vendor * n, select(2, G.VendorPrice(id))) end
            if #parts == 0 then parts[#parts + 1] = L["price unknown"] end
            Hint(n .. " x " .. (ns.GetItemInfo(id) or ("#" .. id)) .. "  " .. HEX.muted .. table.concat(parts, " - ") .. "|r", 40, P.text)
        end
        y = y + 4
    end
    if stopAt then
        Hint(L["No recipe you can get gives a point from skill %d: the next ones are not obtainable yet (drop, quest, unknown source)."]:format(stopAt), nil, ns.BAND.red)
    end

    -- Shopping list of the whole route
    local list, sum = G.Shopping(steps)
    if #list > 0 then
        y = SectionTitle(content, y + 6, L["Shopping list"])
        for _, it in ipairs(list) do
            local u = it.unit
            local parts = {}
            if u.gathered then parts[#parts + 1] = L["gathered"] end
            if u.ah then parts[#parts + 1] = L["AH"] .. " " .. ns.FormatMoney(math.floor(u.ah * it.count + 0.5)) end
            if u.vendor then parts[#parts + 1] = L["Vendor"] .. " " .. Price(u.vendor * it.count, select(2, G.VendorPrice(it.id))) end
            if #parts == 0 then parts[#parts + 1] = L["price unknown"] end
            if it.have > 0 then parts[#parts + 1] = L["%d already in your bags or bank"]:format(it.have) end
            Hint(it.count .. " x " .. (ns.GetItemInfo(it.id) or ("#" .. it.id)) .. "  " .. HEX.muted .. table.concat(parts, " - ") .. "|r", 28, P.text)
        end
        Hint(L["Total"] .. ns.COLON .. ns.FormatMoney(math.floor(sum + 0.5)), 28, P.text)
    end
    return y
end

-- Profession not learned yet: where to learn it (nearest trainer of the player's faction first)
local QUEST_DONE = "|TInterface\\RaidFrame\\ReadyCheck-Ready:14:14|t "
local QUEST_WAIT = "|TInterface\\RaidFrame\\ReadyCheck-Waiting:14:14|t "
local QUEST_NEXT = "|TInterface\\ChatFrame\\ChatFrameExpandArrow:14:14|t "

-- Quest log state of the rogue chain quests: "done", "ready" (objectives complete), "log" (accepted) or nil
local function QuestDone(id)
    if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then return C_QuestLog.IsQuestFlaggedCompleted(id) end
    if IsQuestFlaggedCompleted then return IsQuestFlaggedCompleted(id) end
    if GetQuestsCompleted then local t = {} GetQuestsCompleted(t) return t[id] and true or false end
    return false
end
-- Quest log entries by quest ID and by title (the title catches a client whose quest IDs differ)
-- Both the modern C_QuestLog API and the classic GetQuestLogTitle API are read, whichever the client has
local function QuestLogEntries()
    local byID, byTitle = {}, {}
    local function Add(questID, title, ready, goals)
        local e = { ready = ready and true or false, goals = goals or {} }
        if questID and questID > 0 then byID[questID] = e end
        if title then byTitle[title] = e end
    end
    local function Goals(questID, index)
        local goals = {}
        if questID and C_QuestLog and C_QuestLog.GetQuestObjectives then
            local ok, list = pcall(C_QuestLog.GetQuestObjectives, questID)
            if ok and type(list) == "table" then
                for _, o in ipairs(list) do
                    if o.text and o.text ~= "" then goals[#goals + 1] = { text = o.text, done = o.finished and true or false } end
                end
                if #goals > 0 then return goals end
            end
        end
        if index and GetNumQuestLeaderBoards and GetQuestLogLeaderBoard then
            for j = 1, GetNumQuestLeaderBoards(index) or 0 do
                local text, _, finished = GetQuestLogLeaderBoard(j, index)
                if text and text ~= "" then goals[#goals + 1] = { text = text, done = finished and true or false } end
            end
        end
        return goals
    end
    local function Ready(questID, isComplete)
        if isComplete == 1 or isComplete == true then return true end
        if questID and C_QuestLog then
            if C_QuestLog.ReadyForTurnIn then local ok, r = pcall(C_QuestLog.ReadyForTurnIn, questID) if ok and r then return true end end
            if C_QuestLog.IsComplete then local ok, r = pcall(C_QuestLog.IsComplete, questID) if ok and r then return true end end
        end
        return false
    end
    if C_QuestLog and C_QuestLog.GetInfo and C_QuestLog.GetNumQuestLogEntries then
        for i = 1, C_QuestLog.GetNumQuestLogEntries() or 0 do
            local info = C_QuestLog.GetInfo(i)
            if info and not info.isHeader then
                Add(info.questID, info.title, Ready(info.questID, info.isComplete), Goals(info.questID, i))
            end
        end
    elseif GetNumQuestLogEntries and GetQuestLogTitle then
        for i = 1, GetNumQuestLogEntries() or 0 do
            local title, _, _, isHeader, _, isComplete, _, questID = GetQuestLogTitle(i)
            if title and not isHeader then Add(questID, title, Ready(questID, isComplete), Goals(questID, i)) end
        end
    end
    return byID, byTitle
end

-- State of every quest of a chain; a later quest done or accepted means the earlier ones are done
function Window:RogueChainState(chain)
    local byID, byTitle = QuestLogEntries()
    local states, later, loc = {}, false, GetLocale()
    for i = #chain, 1, -1 do
        local q = chain[i]
        local e = byID[q.id] or byTitle[q.names[loc] or q.names.enUS]
        if later or QuestDone(q.id) then
            states[i] = { state = "done" }
            later = true
        elseif e then
            states[i] = { state = e.ready and "ready" or "log", goals = e.goals }
            later = true
        else
            states[i] = {}
        end
    end
    return states
end

-- Quests of a guide step, quest by quest: what to do, who gives it, who to bring it back to, and where the player
-- stands (done, in the quest log with the objectives, ready to hand in, next to take)
-- title: heading line (nil: none); pre: extra first step (rogue Pick Lock at a trainer) returning true when shown
function Window:QuestSteps(chain, title, Hint, PinRow, pre, indent)
    if not chain or #chain == 0 then return end
    indent = indent or 0
    local loc = GetLocale()
    local function N(t) return t[loc] or t.enUS end
    local function Where(npc) return HEX.text .. N(npc.names) .. "|r  " .. HEX.muted .. ns.ZoneName(npc.map) .. "|r" end
    local states = self:RogueChainState(chain)
    local doneCount = 0
    for i = 1, #chain do if states[i].state == "done" then doneCount = doneCount + 1 end end
    local count = HEX.muted .. L["%d/%d quests done"]:format(doneCount, #chain) .. "|r"
    if title then Hint(HEX.light .. title .. "|r  " .. count, 16 + indent, A) end
    local green, yellow = ns.BAND.green[4], ns.BAND.yellow[4]
    local n, current = 0, nil
    if pre then
        n = n + 1
        current = pre(n, 28 + indent) or nil
    end
    for i, q in ipairs(chain) do
        n = n + 1
        local st = states[i]
        local name = N(q.names)
        if st.state == "done" then
            Hint(QUEST_DONE .. "|c" .. green .. n .. ". " .. name .. "|r  " .. HEX.dim .. L["Completed"] .. "|r", 28 + indent)
        else
            local isNext = not current
            current = true
            local tag = st.state == "ready" and ("|c" .. green .. L["Ready to hand in"] .. "|r")
                or st.state == "log" and (HEX.light .. L["In your quest log"] .. "|r")
                or isNext and ("|c" .. yellow .. L["Next quest"] .. "|r") or ""
            Hint((isNext and QUEST_NEXT or "") .. HEX.text .. n .. ". " .. name .. "|r" .. (tag ~= "" and ("  " .. tag) or ""), 28 + indent)
            if st.goals and #st.goals > 0 then
                for _, g in ipairs(st.goals) do
                    Hint((g.done and (QUEST_DONE .. "|c" .. green) or (QUEST_WAIT .. HEX.text)) .. g.text .. "|r", 40 + indent)
                end
            else
                Hint(N(q.goals), 40 + indent)
            end
            if not st.state then
                PinRow(L["Given by"] .. ns.COLON .. Where(q.from), q.from.map, q.from.x, q.from.y, N(q.from.names), name)
            end
            PinRow(L["Hand in to"] .. ns.COLON .. Where(q.to), q.to.map, q.to.x, q.to.y, N(q.to.names), name)
        end
    end
    return doneCount == #chain
end

-- First step of the rogue guides: the quests that give Poisons (and Instant Poison), or the first lockpicking quests
-- (after Pick Lock at a rogue trainer)
function Window:RogueSteps(kind, learned, Hint, PinRow)
    local chains = ns.ROGUE_CHAINS and ns.ROGUE_CHAINS[kind]
    local chain = chains and chains[UnitFactionGroup("player") == "Horde" and "H" or "A"]
    if not chain then return end
    local title = (kind == "poison" and L["Before you start: learn Poisons (from level %d)"]
        or L["Before you start: first lockpicking quests (from level %d)"]):format(chains.level)
    local pre
    if kind == "lock" and not learned then
        pre = function(n, indent)
            Hint(QUEST_NEXT .. HEX.text .. n .. ". " .. L["Pick Lock is learned from a rogue trainer at level %d."]:format(16) .. "|r", indent)
            local t = ns.Crafts:Trainers({ type = "poison" })[1]
            if t and t.map then
                PinRow(HEX.text .. t.name .. "|r  " .. HEX.muted .. ns.ZoneName(t.map) .. "|r", t.map, t.x, t.y, t.name, L["PROF_lock"])
            end
            return true
        end
    end
    self:QuestSteps(chain, title, Hint, PinRow, pre)
    if kind == "poison" then Hint(L["The last quest teaches Poisons and Instant Poison."], 28, ns.BAND.yellow) end
end

-- Artisan rank given by a quest (last quest ID of the chain, by faction)
local RANK_QUESTS = {
    fish = { [225] = { A = 6607, H = 6607 } },
    cook = { [225] = { A = 6610, H = 6610 } },
    fa = { [225] = { A = 6624, H = 6622 } },
}
function Window:RankQuestSteps(prof, rank, Hint, PinRow)
    local t = RANK_QUESTS[prof] and RANK_QUESTS[prof][rank]
    local last = t and t[UnitFactionGroup("player") == "Horde" and "H" or "A"]
    local chain = last and ns.QUEST_CHAINS and ns.QUEST_CHAINS[last]
    if not chain then return false end
    self:QuestSteps(chain, nil, Hint, PinRow)
    return true
end

-- Specializations open to the player now: each option with its quests (one choice, final)
function Window:SpecSteps(prof, Hint, PinRow)
    local specs = ns.Crafts:Specializations(prof)
    if not specs then return end
    Hint(HEX.light .. L["Specialization"] .. ns.COLON .. L["choose one (final)"] .. "|r", nil, A)
    for _, o in ipairs(specs) do
        local chain = o.questID and ns.QUEST_CHAINS and ns.QUEST_CHAINS[o.questID]
        if chain then
            self:QuestSteps(chain, o.name .. "  " .. HEX.muted .. L["from level %d"]:format(o.level) .. "|r", Hint, PinRow, nil, 12)
        end
    end
end

-- Quest log changes redraw an open levelling guide (at most once a second)
do
    local qf, pending = CreateFrame("Frame"), nil
    for _, e in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED" }) do pcall(qf.RegisterEvent, qf, e) end
    qf:SetScript("OnEvent", function()
        if pending then return end
        pending = true
        C_Timer.After(1, function()
            pending = nil
            local f = Window.frame
            if not (f and f:IsShown() and type(state.sel) == "string" and state.sel:find("^guide_")) then return end
            -- Redraw only when a chain quest changed (QUEST_LOG_UPDATE also fires on every kill or loot)
            local sig, side = {}, UnitFactionGroup("player") == "Horde" and "H" or "A"
            local chains = {}
            for _, kind in ipairs({ "poison", "lock" }) do
                chains[#chains + 1] = ns.ROGUE_CHAINS and ns.ROGUE_CHAINS[kind] and ns.ROGUE_CHAINS[kind][side] or {}
            end
            for _, c in pairs(ns.QUEST_CHAINS or {}) do chains[#chains + 1] = c end
            for _, chain in ipairs(chains) do
                for i, st in ipairs(Window:RogueChainState(chain)) do
                    sig[#sig + 1] = chain[i].id .. (st.state or "-")
                    for _, g in ipairs(st.goals or {}) do sig[#sig + 1] = g.text .. (g.done and "1" or "0") end
                end
            end
            sig = table.concat(sig, ";")
            if sig ~= Window.rogueSig then
                Window.rogueSig = sig
                Window:Refresh(true)
            end
        end)
    end)
end

function Window:GuideLearnRow(prof, content, cw, y, Hint, PinRow)
    local loc
    -- Rogue skills: how to get them is the first step of the guide (Window:RogueSteps)
    if ns.CLASS_SKILL[prof] then return end
    Hint(L["You do not know this profession yet: learn it from a trainer (Apprentice), then follow the steps."], nil, ns.BAND.yellow)
    if ns.IS_CRAFT[prof] then
        local t = ns.Crafts:Trainers({ type = prof, req = 1 })[1]
        if t and t.map then loc = { t.name, t.map, t.x, t.y } end
    else
        local _, l = ns.Tracker:RankStep(prof, 0)
        loc = l
    end
    if loc and loc[2] then
        PinRow(HEX.text .. loc[1] .. "|r  " .. HEX.muted .. ns.ZoneName(loc[2]) .. "|r", loc[2], loc[3], loc[4], loc[1], L["PROF_" .. prof])
    end
end

-- Levelling guide of a gathering profession: what to gather and where, skill by skill (Guide:PlanGather)
function Window:BuildGatherGuideDetail(r, content, cw, y)
    local G = ns.Guide
    local prof = r.type
    local steps, ranks, start, learned = G:PlanGather(prof)

    local typeFs = Acquire("title", function() return Text(content, 12, MUTED) end)
    typeFs:SetPoint("TOPLEFT", 16, -y)
    typeFs:SetText(L["PROF_" .. prof]:upper())
    local nameFs = Acquire("bigname", function() return Text(content, 22) end)
    nameFs:SetPoint("TOPLEFT", 16, -(y + 16))
    nameFs:SetWidth(cw)
    nameFs:SetHeight(0)
    nameFs:SetText(L["Levelling guide"])
    nameFs:SetTextColor(A[1], A[2], A[3])
    y = y + 24 + math.ceil(nameFs:GetStringHeight() or 24) + 4

    local function Hint(text, indent, color)
        local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
        hint:SetPoint("TOPLEFT", indent or 16, -y)
        hint:SetWidth(cw - ((indent or 16) - 16))
        hint:SetText(text)
        local c = color or MUTED
        hint:SetTextColor(c[1], c[2], c[3])
        y = y + math.max(18, math.ceil(hint:GetStringHeight() or 14) + 6)
    end
    local function PinRow(text, mapID, x, yy, label, purpose)
        local row = Acquire("vendor", function() return NewVendorRow(content) end)
        row:SetPoint("TOPLEFT", 28, -y)
        row:SetWidth(cw - 12)
        row.mapID, row.x, row.y, row.label, row.purpose = mapID, x, yy, label, purpose
        row.map:SetAlpha((mapID and x) and 1 or 0.3)
        row.text:SetText(text)
        y = y + row:Fit() + 2
    end
    if not learned then self:GuideLearnRow(prof, content, cw, y, Hint, PinRow) end
    -- Totals
    local gathers = 0
    for _, st in ipairs(steps) do gathers = gathers + (st.gathers or 0) end
    local stats = {
        { L["Your level"], learned and tostring(start) or "-", P.text },
        { L["Target"], "300", P.text },
    }
    if prof ~= "fish" then
        local label = prof == "skin" and L["Beasts to skin"] or prof == "lock" and L["Locks to pick"] or L["Gathers"]
        stats[#stats + 1] = { label, "\226\137\136 " .. gathers, P.text }
    end
    local cols, sw = Grid(cw, #stats, 140)
    for i, st in ipairs(stats) do
        local b = Acquire("stat", function() return NewStat(content) end)
        local c, row = (i - 1) % cols, math.floor((i - 1) / cols)
        b:SetPoint("TOPLEFT", 16 + c * (sw + 8), -(y + row * 58))
        b:SetWidth(sw)
        b.label:SetText(st[1])
        b.value:SetText(st[2])
        b.value:SetTextColor(st[3][1], st[3][2], st[3][3])
    end
    y = y + math.ceil(#stats / cols) * 58 + 4
    if prof == "fish" then
        Hint(L["Fishing: the chance of a point depends on your skill only; the zones are the ones fished without losing catches."])
    elseif prof == "skin" then
        Hint(L["Skinning: beasts of the highest level you can skin always give a point (orange)."])
    else
        Hint(L["Zones: the one with the most spawn points for the resource, on your continent first. Estimates: the chance of a point follows the players' formula."])
    end
    if (G.bonus or 0) > 0 and prof ~= "fish" then Hint(L["%s: +%s%% chance of a point (Legacy perk)."]:format(ns.GetSpellName(1225451) or "Working Overtime", G.bonus)) end
    if #steps == 0 then
        Hint(L["Maximum skill reached."], nil, P.text)
        return y
    end

    -- Skinning brackets of the data (to open the sheet of the beasts of a level)
    local function SkinEntry(level)
        for _, e in ipairs(ns.Data.Resources) do
            if e.type == "skin" and not e.group and e.minLvl and level >= e.minLvl and level <= e.maxLvl then return e end
        end
    end

    y = SectionTitle(content, y + 4, L["Steps"])
    if prof == "lock" and (not learned or start < 100) then self:RogueSteps("lock", learned, Hint, PinRow) end
    local ri = 1
    for _, st in ipairs(steps) do
        while ranks[ri] and ranks[ri] < st.to do
            local text, loc = ns.Tracker:RankStep(prof, ranks[ri])
            Hint(HEX.light .. ranks[ri] .. "|r  " .. (text or ""), nil, A)
            if not self:RankQuestSteps(prof, ranks[ri], Hint, PinRow) and loc and loc[2] then
                PinRow(HEX.text .. loc[1] .. "|r  " .. HEX.muted .. ns.ZoneName(loc[2]) .. "|r", loc[2], loc[3], loc[4], loc[1], L["PROF_" .. prof])
            end
            ri = ri + 1
        end
        local res = st.r or SkinEntry(st.level)
        local row = Acquire("recipe", function() return NewRecipeRow(content) end)
        row:SetPoint("TOPLEFT", 16, -y)
        row:SetWidth(cw)
        local item = res and (res.item or (res.gives and res.gives[1]))
        row.itemID = item
        row.icon:SetSize(20, 20)
        row.icon:SetTexture((item and ns.GetItemIcon(item)) or (res and res.icon) or 134400)
        local name
        if prof == "skin" then
            name = L["Beasts level %d-%d"]:format(st.minLevel, st.level)
        else
            name = EntryName(st.r)
        end
        -- Lockboxes: from Pick Pocket (the client's own spell name)
        local where = st.zone and ns.ZoneName(st.zone) or (st.r and st.r.pick and (ns.GetSpellName(921) or "?")) or "?"
        if (st.points or 0) > 0 then where = where .. " (" .. L["%d spawn points"]:format(st.points) .. ")" end
        if st.gathers then
            local fmt = prof == "skin" and L["%d beasts"] or prof == "lock" and L["%d locks"] or L["%d gathers"]
            where = where .. " - " .. fmt:format(st.gathers)
        end
        local current = learned and start >= st.from and start < st.to
        row.name:SetText((current and HEX.light or HEX.text) .. st.from .. " - " .. st.to .. "|r  " .. name .. "\n" .. HEX.muted .. where .. "|r")
        row.link:SetText(res and (L["Open its sheet"] .. " \194\187") or "")
        row.go = res and function() Window:Select(res) end or nil
        y = y + row:Fit() + 2
        if current then row:SetBackdropBorderColor(A[1], A[2], A[3], 1) end
        y = y + 4
    end
    return y
end

function Window:BuildRecipeDetail(r, content, cw, y)
    local C = ns.Crafts
    local _, col = RecipeBand(r)
    local known = C:IsKnown(r)
    local rank, max = FG:Skill(r.type)

    local typeFs = Acquire("title", function() return Text(content, 12, MUTED) end)
    typeFs:SetPoint("TOPLEFT", 16, -y)
    typeFs:SetText(L["PROF_" .. r.type]:upper())
    local nameFs = Acquire("bigname", function() return Text(content, 22) end)
    nameFs:SetPoint("TOPLEFT", 16, -(y + 16))
    nameFs:SetWordWrap(true)
    nameFs:SetWidth(cw)
    nameFs:SetHeight(0)
    nameFs:SetText(EntryName(r))
    local qc = QualityColor(r)
    nameFs:SetTextColor(qc[1], qc[2], qc[3])
    local nh = math.ceil(nameFs:GetStringHeight() or 24)
    nameFs:SetHeight(nh)
    y = y + 24 + nh + 4

    local status = (known and L["Known"]) or (known == false and L["Not known"]) or "?"
    local stats = {
        { L["Required skill"], (r.req or 0) > 0 and tostring(r.req) or "?", (r.req or 0) > 0 and col or MUTED },
        { L["Your level"], rank and (rank .. "/" .. max) or L["Not learned"], P.text },
        { L["Recipe"], status, known and ns.BAND.grey or (known == false and ns.BAND.green or MUTED) },
    }
    -- Chance of a skill point: only for a recipe the character knows (it can be crafted)
    if r.levels and known then
        local diff = rank and ns.Crafts.Difficulty(r.levels, rank)
        if diff then stats[#stats + 1] = { L["Chance of a point"], TierText(r.levels, diff, rank), ns.BAND[diff] } end
    end
    local cols, sw = Grid(cw, #stats, 160)
    for i, s in ipairs(stats) do
        local b = Acquire("stat", function() return NewStat(content) end)
        local c, row = (i - 1) % cols, math.floor((i - 1) / cols)
        b:SetPoint("TOPLEFT", 16 + c * (sw + 8), -(y + row * 58))
        b:SetWidth(sw)
        b.label:SetText(s[1])
        b.value:SetText(s[2])
        b.value:SetTextColor(s[3][1], s[3][2], s[3][3])
    end
    y = y + math.ceil(#stats / cols) * 58 + 4

    -- The recipe item itself (tooltip on hover)
    local head = Acquire("recipe", function() return NewRecipeRow(content) end)
    head:SetPoint("TOPLEFT", 16, -y)
    head:SetWidth(cw)
    head.itemID = r.item
    head.go = nil
    head.link:SetText("")
    head.icon:SetSize(20, 20)
    head.icon:SetTexture(r.item and ns.GetItemIcon(r.item) or (r.spell and ns.GetSpellIcon and ns.GetSpellIcon(r.spell)) or r.icon)
    head.name:SetText(ns.Hex(QualityColor(r)) .. EntryName(r) .. "|r")
    y = y + head:Fit() + 8

    local function Hint(text, indent)
        local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
        hint:SetPoint("TOPLEFT", indent or 16, -y)
        hint:SetWidth(cw - ((indent or 16) - 16))
        hint:SetText(text)
        y = y + math.max(18, math.ceil(hint:GetStringHeight() or 14) + 6)
    end

    local note = C:NamesakeNote(r)
    if note then Hint(HEX.light .. note .. "|r") end

    -- Where to get it: vendors (player's faction first), then drops and world objects
    y = SectionTitle(content, y, L["Where to get it"])
    local vendors, hidden = C:Vendors(r, state.faction)
    local recipeName = EntryName(r)
    local mine = UnitFactionGroup("player")
    local quests, drops = C:Recorded(r, "quests"), C:Recorded(r, "drops")

    -- Kinds of source first (catalogue + what was recorded in game)
    local SOURCE = { T = "Profession trainer", V = "Vendor", D = "Drop", C = "Chest", Q = "Quest", F = "Fishing", P = "Pickpocketing",
        E = "Crafted by an engineer", G = "Gift to returning engineers" }
    local kindsText = {}
    local kinds = C:SourceKinds(r)
    for k in kinds:gmatch(".") do if SOURCE[k] then kindsText[#kindsText + 1] = L[SOURCE[k]] end end
    Hint(HEX.text .. L["Sources"] .. ns.COLON .. "|r" .. (#kindsText > 0 and table.concat(kindsText, ", ") or L["not known yet"]), 28)

    -- One line with a map pin, and an optional detail line under it
    local function SourceRow(text, mapID, x, yy, label, purpose, detail)
        local row = Acquire("vendor", function() return NewVendorRow(content) end)
        row:SetPoint("TOPLEFT", 28, -y)
        row:SetWidth(cw - 12)
        row.mapID, row.x, row.y = mapID, x, yy
        row.label, row.purpose = label, purpose
        row.map:SetAlpha((mapID and x) and 1 or 0.3)
        row.text:SetText(text)
        y = y + row:Fit()
        if detail and detail ~= "" then
            local info = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
            info:SetPoint("TOPLEFT", 50, -y)
            info:SetWidth(cw - 34)
            info:SetText(detail)
            y = y + math.max(18, math.ceil(info:GetStringHeight() or 14) + 4)
        end
        y = y + 2
    end
    local function Where(mapID, x, yy)
        return HEX.muted .. (mapID and ns.ZoneName(mapID) or "?") .. "|r" .. (x and ("  " .. HEX.text .. ("%.1f, %.1f"):format(x, yy) .. "|r") or "")
    end
    local function FactionName(f) return f and (f == "Horde" and (FACTION_HORDE or "Horde") or (FACTION_ALLIANCE or "Alliance")) or nil end

    -- Vendors (player's faction first), with what was read there: price, limited stock, date of the visit
    for _, v in ipairs(vendors) do
        local fac = FactionName(v.faction)
        local c = (v.faction and v.faction ~= mine) and HEX.dim or HEX.text
        local parts = {}
        if v.recorded then
            if v.price and v.price > 0 then parts[#parts + 1] = ns.FormatMoney(v.price) end
            if v.limited then parts[#parts + 1] = L["Limited stock"] end
            if v.seen then parts[#parts + 1] = L["Seen on %s"]:format(date("%d/%m/%Y", v.seen)) end
        end
        SourceRow(c .. v.name .. "|r  " .. HEX.muted .. (v.map and ns.ZoneName(v.map) or "?") .. (fac and (" · " .. fac) or "") .. "|r"
            .. (v.x and ("  " .. HEX.text .. ("%.1f, %.1f"):format(v.x, v.y) .. "|r") or ""),
            v.map, v.x, v.y, v.name, L["Sells %s"]:format(recipeName), table.concat(parts, "  ·  "))
    end
    if hidden > 0 then Hint(L["%d vendors of the other faction (Vendor faction filter)."]:format(hidden), 28) end
    -- Taught by the profession trainers: the nearest ones of the player's faction (or neutral)
    if r.trainer and not r.seen then
        local shown, other = 0, 0
        for _, tr in ipairs(C:Trainers(r)) do
            if tr.faction ~= "" and tr.faction ~= (mine == "Horde" and "H" or "A") then
                other = other + 1
            elseif shown < 4 then
                shown = shown + 1
                local fac = FactionName(tr.faction == "H" and "Horde" or tr.faction == "A" and "Alliance" or nil)
                SourceRow(HEX.text .. tr.name .. "|r  " .. HEX.muted .. (tr.map and ns.ZoneName(tr.map) or "?") .. (fac and (" · " .. fac) or "") .. "|r"
                    .. (tr.x and ("  " .. HEX.text .. ("%.1f, %.1f"):format(tr.x, tr.y) .. "|r") or ""),
                    tr.map, tr.x, tr.y, tr.name, L["Teaches %s"]:format(recipeName))
            end
        end
        if shown == 0 then Hint(L["At your profession trainer"], 28) end
        if other > 0 then Hint(L["%d trainers of the other faction."]:format(other), 28) end
    end
    -- Quests that gave or offered it (recorded in game)
    for _, q in ipairs(quests) do
        local info = q[2]
        local fac = FactionName(info.faction)
        local detail = {}
        if info.npc then detail[#detail + 1] = L["Given by %s"]:format(info.npc) end
        if fac then detail[#detail + 1] = fac end
        if info.minLevel and info.minLevel > 0 then detail[#detail + 1] = L["Level %s"]:format(info.minLevel) end
        SourceRow(HEX.text .. L["Quest"] .. ns.COLON .. q[1] .. "|r  " .. Where(info.map, info.x, info.y),
            info.map, info.x, info.y, info.npc or q[1], L["Quest"] .. ns.COLON .. q[1], table.concat(detail, " · "))
    end
    -- Monsters and objects that dropped it (recorded in game)
    for _, d in ipairs(drops) do
        local info = d[2]
        local detail = {}
        if info.chance and info.chance > 0 then detail[#detail + 1] = ("%s%%"):format(info.chance) end
        if info.lo and info.lo > 0 then detail[#detail + 1] = L["Level %s"]:format(info.lo == info.hi and info.lo or (info.lo .. "-" .. info.hi)) end
        if info.seen then detail[#detail + 1] = L["Seen on %s"]:format(date("%d/%m/%Y", info.seen)) end
        -- Inside a dungeon: its name, the pin goes to its entrance
        local where = Where(info.map, info.x, info.y)
        local dname = info.dungeon and C_Map and C_Map.GetAreaInfo and C_Map.GetAreaInfo(info.dungeon)
        if dname then where = HEX.text .. dname .. "|r  " .. HEX.muted .. L["Instance entrance: %s"]:format("") .. "|r" .. where end
        SourceRow(HEX.text .. (info.object and (L["Chest"] .. ns.COLON .. d[1]) or (L["Drop"] .. ns.COLON .. d[1])) .. "|r  " .. where,
            info.map, info.x, info.y, d[1], L["Drops %s"]:format(recipeName), table.concat(detail, " · "))
    end
    -- World drop: too many monsters to list
    local dn, lo, hi = C:WorldDrop(r)
    if dn then
        Hint(HEX.text .. L["World drop"] .. ns.COLON .. "|r" .. L["%d monsters, level %d to %d"]:format(dn, lo, hi), 28)
    end
    if r.drop then
        SourceRow(HEX.text .. L["Rare drop"] .. "|r  " .. Where(r.drop), r.drop, nil, nil)
    end
    if r.object then
        local o = r.object
        SourceRow(HEX.text .. L["Found in the world"] .. "|r  " .. Where(o.map, o.x, o.y), o.map, o.x, o.y, recipeName, L["Found in the world"])
    end
    -- What is still missing, and how FieldGuide learns it
    if kinds:find("V", 1, true) and #vendors == 0 and hidden == 0 then
        Hint(L["Sold by a vendor not visited yet: FieldGuide records it when you open their window."], 28)
    end
    if kinds:find("Q", 1, true) and #quests == 0 then
        Hint(L["Quest not recorded yet: FieldGuide records it when a quest offers this recipe."], 28)
    end
    if (kinds:find("D", 1, true) or kinds:find("C", 1, true)) and #drops == 0 and not (r.drop or r.object or dn) then
        Hint(L["Drop not recorded yet: FieldGuide records the monster or chest when you loot this recipe."], 28)
    end
    y = y + 8

    -- Object to craft next to (anvil, forge, cooking fire, iron oven...): nearest known one with a map pin,
    -- and the recipe of the item placing it when players can place it themselves
    local focus, focusName = ns.Crafts.Focus(r.spell)
    if focus then
        y = SectionTitle(content, y, L["Required object"])
        local fmap, fx, fy, fn = ns.Crafts:NearestFocus(focus)
        local fentry, fitem = ns.Crafts.FocusEntry(focus)
        if fmap then
            SourceRow(HEX.text .. focusName .. "|r  " .. Where(fmap, fx, fy), fmap, fx, fy, focusName,
                L["Required object"] .. ns.COLON .. (ns.GetItemInfo(r.product or r.item) or EntryName(r)),
                fn > 1 and L["%d known places"]:format(fn) or nil)
        elseif not fitem then
            Hint(HEX.text .. focusName .. "|r  " .. HEX.muted .. L["No known place yet."] .. "|r", 28)
        end
        if fitem then
            local row = Acquire("recipe", function() return NewRecipeRow(content) end)
            row:SetPoint("TOPLEFT", 16, -y)
            row:SetWidth(cw)
            row.itemID = fitem
            row.icon:SetSize(20, 20)
            row.icon:SetTexture(ns.GetItemIcon(fitem))
            row.name:SetText(HEX.text .. (ns.GetItemInfo(fitem) or focusName) .. "|r\n" .. HEX.muted .. L["Object you can place yourself"] .. "|r")
            local prof = fentry and fentry.type
            row.link:SetText(fentry and (L["View in %s"]:format(L["PROF_" .. prof]) .. " \194\187") or "")
            row.go = fentry and function() Window:Select(fentry) end or nil
            y = y + row:Fit() + 4
        end
        y = y + 4
    end

    -- Reagents of the craft, with where they come from: gathered (link to the gathering sheet), made by a
    -- profession (link to its tab or recipe), smelted (link to the ore) and sold by vendors (pin on the nearest)
    local reagents = r.reagents or {}
    if #reagents > 0 then
        y = SectionTitle(content, y, L["Reagents"])
        local function ItemList(list)
            local t = {}
            for j = 1, #(list or {}), 2 do
                t[#t + 1] = (list[j + 1] > 1 and (list[j + 1] .. " x ") or "") .. (ns.GetItemInfo(list[j]) or ("#" .. list[j]))
            end
            return table.concat(t, ", ")
        end
        for i = 1, #reagents, 2 do
            local id, count = reagents[i], reagents[i + 1]
            local res = ns.Crafts.GatherResource(id)
            local made = not res and ns.Crafts.MadeBy(id)
            local row = Acquire("recipe", function() return NewRecipeRow(content) end)
            row:SetPoint("TOPLEFT", 16, -y)
            row:SetWidth(cw)
            row.itemID = id
            row.icon:SetSize(20, 20)
            row.icon:SetTexture(ns.GetItemIcon(id))
            local text = HEX.muted .. count .. " x|r " .. HEX.text .. (ns.GetItemInfo(id) or ("#" .. id)) .. "|r"
            if res then
                row.link:SetText(L["View in %s"]:format(L["PROF_" .. res.type]) .. " \194\187")
                row.go = function() Window:Select(res) end
            elseif made and made.smelt then
                -- Smelted with Mining: what it is made of, link to the ore vein
                text = text .. "\n" .. HEX.muted .. L["Smelting (%s)"]:format(L["PROF_ore"]) .. ns.COLON .. ItemList(made.reagents) .. "|r"
                local ore = ns.Crafts.SmeltOre(id)
                if ore then
                    row.link:SetText(L["View in %s"]:format(L["PROF_ore"]) .. " \194\187")
                    row.go = function() Window:Select(ore) end
                end
            elseif made then
                -- Made by a crafting profession: its recipe when a recipe item teaches it, else its tab
                text = text .. "\n" .. HEX.muted .. L["PROF_" .. made.prof] .. ns.COLON .. ItemList(made.reagents) .. "|r"
                row.link:SetText(L["View in %s"]:format(L["PROF_" .. made.prof]) .. " \194\187")
                row.go = function()
                    if made.recipe then Window:Select(made.recipe) else Window:OpenTab(made.prof) end
                end
            end
            row.name:SetText(text)
            y = y + row:Fit() + 2
            -- Sold by vendors: the nearest one, with a map pin
            local vname, vmap, vx, vy, vfac, n = ns.Crafts:NearestVendor(id)
            if vname then
                local where = vmap and ns.ZoneName(vmap) or "?"
                local fac = (vfac == "H" and (FACTION_HORDE or "Horde")) or (vfac == "A" and (FACTION_ALLIANCE or "Alliance")) or nil
                SourceRow(HEX.muted .. L["Nearest vendor"] .. ns.COLON .. "|r" .. HEX.text .. vname .. "|r  " .. HEX.muted .. where .. (fac and (" · " .. fac) or "") .. "|r"
                    .. (vx and ("  " .. HEX.text .. ("%.1f, %.1f"):format(vx, vy) .. "|r") or ""),
                    vmap, vx, vy, vname, L["Sells %s"]:format(ns.GetItemInfo(id) or ("#" .. id)),
                    n > 1 and L["Sold by %d vendors"]:format(n) or nil)
            elseif not (res or made) and ns.Crafts.Disenchanted(id) then
                -- The client's own name of the Disenchant spell
                local de = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(13262)) or (GetSpellInfo and GetSpellInfo(13262)) or "Disenchant"
                Hint(de .. " (" .. L["PROF_ench"] .. ")", 28)
            elseif not (res or made) then
                -- Dropped by monsters: the few ones with a map pin, or how many and their levels
                local count, lo, hi, top = ns.Crafts:ReagentDrops(id)
                if count and count <= 5 then
                    for _, m in ipairs(top) do
                        local detail = {}
                        if m[1] > 0 then detail[#detail + 1] = ("%s%%"):format(m[1]) end
                        if m[6] > 0 then detail[#detail + 1] = L["Level %s"]:format(m[6] == m[7] and m[6] or (m[6] .. "-" .. m[7])) end
                        SourceRow(HEX.text .. L["Drop"] .. ns.COLON .. m[2] .. "|r  " .. Where(m[3], m[4], m[5]),
                            m[3], m[4], m[5], m[2], L["Drops %s"]:format(ns.GetItemInfo(id) or ("#" .. id)), table.concat(detail, " · "))
                    end
                elseif count then
                    Hint(L["Drop"] .. ns.COLON .. L["%d monsters, level %d to %d"]:format(count, lo, hi), 28)
                end
            end
            y = y + 2
        end
        y = y + 4
    elseif r.from and #r.from > 0 then
        -- Recipes without catalogue data (fishing recipes): the fish to catch
        y = SectionTitle(content, y, L["Ingredients to gather"])
        for _, key in ipairs(r.from) do
            local res = ns.Data.byKey[key]
            if res then
                local row = Acquire("recipe", function() return NewRecipeRow(content) end)
                row:SetPoint("TOPLEFT", 16, -y)
                row:SetWidth(cw)
                row.itemID = res.item
                row.icon:SetSize(20, 20)
                row.icon:SetTexture(res.item and ns.GetItemIcon(res.item))
                row.name:SetText(HEX.text .. ns.Data:Name(res) .. "|r")
                row.link:SetText(L["View in %s"]:format(L["PROF_" .. res.type]) .. " \194\187")
                row.go = function() Window:Select(res) end
                y = y + row:Fit() + 4
            end
        end
        y = y + 4
    end

    Hint(L["RECIPE_LEARN_HINT"])
    return y
end

-- Nat Pagle quest fish: status, fishing spot with a map pin, quest giver
function Window:BuildQuestDetail(r, content, cw, y, rank, max)
    local np = ns.Data.NAT_PAGLE
    local done, onQuest = ns.IsQuestDone(np.quest), ns.IsOnQuest(np.quest)
    local caught, total = 0, 0
    for _, q in ipairs(ns.Data.Resources) do
        if q.quest == np.quest then
            total = total + 1
            if (ns.GetItemCount(q.item) or 0) > 0 then caught = caught + 1 end
        end
    end
    local status = done and L["Completed"] or (onQuest and L["In progress"] or L["Not taken"])
    local stats = {
        { L["Required skill"], tostring(r.req), ns.BAND[ns.Band(r.req, rank)] },
        { L["Quest status"], status, done and { 0.25, 0.75, 0.25 } or (onQuest and P.text or MUTED) },
        { L["Caught"], ("%d/%d"):format(caught, total), caught == total and { 0.25, 0.75, 0.25 } or P.text },
    }
    local cols, sw = Grid(cw, #stats, 130)
    for i, s in ipairs(stats) do
        local b = Acquire("stat", function() return NewStat(content) end)
        local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
        b:SetPoint("TOPLEFT", 16 + col * (sw + 8), -(y + row * 58))
        b:SetWidth(sw)
        b.label:SetText(s[1])
        b.value:SetText(s[2])
        b.value:SetTextColor(s[3][1], s[3][2], s[3][3])
    end
    y = y + math.ceil(#stats / cols) * 58 + 4

    local function SpotRow(label, map, x, yy, purpose)
        local row = Acquire("vendor", function() return NewVendorRow(content) end)
        row:SetPoint("TOPLEFT", 28, -y)
        row:SetWidth(cw - 12)
        row.mapID, row.x, row.y = map, x, yy
        row.label = label
        row.purpose = purpose
        row.text:SetText(HEX.text .. label .. "|r  " .. HEX.muted .. ns.ZoneName(map) .. "|r  " .. HEX.text
            .. ("%.1f, %.1f"):format(x, yy) .. "|r")
        y = y + row:Fit() + 2
    end
    local function Hint(text)
        local hint = Acquire("hint", function() local t = Text(content, 12, MUTED) t:SetWordWrap(true) return t end)
        hint:SetPoint("TOPLEFT", 28, -y)
        hint:SetWidth(cw - 12)
        hint:SetText(text)
        y = y + math.max(18, math.ceil(hint:GetStringHeight() or 14) + 6)
    end

    y = SectionTitle(content, y, L["Fishing spot"])
    SpotRow(EntryName(r), r.spot.map, r.spot.x, r.spot.y, L["Fishing spot"] .. " - " .. L["Nat Pagle quest"])
    Hint(L["Only caught while the quest is active. Click to place a map pin."])
    y = y + 8

    y = SectionTitle(content, y, L["Nat Pagle quest"])
    SpotRow(np.npc, np.map, np.x, np.y, L["Nat Pagle quest"])
    Hint(L["Quest: level %d and Fishing %d. Unlocks Artisan Fishing."]:format(np.level, np.skill))
    return y
end

---------------------------------------------------------------------------
-- Refresh
---------------------------------------------------------------------------
-- Width of the central column (window minus the sidebars)
function Window:MainWidth()
    if self.leaf then return self.main:GetWidth() end
    return self.frame:GetWidth() - (self.navW or 0) - (self.sideW or 0)
end

-- Flow the toolbar elements onto as many lines as the window width needs
function Window:LayoutBar()
    if not self.barItems then return end
    local maxW = self:MainWidth() - 2 * GAP - (self.barReserve or 0)
    local x, y, lineH = 0, 0, 32
    for _, item in ipairs(self.barItems) do
        if item:IsShown() then      -- filters put away (levelling page): no empty line for them
            local w = item:GetWidth()
            if x > 0 and x + w > maxW then x, y = 0, y + lineH + BAR_PAD end
            item:ClearAllPoints()
            item:SetPoint("TOPLEFT", self.bar, "TOPLEFT", GAP + x, -(BAR_PAD + y))
            x = x + w + GAP
        end
    end
    self.bar:SetHeight(BAR_PAD + y + lineH + BAR_PAD)
end

-- Header (classic theme): drop the subtitle, then the session box, when the title would overlap them
function Window:LayoutHeader()
    if not self.title then return end
    local short = "Field" .. HEX.accent .. "Guide|r"
    local full = short .. " " .. HEX.muted .. "- " .. L["Field guide"] .. "|r"
    self.title:SetText(full)
    local free = self:MainWidth() - 110
    local sessionOn = ns.db.profile.window.session
    local sw = (sessionOn and self.session:GetWidth() or 0) + (self.version:GetStringWidth() or 0) + 6
    if self.title:GetStringWidth() + sw > free then
        self.title:SetText(short)
    end
    if sessionOn then
        self.session:SetShown(self.title:GetStringWidth() + sw <= free)
    end
end

-- List column width: at least 180, and leaves the detail panel at least 320 wide
local LIST_MIN, DETAIL_MIN = 180, 320
function Window:ClampListWidth(w)
    local maxW = math.max(LIST_MIN, self:MainWidth() - DETAIL_MIN)
    return math.floor(math.max(LIST_MIN, math.min(w, maxW)) + 0.5)
end

function Window:Layout()
    if not self.frame then return end
    if self.leaf then
        if self.listBg then self:LayoutLeaf() end
    elseif self.listBg then
        self.listBg:SetWidth(self:ClampListWidth(ns.db.profile.window.listW or LIST_W))
    end
    self:LayoutHeader()
    self:LayoutBar()
    self:LayoutCards()
end

-- Professions shown as cards: the learned ones only (gathering first, then crafting)
local function LearnedProfs()
    local out = {}
    for _, p in ipairs(ns.ALLPROFS) do
        -- Book: the card of the open profession (the contents already give every level)
        local sheet = Window.leaf or Window.layout == "fiche" or Window.layout == "home" and Window.pageShown ~= "home"
        local here = not sheet or state.tab == p or state.tab == "all" and not ns.IS_CRAFT[p]
        if here and FG:Skill(p) then out[#out + 1] = p end
    end
    return out
end

-- Spread the progression cards over the width, as evenly as possible (no lonely card on a line)
function Window:LayoutCards()
    if not self.cards then return end
    local learned = LearnedProfs()
    for _, c in pairs(self.cards) do c:Hide() end
    local n = #learned
    if n == 0 then
        self.prog:SetHeight(1)
        self.prog:SetAlpha(0)
        return
    end
    self.prog:SetAlpha(1)
    local width = self:MainWidth() - 2 * GAP
    -- Home page: fewer, wider cards
    local cols = Grid(width, n, (self.layout == "home" and self.pageShown == "home") and 300 or CARD_MIN)
    local rows = math.ceil(n / cols)
    cols = math.ceil(n / rows)
    local _, cw = Grid(width, cols, 1)
    self.prog:SetHeight(8 + rows * CARD_H + (rows - 1) * 8 + 8)
    for i, prof in ipairs(learned) do
        local c = self.cards[prof]
        local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
        c:ClearAllPoints()
        c:SetPoint("TOPLEFT", GAP + col * (cw + 8), -(8 + row * (CARD_H + 8)))
        c:SetWidth(cw)
        c:Show()
        c.barW = cw - 22
        local rank, max = FG:Skill(prof)
        if rank then c.bar:SetWidth(math.max(1, c.barW * rank / math.max(1, max))) end
    end
end

-- Crafting card: next recipe to buy for this faction, with its first vendor's zone
-- Colour code of a craft's difficulty at the current skill (dim when unknown)
local function CraftDiffHex(x, prof)
    local diff = ns.Crafts.Difficulty(x.levels, (FG:Skill(prof)))
    return diff and ("|c" .. ns.BAND[diff][4]) or HEX.dim
end

-- Clear the click targets of a card's lines
local function ResetCardLines(c)
    c.targetBtn.pin, c.targetBtn.res, c.targetBtn.mapID, c.targetBtn.tab = nil, nil, nil, nil
    c.zone.pin, c.zone.res, c.zone.mapID = nil, nil, nil
    c.alertBtn.loc, c.alertBtn.res, c.alertBtn.tab, c.alertBtn.mapID = nil, nil, nil, nil
    c.alertBtn.srcPin, c.targetBtn.srcPin = nil, nil
    c.alert:SetText("")
    c.alert:SetTextColor(P.text[1], P.text[2], P.text[3])
end

-- Map line of a card: "name · zone", a pin on click when coordinates are known
local function SetMapLine(c, name, mapID, x, y, purpose)
    if not mapID then c.zone:Hide() return end
    c.zone.text:SetText((name and (name .. " · ") or "") .. ns.ZoneName(mapID))
    if x and y then c.zone.pin, c.zone.purpose = { name or "", mapID, x, y }, purpose end
    c.zone:Show()
end

local function UpdateCraftCard(c, prof)
    local r = ns.Crafts:NextRecipe(prof)
    local step, loc = ns.Crafts:TrainerStep(prof, r and r.beyondCap)
    ResetCardLines(c)
    local function RecipeName(x)
        if x.trainer then return x.name or ns.GetSpellName(x.spell) or EntryName(x) end
        return EntryName(x)
    end
    local recipeLine = r and (HEX.muted .. L["Next recipe"] .. ns.COLON .. "|r" .. (r.trainer and HEX.text or ns.Hex(QualityColor(r)))
        .. RecipeName(r) .. "|r" .. ((r.req or 0) > 0 and (CraftDiffHex(r, prof) .. " (" .. r.req .. ")|r") or ""))
    local v = r and not r.trainer and ns.Crafts:Vendors(r, UnitFactionGroup("player"))[1]
    -- The recipe line: known, it opens its sheet (trainer recipes: the profession tab); not known yet, a pin on
    -- where to get it (nearest vendor, else the nearest trainer teaching it)
    local function RecipeClick(btn)
        if r.trainer and not r.key then btn.tab, btn.tabName = prof, RecipeName(r) else btn.res = r end
        if ns.Crafts:IsKnown(r) then return end
        local src = (v and v.map and v) or (r.key and r.trainer and ns.Crafts:Trainers(r)[1]) or nil
        if src and src.map then
            btn.res = btn.res or r
            btn.srcPin = { src.name, src.map, src.x, src.y }
            btn.srcPurpose = L["PROF_" .. prof] .. " - " .. RecipeName(r)
        end
    end
    if step then
        -- Next rank first ("Next rank: Artisan"), its trainer or quest giver under it, then the next recipe
        local cut = step:find(":", 1, true)
        local rankName = cut and step:sub(1, cut - 1):gsub("%s+$", "") or step
        c.target:SetText(HEX.muted .. L["Next rank"] .. ns.COLON .. "|r" .. HEX.light .. rankName .. "|r")
        local purpose = L["PROF_" .. prof] .. " - " .. step
        if loc then
            c.targetBtn.pin, c.targetBtn.purpose = loc, purpose
            SetMapLine(c, loc[1], loc[2], loc[3], loc[4], purpose)
        else
            c.zone:Hide()
        end
        c.targetBtn:SetShown(loc ~= nil)
        c.tipLines[#c.tipLines + 1] = { step, TA[1], TA[2], TA[3] }
        if recipeLine then
            c.alert:SetText(recipeLine)
            RecipeClick(c.alertBtn)
            c.tipLines[#c.tipLines + 1] = { L["Next recipe"] .. ns.COLON .. RecipeName(r), T.text[1], T.text[2], T.text[3] }
        end
    elseif r and r.trainer then
        -- Taught by the profession trainers
        c.target:SetText(recipeLine)
        RecipeClick(c.targetBtn)
        c.targetBtn:Show()
        -- The nearest trainer teaching it, with a map pin
        local tr = r.key and ns.Crafts:Trainers(r)[1]
        if tr and tr.map then
            SetMapLine(c, tr.name, tr.map, tr.x, tr.y, L["PROF_" .. prof] .. " - " .. RecipeName(r))
        else
            c.zone.text:SetText(L["At your profession trainer"])
            c.zone:Show()
        end
        c.tipLines[#c.tipLines + 1] = { L["Next recipe"] .. ns.COLON .. RecipeName(r) .. " (" .. (r.req or 0) .. ")", T.text[1], T.text[2], T.text[3] }
        c.tipLines[#c.tipLines + 1] = { tr and (tr.name .. ", " .. ns.ZoneName(tr.map)) or L["At your profession trainer"], T.muted[1], T.muted[2], T.muted[3] }
    elseif r then
        c.target:SetText(recipeLine)
        RecipeClick(c.targetBtn)
        c.targetBtn:Show()
        if v and v.map then
            SetMapLine(c, v.name, v.map, v.x, v.y, L["PROF_" .. prof] .. " - " .. EntryName(r))
        else
            c.zone.text:SetText(L["Vendor not visited yet"])
            c.zone:Show()
        end
        c.tipLines[#c.tipLines + 1] = { L["Next recipe"] .. ns.COLON .. EntryName(r), T.text[1], T.text[2], T.text[3] }
    else
        c.target:SetText(HEX.muted .. L["Next recipe"] .. ns.COLON .. L["none"] .. "|r")
        c.zone:Hide()
        c.targetBtn:Hide()
    end
    -- After the next rank: where the recipe is sold
    if step and v and v.map then
        c.tipLines[#c.tipLines + 1] = { v.name .. ", " .. ns.ZoneName(v.map), T.muted[1], T.muted[2], T.muted[3] }
    end
    -- Specialization open to the player: on the free line (else in the tooltip), a pin on the nearest quest giver
    local specs = ns.Crafts:Specializations(prof)
    if specs then
        local names = {}
        for _, o in ipairs(specs) do names[#names + 1] = o.name end
        local first = specs[1]
        if (c.alert:GetText() or "") == "" then
            if first.map then
                -- Same look as the other reminders: label coloured, the rest grey (accent on hover), pin on click
                c.alertBtn.loc = { first.npc, first.map, first.x, first.y }
                c.alertBtn.purpose = L["Specialization"] .. ns.COLON .. first.name .. " - " .. first.quest
                c.alertBtn.prefix, c.alertBtn.rest = L["Specialization"] .. ns.COLON, table.concat(names, " / ")
                c.alertBtn:Render(false)
            else
                c.alert:SetText(HEX.light .. L["Specialization"] .. ns.COLON .. "|r" .. HEX.muted .. table.concat(names, " / ") .. "|r")
            end
        end
        c.tipLines[#c.tipLines + 1] = { L["Specialization"] .. ns.COLON .. L["choose one (final)"], TA[1], TA[2], TA[3] }
        for _, o in ipairs(specs) do
            c.tipLines[#c.tipLines + 1] = { L["%s: quest \"%s\", %s, %s (level %d)"]:format(o.name, o.quest, o.npc,
                o.map and ns.ZoneName(o.map) or "?", o.level), T.text[1], T.text[2], T.text[3] }
        end
    end
    -- Trainer recipes are only compared once the profession window was opened
    if not ns.Crafts:WindowRead(prof) then
        c.tipLines[#c.tipLines + 1] = { L["Open your profession window once so trainer recipes are taken into account."], T.muted[1], T.muted[2], T.muted[3] }
    end
    local n, known = ns.Crafts:Count(prof)
    if n > 0 then
        c.tipLines[#c.tipLines + 1] = { L["%d of %d recipes known"]:format(known, n), T.muted[1], T.muted[2], T.muted[3] }
    end
end

-- Gathering card, laid out like the crafting cards: next rank and its trainer first, then the next target
local function UpdateGatherCard(c, prof)
    local t = ns.Tracker:NextTarget(prof)
    local zone = t and ns.Tracker:BestZone(t)
    local targetLine = HEX.muted .. L["Next target"] .. ns.COLON .. "|r"
        .. (t and ns.Colorize(ns.Data:Name(t), ns.Band(t.req, FG:EffSkill(prof), ns.Data:Thresholds(t))) or (HEX.muted .. L["none"] .. "|r"))
    local trainer, loc = ns.Tracker:TrainerText(prof)
    local tool = ns.Tracker:MissingTool(prof)
    ResetCardLines(c)
    if trainer then
        -- "Next rank: Artisan", the trainer or quest giver on the line under it (map pin)
        local cut = trainer:find(":", 1, true)
        local rankName = cut and trainer:sub(1, cut - 1):gsub("%s+$", "") or trainer
        local rest = cut and trainer:sub(cut + 1):gsub("^%s+", "") or ""
        c.target:SetText(HEX.muted .. L["Next rank"] .. ns.COLON .. "|r" .. HEX.light .. rankName .. "|r")
        local purpose = L["PROF_" .. prof] .. " - " .. trainer
        c.targetBtn.pin, c.targetBtn.purpose = loc, purpose
        c.targetBtn:SetShown(loc ~= nil)
        if loc then
            SetMapLine(c, loc[1], loc[2], loc[3], loc[4], purpose)
        else
            c.zone.text:SetText(rest)
            c.zone:SetShown(rest ~= "")
        end
        c.tipLines[#c.tipLines + 1] = { trainer, TA[1], TA[2], TA[3] }
        if loc then
            c.tipLines[#c.tipLines + 1] = { ("%s, %s  %.1f, %.1f"):format(loc[1], ns.ZoneName(loc[2]), loc[3], loc[4]), T.text[1], T.text[2], T.text[3] }
        end
        c.alert:SetText(targetLine)
        c.alertBtn.res = t
    else
        c.target:SetText(targetLine)
        c.targetBtn.res = t
        c.targetBtn:SetShown(t ~= nil)
        -- Zone line: the target's spawn points in that zone
        c.zone.res, c.zone.mapID = zone and t, zone
        c.zone.text:SetText(zone and ns.ZoneName(zone) or "")
        c.zone:SetShown(zone ~= nil)
        if tool then
            c.alert:SetText(L["Missing tool: %s"]:format(ns.GetItemInfo(tool) or "?"))
            c.alert:SetTextColor(1, 0.54, 0.54)
        end
    end
    if t then
        c.tipLines[#c.tipLines + 1] = { L["Next target"] .. ns.COLON .. ns.Data:Name(t) .. (zone and (" (" .. ns.ZoneName(zone) .. ")") or ""), 0.9, 0.9, 0.9 }
    end
    if tool then
        c.tipLines[#c.tipLines + 1] = { L["Missing tool: %s"]:format(ns.GetItemInfo(tool) or "?"), 1, 0.54, 0.54 }
    end
    if trainer and loc then
        c.tipLines[#c.tipLines + 1] = { L["Click to place a map pin."], T.muted[1], T.muted[2], T.muted[3] }
    end
end

function Window:UpdateProgression()
    for _, prof in ipairs(ns.ALLPROFS) do
        local c = self.cards[prof]
        local rank, max = FG:Skill(prof)
        c.tipLines = {}
        c.zone.mapID = nil
        c.targetBtn.pin = nil
        if rank then
            c.name:SetTextColor(P.text[1], P.text[2], P.text[3])
            c.level:SetText(rank .. "/" .. max)
            c.barBg:Show()
            c.bar:SetWidth(math.max(1, (c.barW or 100) * rank / math.max(1, max)))
            if rank >= max then c.bar:SetColorTexture(1, 0.5, 0.25, 1)
            elseif ns.Book() then c.bar:SetColorTexture(0.55, 0.22, 0.85, 1) else c.bar:SetColorTexture(AD[1], AD[2], AD[3], 1) end
        end
        if not rank then
            c.target:SetText("")
            c.zone:Hide()
            c.targetBtn.res = nil
            c.targetBtn:Hide()
        elseif c.isCraft then
            UpdateCraftCard(c, prof)
        else
            UpdateGatherCard(c, prof)
        end
    end
end

-- "Map opened" message: cleared as soon as the world map is closed
function Window:PinStatus(mapID, x, y, placed)
    if not placed then return end
    local where = ns.ZoneName(mapID) .. (" (%.1f, %.1f)"):format(x, y)
    self:MapStatus(L["Map pin placed: %s. Open the map to see it."]:format(where))
end

-- Footer message about the world map, cleared when the map is closed
function Window:MapStatus(text, kind)
    state.status, state.statusKind = text, kind
    if WorldMapFrame and not self.mapHooked then
        self.mapHooked = true
        -- HookScript only adds a post-hook: it does not taint the map
        WorldMapFrame:HookScript("OnHide", function()
            if state.status then
                state.status = nil
                if Window.frame then Window:UpdateFooter() end
            end
        end)
    end
    self:UpdateFooter()
end

function Window:UpdateSpawnButton()
    local sb = self.spawnBtn
    if not sb then return end
    local SM = ns.SpawnMap
    if SM:HasPoints() or SM.last then
        sb.text:SetText(SM.current and L["Hide the spawn points"] or L["Show the spawn points"])
        sb.icon:SetAlpha(SM.current and 1 or 0.5)
        sb:SetWidth((sb.text:GetStringWidth() or 100) + 18)
        sb:Show()
    else
        sb:Hide()
    end
end

-- Points of one resource in one zone; the sheet is rebuilt at the same scroll position
function Window:ShowZonePoints(r, mapID)
    if ns.SpawnMap:Show(r, mapID) then
        self:MapStatus(ns.SpawnMap:StatusText(), "spawn")
    end
    self:RebuildDetailKeepScroll(r)
end

function Window:HideZonePoints(r)
    ns.SpawnMap:HideCurrent()
    self:MapStatus(L["Spawn points hidden from the world map."], "spawn")
    self:RebuildDetailKeepScroll(r)
end

function Window:RebuildDetailKeepScroll(r)
    local scroll = self.detail:GetVerticalScroll()
    self:BuildDetail(r)
    self.detail:SetVerticalScroll(math.min(scroll, self.detail:GetVerticalScrollRange() or scroll))
    self.detail:UpdateThumb()
end

-- Open a resource's sheet from elsewhere (cards): filters are relaxed so it is in the list
function Window:Select(r)
    if not r then return end
    if self.optionsShown then self:ShowOptions(false) end
    if self.pageShown then self:ShowPage(nil) end
    state.tab = r.type
    state.cont, state.harv, state.grey, state.myZone = "all", false, false, false
    if self.searchBox and (self.searchBox:GetText() or "") ~= "" then self.searchBox:SetText("") end
    state.q = ""
    state.sel = r.key
    state.status = nil
    self.revealSel = true
    self:Refresh()
end

function Window:UpdateFooter()
    self:UpdateSpawnButton()
    if state.status then
        self.statusText:SetText(state.status)
    elseif state.myZone then
        local z = ns.CurrentZone()
        self.statusText:SetText(L["Filter: %s"]:format(z and ns.ZoneName(z) or "?"))
    else
        self.statusText:SetText("")
    end
end

function Window:UpdateSession()
    local s = ns.Tracker.session
    local show = ns.db.profile.window.session
    self.session:SetShown(show)
    if not show then return end
    if self.session.multi then
        -- Sidebar: gathers and points on one line, value on the next
        self.session.text:SetText(("%s   |cff40c040%s|r"):format(L["%d gathers"]:format(s.gathers), L["+%d points"]:format(s.points)))
        self.session.money:SetText(ns.FormatMoney(s.value))
        return
    end
    self.session.text:SetText(("%s   " .. HEX.text .. "%s|r   |cff40c040%s|r   %s"):format(
        L["Session"], L["%d gathers"]:format(s.gathers), L["+%d points"]:format(s.points), ns.FormatMoney(s.value)))
    self.session:SetWidth(math.ceil(self.session.text:GetStringWidth()) + 20)
    self:LayoutHeader()
end

-- Colors, icon and click of one list row
local function PaintRow(row, r, sel)
    local c, reqText, reqColor, known
    if r.guide then
        c, reqText = A, ""
    elseif r.craft then
        local _
        _, reqColor = RecipeBand(r)
        c = QualityColor(r)
        -- Recipes already known are dimmed
        known = ns.Crafts:IsKnown(r)
        -- Profession not learned: no tick nor cross, every recipe would be "not known"
        if not FG:Skill(r.type) then known = nil end
        if known then c = { c[1] * 0.55, c[2] * 0.55, c[3] * 0.55 } end
        reqText = (r.req or 0) > 0 and r.req or ""
    else
        local rank = FG:EffSkill(r.type)
        local band = (r.mobs or r.loot) and "grey" or ns.Band(r.req, rank, ns.Data:Thresholds(r))
        c = r.loot and P.text or ns.BAND[band]
        reqText = (r.mobs or r.loot) and "" or r.req
    end
    -- Recipes: green tick when known, red cross when not (dot while unknown to FieldGuide)
    if known ~= nil then
        row.dot:SetTexture(known and READY_ICON or NOT_READY_ICON)
        row.dot:SetSize(14, 14)
        row.dot:SetPoint("LEFT", 9, 0)
        row.dot:SetVertexColor(1, 1, 1, 1)
    else
        local d = DOT[r.type] or MUTED
        row.dot:SetTexture(MEDIA .. "Dot")
        row.dot:SetSize(8, 8)
        row.dot:SetPoint("LEFT", 12, 0)
        row.dot:SetVertexColor(d[1], d[2], d[3], 1)
    end
    row.name:SetText(EntryName(r))
    row.name:SetTextColor(c[1], c[2], c[3])
    row.req:SetText(reqText)
    reqColor = reqColor or MUTED
    row.req:SetTextColor(reqColor[1], reqColor[2], reqColor[3])
    row.selected = (r == sel)
    if ns.Book() then
        if row.selected then
            ns.LitText(row.name)
            ns.LitText(row.req)
        else
            ns.PlainText(row.name, c)
            ns.PlainText(row.req, reqColor)
        end
    end
    if row.selected then row:SetBackdropColor(P.sel[1], P.sel[2], P.sel[3], 1) else row:SetBackdropColor(0, 0, 0, 0) end
    row:SetScript("OnClick", function()
        state.sel = r.key
        state.status = nil
        Window:Refresh()
    end)
    row:Show()
end

function Window:Refresh(forceDetail)
    if not self.frame then return end
    local f = self.frame
    self:ApplyScale()
    local alpha = ns.db.profile.window.alpha
    f:SetBackdropColor(P.win[1], P.win[2], P.win[3], alpha)
    if f.book then f.book:Paint(alpha) else ns.PaintBackground(f.bg, alpha) end

    local sv = ns.db.char.filters
    if sv then
        sv.faction, sv.tab, sv.cont = state.faction, state.tab, state.cont
        sv.harv, sv.grey, sv.myZone, sv.sel = state.harv, state.grey, state.myZone, state.sel
    end

    if ns.IS_CRAFT[state.tab] then ns.Crafts:Preload(state.tab) end
    for _, g in ipairs(self.tabGroups) do g:Update(function(k)
        if self.pageShown then return k == self.pageShown end
        return state.tab == k
    end) end
    if self:SetBarTitle() then self:LayoutBar() end
    if self.homeView and self.homeView:IsShown() then self:UpdateHome() end
    self.conts:Update(function(k) return state.cont == k end)
    self.chips:Update(function(k) return state[k] end)
    self.facs:Update(function(k) return state.faction == k end)

    local list = self:BuildList()
    local sel
    for _, r in ipairs(list) do if r.key == state.sel then sel = r end end
    sel = sel or list[1]
    state.sel = sel and sel.key
    if sv then sv.sel = state.sel end

    local child = self.list.child
    -- Levelling guide pinned above the list: it stays visible when the list scrolls
    local pin = list[1] and list[1].guide and list[1]
    if pin then
        if not self.pinRow then
            self.pinHeader = self:NewGroupHeader(self.pinned)
            self.pinHeader:SetPoint("TOPLEFT")
            self.pinHeader:SetPoint("RIGHT", -6, 0)
            self.pinRow = CreateRow(self.pinned)
            self.pinRow:SetPoint("TOPLEFT", 0, -self.pinHeader:GetHeight())
            self.pinRow:SetPoint("RIGHT", -6, 0)
        end
        self.pinHeader.text:SetText(L[GROUP_LABEL.guide]:upper())
        self.pinned:SetHeight(self.pinHeader:GetHeight() + ROW_H)
        self.pinned:Show()
        PaintRow(self.pinRow, pin, sel)
        self.list:SetPoint("TOPLEFT", self.pinned, "BOTTOMLEFT", 0, 0)
    else
        self.pinned:Hide()
        self.list:SetPoint("TOPLEFT", self.listBg, "TOPLEFT", 1, -1)
    end
    -- Separator shown above each group (special skins, Nat Pagle quest fish)
    if not self.questHeader then
        self.questHeader = self:NewGroupHeader(child)
    end
    self.groupHeaders = self.groupHeaders or { quest = self.questHeader }
    for _, h in pairs(self.groupHeaders) do h:Hide() end
    local y, shown, selY, n = 0, {}, nil, 0
    for _, r in ipairs(list) do
      if r ~= pin then
        n = n + 1
        local i = n
        local g = r.group
        if g and not shown[g] then
            shown[g] = true
            local h = self.groupHeaders[g]
            if not h then
                h = self:NewGroupHeader(child)
                self.groupHeaders[g] = h
            end
            h.text:SetText(L[GROUP_LABEL[g] or g]:upper())
            h:ClearAllPoints()
            h:SetPoint("TOPLEFT", 0, -y)
            h:SetPoint("RIGHT", child, "RIGHT", -6, 0)
            h:Show()
            y = y + h:GetHeight()
        end
        local row = self.rows[i] or CreateRow(child)
        self.rows[i] = row
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -y)
        if r == sel then selY = y end
        y = y + ROW_H
        row:SetPoint("RIGHT", child, "RIGHT", -6, 0)
        PaintRow(row, r, sel)
      end
    end
    for i = n + 1, #self.rows do self.rows[i]:Hide() end
    child:SetHeight(math.max(1, y))
    if self.revealSel then
        -- Selection made from elsewhere (card, link): scroll the list to it
        self.revealSel = nil
        if selY then
            self.list:Reveal(selY, ROW_H)
        else
            self.list.SetScroll(0)
        end
    end
    self.list:UpdateThumb()
    self.empty:SetText(ns.IS_CRAFT[state.tab] and ns.Crafts:Count(state.tab) == 0 and L["No recipe known yet for this profession. Open the vendors who sell recipes: FieldGuide records them."]
        or L["No results with these filters."])
    self.empty:SetShown(#list == 0)

    self.count:SetText((self.pageShown or self.optionsShown) and "" or L["%d results"]:format(#list))
    self:UpdateFooter()
    self:UpdateSession()
    self:LayoutCards()
    self:UpdateProgression()
    if forceDetail or self.lastSel ~= state.sel then self:BuildDetail(sel) end
    self.lastSel = state.sel
end

function Window:NewGroupHeader(parent)
    local h = CreateFrame("Frame", nil, parent)
    h:SetHeight(ROW_H + 6)
    h.text = Text(h, 11, A)
    h.text:SetPoint("BOTTOMLEFT", 12, 7)
    local line = h:CreateTexture(nil, "ARTWORK")
    line:SetColorTexture(A[1], A[2], A[3], 0.6)
    line:SetPoint("LEFT", h.text, "RIGHT", 8, 0)
    line:SetPoint("RIGHT", -12, 0)
    line:SetHeight(1)
    local under = h:CreateTexture(nil, "BORDER")
    under:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
    under:SetPoint("BOTTOMLEFT")
    under:SetPoint("BOTTOMRIGHT")
    under:SetHeight(1)
    return h
end

-- Re-anchor the window by its top-left corner, kept inside the screen, and save that position
-- Scale of the options. The position of a frame is counted in its own scale: it is worked out again, so that the corner
-- of the window stays where it is on the screen and the window can still be moved
-- The book is drawn larger than the flat themes (cover, gems): 100 % shows it a little smaller
local BOOK_SCALE = 0.8
function Window:Scale()
    return ns.db.profile.window.scale * (ns.Book() and BOOK_SCALE or 1)
end

function Window:ApplyScale()
    local f, new = self.frame, self:Scale()
    local old = f:GetScale()
    if math.abs(old - new) < 0.001 then return end
    f:StopMovingOrSizing()
    local left, top = f:GetLeft(), f:GetTop()
    f:SetScale(new)
    if not (left and top) then return end
    -- The limits kept by the client are those of the former scale
    f:SetClampedToScreen(false)
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left * old / new, top * old / new)
    self:PinTopLeft()
    f:SetClampedToScreen(true)
end

function Window:PinTopLeft()
    local f = self.frame
    local left, top = f:GetLeft(), f:GetTop()
    if not (left and top) then return end
    local ratio = UIParent:GetEffectiveScale() / f:GetEffectiveScale()
    local sw, sh = UIParent:GetWidth() * ratio, UIParent:GetHeight() * ratio
    local w, h = f:GetWidth(), f:GetHeight()
    -- Room for the cover around the pages (book theme)
    local pad = f.book and ns.BOOK_EDGE or 0
    -- Never larger than the screen (recovers a window saved too big)
    local fw, fh = math.min(w, sw - 2 * pad), math.min(h, sh - 2 * pad)
    if fw < w or fh < h then
        w, h = math.max(self.minResizeW or fw, fw), math.max(MIN_H, fh)
        f:SetSize(w, h)
        ns.db.profile.window.w, ns.db.profile.window.h = w, h
    end
    left = math.max(pad, math.min(left, sw - w - pad))
    top = math.min(sh - pad, math.max(top, h + pad))
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
    ns.db.profile.window.point = { "TOPLEFT", "BOTTOMLEFT", left, top }
end

-- Back to the default size, centred on screen
function Window:ResetGeometry()
    local w = ns.db.profile.window
    w.w, w.h, w.point, w.listW = nil, nil, nil, nil
    if not self.frame then return end
    self.frame:ClearAllPoints()
    self.frame:SetPoint("CENTER")
    self.frame:SetSize(self.minW or W, H)
    if self.frame:IsShown() then self:Refresh(true) end
end

function Window:Toggle()
    if not self.frame then self:Create() end
    if self.frame:IsShown() then
        self.frame:Hide()
    else
        FG:ScanSkills()
        self.frame:Show()
    end
end
