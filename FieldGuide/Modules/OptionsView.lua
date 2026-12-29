-- FieldGuide - options page drawn inside the window (flat style, pages of titled boxes like VendorFlip).
-- It reads the same option table as the AceConfig panel of the game's settings (Modules/Options.lua).
local _, ns = ...
local L = ns.L

local View = {}
ns.OptionsView = View

local WHITE = "Interface\\Buttons\\WHITE8X8"
local BD = { bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 }
local TEMPLATE = BackdropTemplateMixin and "BackdropTemplate" or nil
local P, A, AD = ns.PAL, ns.ACCENT, ns.ACCENT_DARK

local PAD, GAP, STRIP, BOX_MIN = 12, 10, 24, 220

-- Pages and the option groups they show (any group not listed goes on the first page)
local PAGES = {
    { key = "general", label = "General", groups = { "tooltip", "alerts" } },
    { key = "map", label = "Map", groups = { "minimap", "spawns" } },
    { key = "window", label = "Window", groups = { "window", "resetGroup" } },
    { key = "guide", label = "Profession guide", groups = { "guide" } },
    { key = "leveling", label = "Character levelling", groups = { "leveling", "levelingTrackers", "levelingParty" } },
}

---------------------------------------------------------------------------
-- Small helpers
---------------------------------------------------------------------------
local function Box(parent, key, kind)
    local f = CreateFrame(kind or "Frame", nil, parent, TEMPLATE)
    ns.Backdrop(f, key)
    return f
end

local function Text(parent, size, color, justify)
    local fs = parent:CreateFontString(nil, "OVERLAY")
    ns.InkText(fs)
    fs:SetFont(ns.Font(), size, "")
    local c = color or P.text
    fs:SetTextColor(c[1], c[2], c[3])
    fs:SetJustifyH(justify or "LEFT")
    fs:SetWordWrap(false)
    return fs
end

local openList -- drop-down list open (see Make.select)

