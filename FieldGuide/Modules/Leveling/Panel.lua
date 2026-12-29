-- Tracking panel kept on screen: present step, direction, next steps, XP per hour, the party
local ns = select(2, ...).Leveling.module
local core, L = ns.core, ns.L
local State, Guide, Sync, Quests, Draw = ns.State, ns.Guide, ns.Sync, ns.Quests, ns.Draw
local floor, max, min, atan2, sqrt = math.floor, math.max, math.min, math.atan2, math.sqrt
local UI = core.BUI
local P, HEX = core.BPAL, core.BHEX

local Panel = {}
ns.Panel = Panel

local WIDTH, MAX_WIDTH, MAX_HEIGHT, PAD, ROW, MAX_ROWS = 290, 700, 800, 10, 18, 20
local KIND_LABEL = { accept = "Take", objective = "Do", turnin = "Hand in", grind = "Kill", flight = "Discover" }

function Panel.Duration(s)
    if not s or s == math.huge then return "-" end
    s = floor(s + 0.5)
    if s >= 3600 then return ("%d h %02d"):format(floor(s / 3600), floor(s % 3600 / 60)) end
    if s >= 60 then return ("%d min"):format(floor(s / 60 + 0.5)) end
    return ("%d s"):format(s)
end
function Panel.Number(n)
    local s = tostring(floor(n + 0.5))
    local k
    repeat s, k = s:gsub("^(%d+)(%d%d%d)", "%1 %2") until k == 0
    return s
end
function Panel.KindLabel(s) return L[KIND_LABEL[s.kind]] end

local f
local function SmallButton(parent, label, tip, click)
    local b = UI.Box(parent, "input", "Button")
    b:SetHeight(22)
    b.text = UI.Text(b, 12, P.muted, "CENTER")
    b.text:SetPoint("CENTER")
    b.text:SetText(label)
    b:SetWidth(math.ceil(b.text:GetStringWidth()) + 20)
    UI.Tip(b, tip)
    UI.HoverBorder(b)
    b:SetScript("OnClick", click)
    core.GameButton(b)
    return b
end

-- Narrowest width: the buttons and the level side by side
local function MinWidth()
    local w = 2 * PAD + f.skip:GetWidth() + f.again:GetWidth() + f.page:GetWidth() + 16
    return max(240, math.ceil(w))
end
local function Width() return max(MinWidth(), min(MAX_WIDTH, ns.Opt().width or WIDTH)) end

-- The frame hangs from one corner, which stays where it is when the size changes
local function Pin(corner)
    local left, top = corner:find("LEFT") ~= nil, corner:find("TOP") ~= nil
    local x, y = left and f:GetLeft() or f:GetRight(), top and f:GetTop() or f:GetBottom()
    if not x or not y then return end
    f:ClearAllPoints()
    f:SetPoint(corner, UIParent, "BOTTOMLEFT", x, y)
    ns.Opt().point = { corner, "BOTTOMLEFT", x, y }
end
-- Corner nearest to the edges of the screen: a panel at the bottom of the screen grows upwards
local function Home()
    local x, y = f:GetCenter()
    if not x then return "TOPLEFT" end
    local k = f:GetEffectiveScale() / UIParent:GetEffectiveScale()
    return (y * k < UIParent:GetHeight() / 2 and "BOTTOM" or "TOP") .. (x * k < UIParent:GetWidth() / 2 and "LEFT" or "RIGHT")
end