local function Tip(frame, text)
    if not text or text == "" then return end
    frame:HookScript("OnEnter", function(self)
        -- Follows the mouse, so it never covers an open drop-down list
        if openList and openList:IsShown() then return end
        GameTooltip:SetOwner(self, "ANCHOR_CURSOR_RIGHT", 16, -16)
        GameTooltip:SetClampedToScreen(true)
        GameTooltip:SetText(type(text) == "function" and text() or text, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    frame:HookScript("OnLeave", GameTooltip_Hide)
end

local function HoverBorder(f)
    f:HookScript("OnEnter", function(self) if self:IsEnabled() ~= false then self:SetBackdropBorderColor(A[1], A[2], A[3], 1) end end)
    f:HookScript("OnLeave", function(self) self:SetBackdropBorderColor(P.border[1], P.border[2], P.border[3], 1) end)
end

-- Value of an option field that may be a function (AceConfig style: called with an info table)
local INFO = {}
local function Val(v, ...) if type(v) == "function" then return v(INFO, ...) end return v end

local function Disabled(opt) return Val(opt.disabled) and true or false end

local function Sorted(args)
    local list = {}
    for key, opt in pairs(args or {}) do
        if not Val(opt.hidden) then list[#list + 1] = { key = key, opt = opt } end
    end
    table.sort(list, function(a, b)
        local oa, ob = a.opt.order or 100, b.opt.order or 100
        if oa ~= ob then return oa < ob end
        return a.key < b.key
    end)
    return list
end

local function Changed() View:Update() end

---------------------------------------------------------------------------
-- Widgets: each one is a frame with a height, a :Update() and a width set by its box
---------------------------------------------------------------------------
local Make = {}

-- Check box: a small square with the accent check, and its label
function Make.toggle(parent, opt)
    local b = CreateFrame("Button", nil, parent)
    b:SetHeight(26)
    local sq = Box(b, "input")
    sq:SetSize(16, 16)
    sq:SetPoint("LEFT", 2, 0)
    sq:EnableMouse(false)
    local mark = sq:CreateTexture(nil, "ARTWORK")
    mark:SetPoint("TOPLEFT", 3, -3)
    mark:SetPoint("BOTTOMRIGHT", -3, 3)
    mark:SetColorTexture(A[1], A[2], A[3], 1)
    local label = Text(b, 13)
    label:SetPoint("LEFT", sq, "RIGHT", 8, 0)
    label:SetPoint("RIGHT", -4, 0)
    label:SetText(Val(opt.name))
    b:SetScript("OnClick", function()
        if Disabled(opt) then return end
        opt.set(INFO, not opt.get(INFO))
        Changed()
    end)
    b:SetScript("OnEnter", function() if not Disabled(opt) then sq:SetBackdropBorderColor(A[1], A[2], A[3], 1) end end)
    b:SetScript("OnLeave", function() sq:SetBackdropBorderColor(P.border[1], P.border[2], P.border[3], 1) end)
    Tip(b, opt.desc)
    function b:Natural() return 2 + 16 + 8 + math.ceil(label:GetStringWidth()) + 8 end
    function b:Update()
        mark:SetShown(opt.get(INFO) and true or false)
        local off = Disabled(opt)
        local c = off and P.dim or P.text
        label:SetTextColor(c[1], c[2], c[3])
        b:SetAlpha(off and 0.6 or 1)
    end
    return b
end

-- Slider: label and value on one line, a flat track with the accent part and a thumb under it
function Make.range(parent, opt)
    local f = CreateFrame("Frame", nil, parent)
    f:SetHeight(44)
    local label = Text(f, 12, A)
    label:SetPoint("TOPLEFT", 2, -4)
    label:SetText(Val(opt.name))
    local value = Text(f, 12, P.text, "RIGHT")
    value:SetPoint("TOPRIGHT", -2, -4)
    local track = CreateFrame("Button", nil, f, TEMPLATE)
    track:SetBackdrop(BD)
    track:SetBackdropColor(P.input[1], P.input[2], P.input[3], 1)
    track:SetBackdropBorderColor(P.border[1], P.border[2], P.border[3], 1)
    track:SetHeight(8)
    track:SetPoint("TOPLEFT", 2, -26)
    track:SetPoint("TOPRIGHT", -2, -26)
    local fill = track:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("TOPLEFT", 1, -1)
    fill:SetPoint("BOTTOMLEFT", 1, 1)
    fill:SetColorTexture(AD[1], AD[2], AD[3], 1)
    local thumb = track:CreateTexture(nil, "OVERLAY")
    thumb:SetSize(10, 16)
    thumb:SetColorTexture(A[1], A[2], A[3], 1)
    local min, max, step = opt.min or 0, opt.max or 1, opt.step or 0.01

    local function Format(v)
        if opt.isPercent then return ("%d%%"):format(math.floor(v * 100 + 0.5)) end
        if step >= 1 then return tostring(math.floor(v + 0.5)) end
        return ("%.2f"):format(v)
    end
    local function Place(v)
        local w = track:GetWidth() - 2
        local pos = (max > min) and (v - min) / (max - min) or 0
        pos = math.max(0, math.min(1, pos))
        fill:SetWidth(math.max(0.01, w * pos))
        fill:SetShown(pos > 0)
        thumb:ClearAllPoints()
        thumb:SetPoint("CENTER", track, "LEFT", 1 + w * pos, 0)
        value:SetText(Format(v))
    end
    local function FromCursor()
        local x = GetCursorPosition() / track:GetEffectiveScale()
        local left, w = track:GetLeft() or 0, math.max(1, track:GetWidth())
        local v = min + (max - min) * math.max(0, math.min(1, (x - left) / w))
        v = min + math.floor((v - min) / step + 0.5) * step
        return math.max(min, math.min(max, v))
    end
    track:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" or Disabled(opt) then return end
        local last
        self:SetScript("OnUpdate", function()
            if not IsMouseButtonDown("LeftButton") then
                self:SetScript("OnUpdate", nil)
                if last ~= nil then opt.set(INFO, last) Changed() end
                return
            end
            local v = FromCursor()
            if v ~= last then last = v Place(v) end
        end)
    end)
    track:SetScript("OnSizeChanged", function() Place(opt.get(INFO) or min) end)
    HoverBorder(track)
    Tip(track, opt.desc)
    function f:Natural() return math.max(220, math.ceil(label:GetStringWidth()) + 60) end
    function f:Update()
        Place(opt.get(INFO) or min)
        f:SetAlpha(Disabled(opt) and 0.6 or 1)
    end
    return f
end

-- Drop-down: label over a flat box; the choices open in a list under it
local function CloseList()
    if openList then openList:Hide() openList = nil end
end

function Make.select(parent, opt)
    local f = CreateFrame("Frame", nil, parent)
    f:SetHeight(50)
    local label = Text(f, 12, A)
    label:SetPoint("TOPLEFT", 2, -4)
    label:SetText(Val(opt.name))
    local btn = Box(f, "input", "Button")
    btn:SetHeight(26)
    btn:SetPoint("TOPLEFT", 2, -22)
    btn:SetPoint("TOPRIGHT", -2, -22)
    local text = Text(btn, 13)
    text:SetPoint("LEFT", 8, 0)
    text:SetPoint("RIGHT", -24, 0)
    local arrow = Text(btn, 13, A, "RIGHT")
    arrow:SetPoint("RIGHT", -8, 0)
    arrow:SetText("v")
    HoverBorder(btn)
    Tip(btn, opt.desc)

    local function Keys()
        local values = Val(opt.values) or {}
        local keys = {}
        local sorting = Val(opt.sorting)
        if sorting then
            for _, k in ipairs(sorting) do if values[k] then keys[#keys + 1] = k end end
        end
        for k in pairs(values) do
            local seen = false
            for _, s in ipairs(keys) do if s == k then seen = true break end end
            if not seen then keys[#keys + 1] = k end
        end
        return keys, values
    end

    local list
    btn:SetScript("OnClick", function()
        if Disabled(opt) then return end
        if openList and openList == list and list:IsShown() then CloseList() return end
        CloseList()
        if not list then    -- solid: nothing behind may show through the choices
            list = CreateFrame("Frame", nil, UIParent, TEMPLATE)
            ns.Backdrop(list, "card", 1)
        end
        list:SetFrameStrata("FULLSCREEN_DIALOG")
        list:SetClampedToScreen(true)
        list:ClearAllPoints()
        list:SetPoint("TOPLEFT", btn, "BOTTOMLEFT", 0, -2)
        list:SetPoint("TOPRIGHT", btn, "BOTTOMRIGHT", 0, -2)
        list.rows = list.rows or {}
        local keys, values = Keys()
        local current = opt.get(INFO)
        for i, k in ipairs(keys) do
            local row = list.rows[i]
            if not row then
                row = CreateFrame("Button", nil, list, TEMPLATE)
                row:SetBackdrop({ bgFile = WHITE })
                row:SetHeight(24)
                row.text = Text(row, 13)
                row.text:SetPoint("LEFT", 10, 0)
                row.text:SetPoint("RIGHT", -10, 0)
                row:SetScript("OnEnter", function(self) self:SetBackdropColor(P.hover[1], P.hover[2], P.hover[3], 1) end)
                row:SetScript("OnLeave", function(self) self:SetBackdropColor(0, 0, 0, 0) end)
                list.rows[i] = row
            end
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 1, -1 - (i - 1) * 24)
            row:SetPoint("RIGHT", -1, 0)
            row:SetBackdropColor(0, 0, 0, 0)
            row.text:SetText(values[k])
            local c = (k == current) and A or P.text
            row.text:SetTextColor(c[1], c[2], c[3])
            row:SetScript("OnClick", function()
                CloseList()
                if k ~= opt.get(INFO) then opt.set(INFO, k) end
                Changed()
            end)
            row:Show()
        end
        for i = #keys + 1, #list.rows do list.rows[i]:Hide() end
        list:SetHeight(#keys * 24 + 2)
        -- A click anywhere else closes the list
        list:SetScript("OnUpdate", function(self)
            if (IsMouseButtonDown("LeftButton") or IsMouseButtonDown("RightButton"))
                and not self:IsMouseOver() and not btn:IsMouseOver() then CloseList() end
        end)
        GameTooltip:Hide()
        list:Show()
        openList = list
    end)
    function f:Natural()
        local w = math.ceil(label:GetStringWidth()) + 4
        local _, values = Keys()
        local probe = text:GetText()
        for _, v in pairs(values) do
            text:SetText(v)
            w = math.max(w, math.ceil(text:GetStringWidth()) + 40)
        end
        text:SetText(probe)
        return math.max(200, w)
    end
    function f:Update()
        local _, values = Keys()
        text:SetText(values[opt.get(INFO)] or "")
        f:SetAlpha(Disabled(opt) and 0.6 or 1)
    end
    return f
end

-- Button (with a confirmation when the option asks for one)
StaticPopupDialogs["FIELDGUIDE_OPTION_CONFIRM"] = {
    text = "%s", button1 = YES, button2 = NO,
    OnAccept = function(_, data) if data then data() end end,
    timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
}

function Make.execute(parent, opt)
    local f = CreateFrame("Frame", nil, parent)
    f:SetHeight(34)
    local b = Box(f, "input", "Button")
    b:SetHeight(26)
    b:SetPoint("TOPLEFT", 2, -4)
    b:SetPoint("TOPRIGHT", -2, -4)
    local text = Text(b, 13, A, "CENTER")
    text:SetPoint("LEFT", 8, 0)
    text:SetPoint("RIGHT", -8, 0)
    text:SetText(Val(opt.name))
    b.text = text
    HoverBorder(b)
    ns.GameButton(b)
    Tip(b, opt.desc)
    b:SetScript("OnClick", function()
        if Disabled(opt) then return end
        local run = function() opt.func(INFO) Changed() end
        if Val(opt.confirm) then
            StaticPopup_Show("FIELDGUIDE_OPTION_CONFIRM", Val(opt.confirmText) or Val(opt.name), nil, run)
        else
            run()
        end
    end)
    function f:Natural() return math.ceil(text:GetStringWidth()) + 40 end
    function f:Update() f:SetAlpha(Disabled(opt) and 0.6 or 1) end
    return f
end

function Make.description(parent, opt)
    local f = CreateFrame("Frame", nil, parent)
    local fs = Text(f, 12, P.muted)
    fs:SetWordWrap(true)
    fs:SetPoint("TOPLEFT", 2, -4)
    fs:SetPoint("RIGHT", -2, 0)
    function f:Natural() return 300 end
    function f:Update()
        fs:SetText(Val(opt.name))
        f:SetHeight(math.ceil(fs:GetStringHeight()) + 8)
    end
    return f
end

---------------------------------------------------------------------------
-- Section: a box with its title strip; widgets stacked under it
---------------------------------------------------------------------------
local function Section(parent, group)
    local box = Box(parent, "card")
    local strip = box:CreateTexture(nil, "BACKGROUND", nil, 1)
    strip:SetPoint("TOPLEFT", 1, -1)
    strip:SetPoint("TOPRIGHT", -1, -1)
    strip:SetHeight(STRIP - 2)
    strip:SetColorTexture(P.strip[1], P.strip[2], P.strip[3], 1)
    local line = box:CreateTexture(nil, "BORDER")
    line:SetPoint("TOPLEFT", 1, -(STRIP - 1))
    line:SetPoint("TOPRIGHT", -1, -(STRIP - 1))
    line:SetHeight(1)
    line:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
    local title = Text(box, 13, A)
    title:SetPoint("LEFT", strip, "LEFT", 10, 0)
    title:SetText(Val(group.name))
    box.widgets = {}
    for _, e in ipairs(Sorted(group.args)) do
        local make = Make[e.opt.type]
        if make then
            local w = make(box, e.opt)
            w:SetPoint("LEFT", 8, 0)
            w:SetPoint("RIGHT", -8, 0)
            box.widgets[#box.widgets + 1] = w
        end
    end
    -- Widgets placed one under the other; the box takes the height of its content
    -- Width that shows every label in full
    function box:Natural()
        local w = math.ceil(title:GetStringWidth()) + 20
        for _, wd in ipairs(self.widgets) do w = math.max(w, wd:Natural() + 16) end
        return math.max(BOX_MIN, w)
    end
    function box:Stack()
        local y = STRIP + 6
        for _, w in ipairs(self.widgets) do
            w:ClearAllPoints()
            w:SetPoint("TOPLEFT", 8, -y)
            w:SetPoint("RIGHT", -8, 0)
            y = y + w:GetHeight() + 2
        end
        self:SetHeight(y + 8)
    end
    return box
end

---------------------------------------------------------------------------
-- Page view
---------------------------------------------------------------------------
function View:Create(parent)
    local f = CreateFrame("Frame", nil, parent)
    f:SetAllPoints(parent)
    self.frame = f

    -- Page buttons, the same look as the window's toolbar buttons
    local bar = Box(f, "input")
    bar:SetHeight(32)
    bar:SetPoint("TOPLEFT", PAD, -PAD)
    bar.buttons = {}
    local x = 2
    for _, page in ipairs(PAGES) do
        local b = CreateFrame("Button", nil, bar, TEMPLATE)
        b:SetBackdrop({ bgFile = WHITE })
        b:SetHeight(26)
        b.text = Text(b, 13, P.muted, "CENTER")
        b.text:SetText(L[page.label])
        b.text:SetPoint("CENTER")
        local w = math.ceil(b.text:GetStringWidth()) + 28
        b:SetWidth(w)
        b:SetPoint("LEFT", bar, "LEFT", x, 0)
        x = x + w + 2
        b:SetScript("OnClick", function() View:ShowPage(page.key) end)
        bar.buttons[page.key] = b
    end
    bar:SetWidth(x)
    self.bar = bar
    -- On several lines when the page is too narrow for all of them
    function bar:Flow()
        local max = f:GetWidth() - 2 * PAD
        if max < 50 then return end
        local x, y, wide = 2, 3, 0
        for _, page in ipairs(PAGES) do
            local b = self.buttons[page.key]
            if x > 2 and x + b:GetWidth() + 2 > max then x, y = 2, y + 28 end
            b:ClearAllPoints()
            b:SetPoint("TOPLEFT", x, -y)
            x = x + b:GetWidth() + 2
            wide = math.max(wide, x)
        end
        self:SetSize(wide, y + 29)
    end

    -- Scrolled page area (mouse wheel, thin bar on the right)
    local sf = CreateFrame("ScrollFrame", nil, f)
    sf:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, -GAP)
    sf:SetPoint("BOTTOMRIGHT", -PAD - 8, PAD)
    local child = CreateFrame("Frame", nil, sf)
    child:SetSize(1, 1)
    sf:SetScrollChild(child)
    local thumb = sf:CreateTexture(nil, "OVERLAY")
    thumb:SetWidth(4)
    thumb:SetColorTexture(P.border[1] + 0.06, P.border[2] + 0.06, P.border[3] + 0.08, 1)
    function sf:UpdateThumb()
        local viewH, contentH = self:GetHeight(), child:GetHeight()
        local maxScroll = math.max(0, contentH - viewH)
        if self:GetVerticalScroll() > maxScroll then self:SetVerticalScroll(maxScroll) end
        if contentH <= viewH + 1 then thumb:Hide() return end
        local h = math.max(20, viewH * viewH / contentH)
        thumb:SetHeight(h)
        thumb:ClearAllPoints()
        thumb:SetPoint("TOPLEFT", self, "TOPRIGHT", 4, -(viewH - h) * self:GetVerticalScroll() / maxScroll)
        thumb:Show()
    end
    sf:EnableMouseWheel(true)
    sf:SetScript("OnMouseWheel", function(self, delta)
        local maxScroll = math.max(0, child:GetHeight() - self:GetHeight())
        self:SetVerticalScroll(math.max(0, math.min(maxScroll, self:GetVerticalScroll() - delta * 40)))
        self:UpdateThumb()
    end)
    sf:SetScript("OnSizeChanged", function(self, w)
        child:SetWidth(w)
        View:Layout()
    end)
    self.scroll, self.child = sf, child
    self.pages = {}
    f:SetScript("OnHide", CloseList)
end

-- Boxes of the page in rows: as many as fit side by side at their natural width (every label in full); the
-- space left in a row is shared in proportion to those widths, and the boxes of a row take the same height
function View:Layout()
    self.bar:Flow()
    local page = self.current and self.pages[self.current]
    if not page then return end
    local width = self.child:GetWidth()
    if not width or width < 10 then return end
    local rows, row, used = {}, {}, 0
    for _, box in ipairs(page.boxes) do
        local w = math.min(width, box:Natural())
        local need = (#row > 0 and GAP or 0) + w
        if #row > 0 and used + need > width then
            rows[#rows + 1] = row
            row, used = {}, 0
            need = w
        end
        row[#row + 1] = { box = box, w = w }
        used = used + need
    end
    if #row > 0 then rows[#rows + 1] = row end
    local y = 0
    for _, r in ipairs(rows) do
        local sum = 0
        for _, e in ipairs(r) do sum = sum + e.w end
        local free = width - sum - (#r - 1) * GAP
        local x, h = 0, 0
        for _, e in ipairs(r) do
            local w = math.floor(e.w + free * e.w / sum)
            e.box:SetWidth(w)
            e.box:Stack()
            e.box:ClearAllPoints()
            e.box:SetPoint("TOPLEFT", self.child, "TOPLEFT", x, -y)
            x = x + w + GAP
            h = math.max(h, e.box:GetHeight())
        end
        for _, e in ipairs(r) do e.box:SetHeight(h) end
        y = y + h + GAP
    end
    self.child:SetHeight(math.max(1, y))
    self.scroll:UpdateThumb()
end

function View:ShowPage(key)
    CloseList()
    self.current = key
    ns.db.char.optionsPage = key
    for k, b in pairs(self.bar.buttons) do
        if k == key then
            b:SetBackdropColor(AD[1], AD[2], AD[3], 1)
            ns.LitText(b.text, 1, 1, 1)
        else
            b:SetBackdropColor(0, 0, 0, 0)
            ns.PlainText(b.text, P.muted)
        end
    end
    for k, page in pairs(self.pages) do page.frame:SetShown(k == key) end
    if not self.pages[key] then
        -- Built the first time it is shown
        local holder = CreateFrame("Frame", nil, self.child)
        holder:SetAllPoints(self.child)
        local page = { frame = holder, boxes = {} }
        local args = self.options.args
        local def = PAGES[1].key
        local listed = {}
        for _, p in ipairs(PAGES) do for _, g in ipairs(p.groups) do listed[g] = p.key end end
        for _, e in ipairs(Sorted(args)) do
            if e.opt.type == "group" and (listed[e.key] or def) == key then
                page.boxes[#page.boxes + 1] = Section(holder, e.opt)
            end
        end
        self.pages[key] = page
    end
    self.scroll:SetVerticalScroll(0)
    self:Update()
end

-- Values read again (after a change, the other options may be enabled or disabled)
function View:Update()
    local page = self.current and self.pages[self.current]
    if not page then return end
    for _, box in ipairs(page.boxes) do
        for _, w in ipairs(box.widgets) do w:Update() end
    end
    self:Layout()
end

-- Shown in a frame of the window; the option table is built again each time (names follow the language)
function View:Show(parent, options)
    if self.frame and self.frame:GetParent() ~= parent then self:Release() end
    if not self.frame then
        self.options = options
        self:Create(parent)
    end
    self.frame:Show()
    local key = ns.db.char.optionsPage
    local ok = false
    for _, p in ipairs(PAGES) do if p.key == key then ok = true end end
    self:ShowPage(ok and key or PAGES[1].key)
end

-- Dropped with the window (theme change rebuilds it): created again on the next opening
function View:Release()
    CloseList()
    if self.frame then
        self.frame:Hide()
        self.frame:SetParent(nil)
    end
    self.frame, self.pages, self.current = nil, nil, nil
end

function View:Hide()
    CloseList()
    if self.frame then self.frame:Hide() end
end