-- Handle on a side or a corner: h = -1 left, 1 right, 0 none; v = 1 top, -1 bottom, 0 none
local EDGE, CORNER = 6, 14
local function Grip(h, v)
    local host = f.banner or f.skin or f
    local g = CreateFrame("Button", nil, f)
    g:SetFrameLevel(f:GetFrameLevel() + (f.skin and 520 or 20))
    local side = (v == 1 and "TOP" or v == -1 and "BOTTOM" or "") .. (h == -1 and "LEFT" or h == 1 and "RIGHT" or "")
    local lit = g:CreateTexture(nil, "OVERLAY")
    lit:SetColorTexture(core.BACCENT[1], core.BACCENT[2], core.BACCENT[3], 0.9)
    lit:Hide()
    if h ~= 0 and v ~= 0 then
        g:SetSize(CORNER, CORNER)
        g:SetPoint(side, host, side)
        lit:SetSize(6, 6)
        lit:SetPoint(side, -h, -v)
        if v == -1 and h == 1 then
            local t = UI.Icon(g, "Resize", 8)
            t:SetPoint("BOTTOMRIGHT", f.skin and -8 or -2, f.skin and 6 or 2)
            t:SetAlpha(0.6)
        end
    elseif v ~= 0 then
        g:SetHeight(EDGE)
        g:SetPoint(side .. "LEFT", host, side .. "LEFT", CORNER, 0)
        g:SetPoint(side .. "RIGHT", host, side .. "RIGHT", -CORNER, 0)
        lit:SetPoint(side .. "LEFT")
        lit:SetPoint(side .. "RIGHT")
        lit:SetHeight(2)
    else
        g:SetWidth(EDGE)
        g:SetPoint("TOP" .. side, host, "TOP" .. side, 0, -CORNER)
        g:SetPoint("BOTTOM" .. side, host, "BOTTOM" .. side, 0, CORNER)
        lit:SetPoint("TOP" .. side)
        lit:SetPoint("BOTTOM" .. side)
        lit:SetWidth(2)
    end
    g:SetScript("OnEnter", function(self)
        lit:Show()
        if SetCursor then SetCursor("UI_RESIZE_CURSOR") end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(L["Drag to resize, double-click for the usual size"], 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    local function Leave()
        lit:Hide()
        if ResetCursor then ResetCursor() end
        GameTooltip_Hide()
    end
    local function Stop()
        if not g.sizing then return end
        g.sizing = nil
        g:SetScript("OnUpdate", nil)
        if not g:IsMouseOver() then Leave() end
        Pin(Home())
    end
    g:SetScript("OnLeave", function() if not g.sizing then Leave() end end)
    g:SetScript("OnMouseDown", function(_, button)
        if button ~= "LeftButton" or ns.Opt().lock then return end
        GameTooltip_Hide()
        -- The opposite corner does not move
        Pin((v == 1 and "BOTTOM" or "TOP") .. (h == -1 and "RIGHT" or "LEFT"))
        local scale = f:GetEffectiveScale()
        local x0, y0 = GetCursorPosition()
        local w0, h0 = f:GetWidth(), f:GetHeight()
        g.sizing = true
        g:SetScript("OnUpdate", function()
            if not IsMouseButtonDown("LeftButton") then Stop() return end
            local x, y = GetCursorPosition()
            local o = ns.Opt()
            local w = h ~= 0 and floor(max(MinWidth(), min(MAX_WIDTH, w0 + h * (x - x0) / scale)) + 0.5) or o.width
            local t = o.height
            if v ~= 0 and f.sizable and y ~= y0 then
                t = floor(max(f.minHeight or 100, min(MAX_HEIGHT, h0 + v * (y - y0) / scale)) + 0.5)
            end
            if w == o.width and t == o.height then return end
            o.width, o.height = w, t
            Panel.Update()
        end)
    end)
    g:SetScript("OnMouseUp", Stop)
    g:SetScript("OnHide", Stop)
    g:SetScript("OnDoubleClick", function()
        if ns.Opt().lock then return end
        Stop()
        ns.Opt().width, ns.Opt().height = WIDTH, nil
        Panel.Update()
    end)
    return g
end

local function Rule(parent)
    local t = parent:CreateTexture(nil, "ARTWORK")
    t:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
    t:SetHeight(1)
    return t
end

local function Row(i)
    local r = f.rows[i]
    if r then return r end
    r = CreateFrame("Frame", nil, f)
    r.hover = r:CreateTexture(nil, "BACKGROUND")
    r.hover:SetAllPoints()
    r.hover:SetColorTexture(P.hover[1], P.hover[2], P.hover[3], 1)
    r.hover:Hide()
    r.dot = r:CreateTexture(nil, "ARTWORK")
    r.dot:SetTexture(core.MEDIA .. "Dot")
    r.dot:SetSize(7, 7)
    r.dot:SetPoint("TOPLEFT", 6, -6)
    if f.banner then
        r.dot:SetSize(17, 17)
        r.dot:SetPoint("TOPLEFT", 0, 0)
    end
    r.text = UI.Text(r, 12, P.muted)
    r.text:SetPoint("TOPLEFT", 20, -2)
    r.text:SetWordWrap(true)
    r.sub = UI.Text(r, 11, P.dim)
    r.sub:SetPoint("TOPLEFT", r.text, "BOTTOMLEFT", 0, -2)
    ns.QuestLog.Line(r, f)
    f.rows[i] = r
    return r
end

-- Skipping a step: asked first, unless switched off in the options
StaticPopupDialogs["FIELDGUIDE_SKIP_STEP"] = {
    text = "%s", button1 = YES, button2 = NO,
    OnAccept = function(_, key) Panel.SkipNow(key) end,
    OnHide = function() Panel.asked = nil end,
    timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
}
local function StepKey(s) return s and s.kind .. ":" .. (s.q and s.q.id or Guide.Title(s)) end
-- The step may have changed while the question was on screen: only the one asked about is skipped
function Panel.SkipNow(key)
    if key and key == StepKey(Guide.Step()) then Guide.Skip() end
end
function Panel.AskSkip()
    local s = Guide.Step()
    if not s then return end
    local key = StepKey(s)
    if not ns.Opt().confirmSkip then return Panel.SkipNow(key) end
    local text = L["Skip this step: %s?"]:format(Panel.KindLabel(s) .. " - " .. Guide.Title(s))
    if s.q then text = text .. "\n\n" .. L["The quest leaves the guide. You can put it back from the levelling page."] end
    StaticPopup_Show("FIELDGUIDE_SKIP_STEP", text, nil, key)
    Panel.asked = key
end

-- From top to bottom: level and XP, card of the present step, next steps, then, held at the bottom, the party and the buttons
local function Create()
    f = UI.Box(UIParent, "win")
    f:SetSize(WIDTH, 120)
    f:SetFrameStrata("LOW")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self) if not ns.Opt().lock then self:StartMoving() end end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        Pin(Home())
    end)
    local p = ns.Opt().point
    if p then f:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else f:SetPoint("RIGHT", UIParent, "RIGHT", -40, 60) end

    -- Level, share of the level done
    f.level = UI.Text(f, 13, core.BACCENT)
    f.level:SetPoint("TOPLEFT", PAD, -9)
    f.rate = UI.Text(f, 12, P.muted, "RIGHT")
    f.rate:SetPoint("TOPRIGHT", -30, -9)
    local close = CreateFrame("Button", nil, f)
    close:SetSize(18, 18)
    close:SetPoint("TOPRIGHT", -7, -7)
    local x = UI.Icon(close, "Close", 9)
    x:SetPoint("CENTER")
    UI.Tip(close, L["Stop the guide"])
    close:SetScript("OnClick", function() core.Leveling:Stop() end)
    -- Blizzard theme: the game's own window, with its title bar and red cross
    f.stone = f:CreateTexture(nil, "BACKGROUND")
    f.stone:SetAllPoints()
    f.stone:Hide()
    core.BannerFrame(f)
    if core.GameFrame(f, "FieldGuide", { close = function() core.Leveling:Stop() end }) then
        close:Hide()
        f.stone:Show()
        f.rate:SetPoint("TOPRIGHT", -PAD, -9)
        if type(f.skin.CloseButton) == "table" then UI.Tip(f.skin.CloseButton, L["Stop the guide"]) end
    end
    f.barBg = f:CreateTexture(nil, "ARTWORK", nil, 1)
    f.barBg:SetPoint("TOPLEFT", PAD, -27)
    f.barBg:SetPoint("TOPRIGHT", -PAD, -27)
    f.barBg:SetHeight(3)
    f.barBg:SetColorTexture(P.border[1], P.border[2], P.border[3], 1)
    f.bar = f:CreateTexture(nil, "ARTWORK", nil, 2)
    f.bar:SetPoint("TOPLEFT", f.barBg)
    f.bar:SetHeight(3)
    f.bar:SetColorTexture(core.BACCENT[1], core.BACCENT[2], core.BACCENT[3], 1)
    if f.banner then
        f.barBg:SetColorTexture(0, 0, 0, 0.6)
        f.barBg:SetHeight(5)
        f.bar:SetHeight(5)
    end

    -- Present step: direction and distance on the left, what to do on the right
    local c = UI.Box(f, "card")
    f.card = c
    c:SetPoint("TOPLEFT", PAD, -38)
    c:SetPoint("TOPRIGHT", -PAD, -38)
    c.mark = c:CreateTexture(nil, "OVERLAY")
    c.mark:SetPoint("TOPLEFT", 0, 0)
    c.mark:SetPoint("BOTTOMLEFT", 0, 0)
    c.mark:SetWidth(2)
    c.hover = c:CreateTexture(nil, "BORDER")
    c.hover:SetPoint("TOPLEFT", 1, -1)
    c.hover:SetPoint("BOTTOMRIGHT", -1, 1)
    c.hover:SetColorTexture(P.hover[1], P.hover[2], P.hover[3], 1)
    c.hover:Hide()
    ns.QuestLog.Line(c, f)
    f.arrow = c:CreateTexture(nil, "OVERLAY")
    f.arrow:SetTexture(core.Book() and core.BOOK_ART .. "Arrow" or core.MEDIA .. "Arrow")
    f.arrow:SetSize(30, 30)
    f.arrow:SetPoint("TOP", c, "TOPLEFT", 29, -8)
    if core.Book() then
        f.arrow:SetSize(38, 38)
        f.arrow:SetPoint("TOP", c, "TOPLEFT", 29, -5)
        f.gem = c:CreateTexture(nil, "OVERLAY", nil, 1)
        f.gem:SetTexture(core.BOOK_ART .. "Gem")
        f.gem:SetAllPoints(f.arrow)
    end
    f.dist = UI.Text(c, 11, P.muted, "CENTER")
    f.dist:SetPoint("TOP", c, "TOPLEFT", 29, -42)
    f.kind = UI.Text(c, 11, P.muted)
    f.title = UI.Text(c, 14)
    f.title:SetWordWrap(true)
    f.lines = UI.Text(c, 12, P.muted)
    f.lines:SetWordWrap(true)
    f.lines:SetSpacing(2)

    -- Next steps
    f.nextHead = UI.Text(f, 11, core.BACCENT)
    f.nextHead:SetText(L["Route ahead"])
    f.nextRule = Rule(f)
    f.nextRule:SetPoint("LEFT", f.nextHead, "RIGHT", 8, 0)
    f.nextRule:SetPoint("RIGHT", f, "RIGHT", -PAD, 0)
    f.nextRule:SetPoint("TOP", f.nextHead, "CENTER", 0, 0)
    f.rows = {}

    -- Held at the bottom
    f.footRule = Rule(f)
    f.party = UI.Text(f, 11, P.muted)
    f.party:SetWordWrap(true)
    f.party:SetSpacing(2)
    f.skip = SmallButton(f, L["Skip"], L["Leave this quest out of the guide"], Panel.AskSkip)
    f.again = SmallButton(f, L["Recompute"], L["Compute the route again from here"], function() Guide.Replan("asked", true) end)
    f.page = SmallButton(f, L["Details"], L["Open the levelling page"], function() core.Window:ShowPage("leveling") end)
    f.page:SetPoint("BOTTOMRIGHT", -PAD, PAD)
    f.grips = {}
    for _, d in ipairs({ { 0, 1 }, { 0, -1 }, { -1, 0 }, { 1, 0 }, { -1, 1 }, { 1, 1 }, { -1, -1 }, { 1, -1 } }) do
        f.grips[#f.grips + 1] = Grip(d[1], d[2])
    end
    f:SetScript("OnUpdate", function(self, e)
        self.wait = (self.wait or 0) - e
        if self.wait > 0 then return end
        self.wait = 0.05
        Panel.Turn()
    end)
end

-- Direction of the way ahead, seen from where the player looks
function Panel.Turn()
    local angle = f.pointing and ns.Opt().arrow and ns.Compass.Angle()
    f.arrow:SetShown(angle and true or false)
    if f.gem then f.gem:SetShown(angle and true or false) end
    if not angle then return end
    f.arrow:SetRotation(angle)
    if f.gem then
        f.gem:SetRotation(angle)
        f.gem:SetVertexColor(ns.Compass.GemTint(angle))
        return
    end
    f.arrow:SetVertexColor(core.BACCENT[1], core.BACCENT[2], core.BACCENT[3], 1)
end

local function Color(c, text) return core.Hex(c) .. text .. "|r" end

-- Lines about the others: who is awaited, who has no FieldGuide, why the escort is held back
function Panel.PartyLines()
    local t = {}
    if not Sync.On() then return t end
    local list, without = Sync.List()
    local s = Guide.Step()
    if s and s.kind == "accept" then
        for _, r in ipairs(ns.Opt().escort and Guide.Blocked(s.q.id) or {}) do t[#t + 1] = "|cffff6b6b" .. Guide.ReasonText(r) .. "|r" end
    end
    if #list > 0 then
        if #t == 0 then
            if #Guide.waiting > 0 then t[#t + 1] = L["Waiting for: %s"]:format(table.concat(Guide.waiting, ", "))
            else
                local names = {}
                for _, m in ipairs(list) do names[#names + 1] = m.name end
                t[#t + 1] = L["Guide shared with: %s"]:format(table.concat(names, ", "))
            end
        end
        if Guide.chief then t[#t + 1] = L["Route led by %s"]:format(Guide.chief) end
    end
    for _, m in ipairs(without) do
        t[#t + 1] = (m.other and L["%s has another version of the guide"] or L["%s does not use the guide"]):format(m.name)
    end
    if Sync.refused then t[#t + 1] = L["The game refuses the messages to the group (trial account or restricted area)."] end
    return t
end

-- "Take the quest from Krusk  -  The Barrens"
function Panel.Where(st)
    local zone = Draw.ZoneOf(st.place.m, st.place.x, st.place.y)
    return Guide.Text(st):gsub("\n.*", "") .. (zone and "  -  " .. zone or "")
end

function Panel.Update()
    if not f or not f:IsShown() then return end
    local lvl = State.level
    f:SetWidth(Width())
    for _, g in ipairs(f.grips) do g:SetShown(not ns.Opt().lock) end
    f.level:SetText(L["Level %d"]:format(lvl))
    local share = State.xpMax > 0 and lvl < Quests.MAX_LEVEL and State.xp / State.xpMax or 1
    f.bar:SetWidth(max(0.01, (f:GetWidth() - 2 * PAD) * share))
    local rate = State.Rate()
    f.rate:SetText(rate and rate > 0 and L["%s XP/h, level in %s"]:format(Panel.Number(rate), Panel.Duration(State.ToLevel())) or "")
    -- Too narrow for both: the XP per hour alone
    if f.level:GetStringWidth() + f.rate:GetStringWidth() + PAD + 40 > f:GetWidth() then
        f.rate:SetText(rate and rate > 0 and (L["%s XP/h, level in %s"]:format(Panel.Number(rate), ""):match("^[^,，、]+")) or "")
    end

    -- Present step
    local s, D = Guide.Step(), ns.Dungeon
    local kind, title, lines, dist, tint, coming = "", "", "", "", nil, {}
    local capped = not State.inside and lvl >= Quests.MAX_LEVEL
    if State.inside and D.now then
        local g = D.goal
        kind = HEX.dim .. (D.name or "") .. "|r"
        title = g and (g.title or "") or #D.now.bosses > 0 and L["Nothing left to do here"] or L["Bosses not known here yet: follow the way"]
        local t = {}
        if g and (g.text or g.kind == "boss") then t[1] = g.text or L["Boss"] end
        local hint = D.Hint()
        if hint then t[#t + 1] = HEX.light .. hint .. "|r" end
        lines = table.concat(t, "\n")
        tint = g and Draw.KIND[g.kind]
        if g and g.yards and g.yards < 1e5 then dist = (D.sure and "" or "~") .. L["%d yd"]:format(g.yards) end
        for i = 2, #D.goals do
            local n = D.goals[i]
            coming[#coming + 1] = { kind = n.kind, color = Draw.KIND[n.kind], text = n.title or "" }
        end
    elseif State.inside then
        title, lines = L["Guide paused inside"], L["It goes on as soon as you come out."]
    elseif capped then
        title = ""      -- the level is already at the top: no card at all
    elseif not s then
        title = L["Computing the route..."]
    else
        tint = Draw.KIND[s.kind]
        kind = Color(tint, Panel.KindLabel(s)) .. (s.q and "  " .. HEX.dim .. L["quest of level %d"]:format(s.q.level) .. "|r" or "")
        title = Guide.Title(s)
        local t = { Guide.Text(s) }
        local leg = Guide.LegText()
        if leg then table.insert(t, 1, HEX.light .. leg .. "|r") end
        local nodes = ns.Harvest.Text()
        if nodes then t[#t + 1] = HEX.muted .. L["On the way"] .. core.COLON .. nodes .. "|r" end
        lines = table.concat(t, "\n")
        if Guide.left and not Guide.flying then dist = Guide.AtWork() and L["here"] or L["%d yd"]:format(Guide.left) end
        for i = Guide.plan.at + 1, min(#Guide.plan.steps, Guide.plan.at + MAX_ROWS) do
            local st = Guide.plan.steps[i]
            coming[#coming + 1] = { kind = st.kind, color = Draw.KIND[st.kind], text = Panel.KindLabel(st) .. core.COLON .. Guide.Title(st), step = st }
        end
    end
    -- The column of the arrow is there only when there is somewhere to go
    -- (and the arrow has not been taken out of the panel)
    f.pointing = tint ~= nil and not ns.Compass.Free()
    if not f.pointing then
        f.arrow:Hide()
        if f.gem then f.gem:Hide() end
        dist = ""
    end
    local c, left, y = f.card, f.pointing and 58 or 12, 8
    f.kind:SetText(kind)
    f.title:SetText(title)
    f.lines:SetText(lines)
    f.dist:SetText(dist)
    c.mark:SetShown(tint ~= nil)
    if tint then c.mark:SetColorTexture(tint[1], tint[2], tint[3], 1) end
    local function Place(fs, gap)
        fs:SetShown(fs:GetText() ~= nil and fs:GetText() ~= "")
        if not fs:IsShown() then return end
        fs:ClearAllPoints()
        fs:SetPoint("TOPLEFT", left, -y)
        y = y + UI.Fit(fs, f:GetWidth() - 2 * PAD - left - 8) + gap
    end
    Place(f.kind, 3)
    Place(f.title, 4)
    Place(f.lines, 4)
    y = y + 4
    if f.pointing then y = max(y, dist ~= "" and 62 or 46) end
    c:SetHeight(y)
    c:SetShown(title ~= "")
    c.step = not State.inside and not capped and s or nil
    y = title ~= "" and 38 + y or 34

    -- Bottom: party, then the buttons
    f.skip:SetShown(s ~= nil and (not Guide.chief or s.kind == "flight") and not State.inside and not capped)
    f.again:SetShown(not Guide.chief and not State.inside and not capped)
    -- Recompute on the left, Details on the right, Skip halfway between them
    f.again:ClearAllPoints()
    f.again:SetPoint("BOTTOMLEFT", PAD, PAD)
    local from = f.again:IsShown() and PAD + f.again:GetWidth() or PAD
    local to = f:GetWidth() - PAD - f.page:GetWidth()
    f.skip:ClearAllPoints()
    f.skip:SetPoint("BOTTOMLEFT", floor((from + to - f.skip:GetWidth()) / 2 + 0.5), PAD)
    -- The step asked about is over: the question goes away
    if Panel.asked and Panel.asked ~= StepKey(s) then
        Panel.asked = nil
        StaticPopup_Hide("FIELDGUIDE_SKIP_STEP")
    end
    local foot = PAD + 22 + 8
    local party = table.concat(Panel.PartyLines(), "\n")
    f.party:SetText(party)
    f.party:SetShown(party ~= "")
    f.footRule:SetShown(party ~= "" and title ~= "")
    if party ~= "" then
        f.party:ClearAllPoints()
        f.party:SetPoint("BOTTOMLEFT", PAD + 2, foot)
        foot = foot + UI.Fit(f.party, f:GetWidth() - 2 * PAD - 4) + 7
        f.footRule:ClearAllPoints()
        f.footRule:SetPoint("BOTTOMLEFT", PAD, foot)
        f.footRule:SetPoint("BOTTOMRIGHT", -PAD, foot)
        foot = foot + (title ~= "" and 8 or 0)
    end

    -- Next steps: as many as chosen in the options, or as many as the height given by hand can hold
    local fixed = #coming > 0 and ns.Opt().height
    f.sizable = #coming > 0
    f.minHeight = y + foot + (foot > PAD + 30 and 6 or 2)
    local limit = fixed and MAX_ROWS or min(ns.Opt().next, MAX_ROWS)
    local n, top, full = 0, y + 28, y + 28
    local count, plain, height = min(#coming, limit), {}, {}
    for i = 1, count do
        local r, e = Row(i), coming[i]
        r:SetWidth(f:GetWidth() - 2 * PAD)
        r.text:SetText(e.text)
        r.sub:SetText(fixed and e.step and Panel.Where(e.step) or "")
        plain[i] = max(ROW, UI.Fit(r.text, f:GetWidth() - 2 * PAD - 24) + 5)
        r.sub:SetWidth(f:GetWidth() - 2 * PAD - 24)
        height[i] = plain[i] + (r.sub:GetText() ~= "" and 15 or 0)
        full = full + height[i]
    end
    -- Height given by hand: more steps first, then who and where under each of them
    if fixed then fixed = min(fixed, full + foot + 4) end
    local spare = fixed and fixed - foot - 2 - top or 0
    if fixed then for i = 1, count do spare = spare - plain[i] end end
    for i = 1, count do
        local r = f.rows[i]
        local h = plain[i]
        if fixed and top + h > fixed - foot - 2 then break end
        local more = height[i] - plain[i]
        local detail = fixed and more > 0 and spare >= more
        if detail then h, spare = height[i], spare - more end
        r.sub:SetShown(detail and true or false)
        n = i
        r.step = coming[i].step
        local k = coming[i].color
        if f.banner then core.SetMark(r.dot, coming[i].kind) else r.dot:SetVertexColor(k[1], k[2], k[3], 1) end
        r:ClearAllPoints()
        r:SetPoint("TOPLEFT", PAD, -top)
        r:SetPoint("TOPRIGHT", -PAD, -top)
        r:SetHeight(h)
        r:Show()
        top = top + h
    end
    f.fullHeight = full + foot + 4
    for i = n + 1, #f.rows do f.rows[i]:Hide() end
    local head, told = Guide.Heading()
    f.nextHead:SetText(State.inside and L["Route ahead"] or head)
    local hc = told and P.text or core.BACCENT
    f.nextHead:SetTextColor(hc[1], hc[2], hc[3])
    f.nextHead:SetShown(n > 0)
    f.nextRule:SetShown(n > 0)
    f.nextHead:ClearAllPoints()
    f.nextHead:SetPoint("TOPLEFT", PAD + 2, -(y + 9))
    local tall = n > 0 and top + foot + 4 or f.minHeight
    if fixed then tall = max(f.minHeight, fixed) end
    f:SetHeight(floor(tall + 0.5))
end

function Panel.Refresh()
    if Guide.on and ns.Opt().panel then
        if not f then Create() end
        f:SetScale(ns.Opt().scale)
        local c = P.win
        f:SetBackdropColor(c[1], c[2], c[3], ns.Opt().alpha)
        if f.skin then core.PaintBackground(f.stone, ns.Opt().alpha) end
        if f.banner then f.banner:Paint(ns.Opt().alpha) end
        local a = P.card
        f.card:SetBackdropColor(a[1], a[2], a[3], ns.Opt().alpha)
        f:Show()
        Panel.Update()
        if not ns.Opt().point then Pin(Home()) end
    elseif f then
        f:Hide()
    end
end
-- Theme change: built again with the new look
function Panel.Release()
    if f then f:Hide() f:SetParent(nil) f = nil end
    Panel.Refresh()
end

for _, e in ipairs({ "shown", "options" }) do ns.On(e, Panel.Refresh) end
for _, e in ipairs({ "update", "second", "path", "dungeon" }) do ns.On(e, Panel.Update) end
