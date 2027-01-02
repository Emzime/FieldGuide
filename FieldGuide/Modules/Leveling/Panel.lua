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
local HEAD = 68           -- top of the step box: level, time to the next one, the way to 60, the bar
local HEAD_SHORT = 36     -- the same in the compact look: one line and the bar

-- Look of the tracker: "full", "compact" (one line and the step, the rest while the mouse is over it),
-- "bare" (no frame, the text over the game, the buttons while the mouse is over it)
local function Look() return ns.Opt().panelLook or "full" end
local KIND_LABEL = { accept = "Take", objective = "Do", turnin = "Hand in", grind = "Kill", flight = "Discover", bind = "Bind", dungeon = "Run" }

function Panel.Duration(s)
    if not s or s == math.huge then return "-" end
    s = floor(s + 0.5)
    if s >= 3600 then return ("%d h %02d"):format(floor(s / 3600), floor(s % 3600 / 60)) end
    if s >= 60 then return ("%d min"):format(floor(s / 60 + 0.5)) end
    return ("%d s"):format(s)
end
-- Long times in hours alone
function Panel.Hours(s)
    if not s or s == math.huge then return "-" end
    if s < 36000 then return Panel.Duration(s) end
    return ("%d h"):format(floor(s / 3600 + 0.5))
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
    if Look() == "bare" then for _, fs in ipairs({ r.text, r.sub }) do fs:SetShadowColor(0, 0, 0, 1) fs:SetShadowOffset(1, -1) end end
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
    -- Under the level: the time before the next one, then the whole way from 1 to 60 and what is left of it
    f.rate = UI.Text(f, 11, P.muted)
    f.rate:SetPoint("TOPLEFT", PAD, -26)
    f.trip = UI.Text(f, 11, P.muted)
    f.trip:SetPoint("TOPLEFT", PAD, -40)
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
        if type(f.skin.CloseButton) == "table" then UI.Tip(f.skin.CloseButton, L["Stop the guide"]) end
    end
    f.barBg = f:CreateTexture(nil, "ARTWORK", nil, 1)
    f.barBg:SetPoint("TOPLEFT", PAD, -HEAD + 11)
    f.barBg:SetPoint("TOPRIGHT", -PAD, -HEAD + 11)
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
    c:SetPoint("TOPLEFT", PAD, -HEAD)
    c:SetPoint("TOPRIGHT", -PAD, -HEAD)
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
    -- The item the quest has the player use, used from here (a secure button: set out of combat only)
    -- (on UIParent, set in place out of combat: a secure button anchored to the panel would lock the panel in combat)
    f.use = CreateFrame("Button", "FieldGuideQuestItem", UIParent, "SecureActionButtonTemplate")
    f.use:SetSize(34, 34)
    f.use:SetFrameStrata("MEDIUM")
    f.use:RegisterForClicks("AnyUp", "AnyDown")
    f.use:SetAttribute("type", "item")
    f.use.icon = f.use:CreateTexture(nil, "ARTWORK")
    f.use.icon:SetAllPoints()
    f.use.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    f.use.cd = CreateFrame("Cooldown", nil, f.use, "CooldownFrameTemplate")
    f.use.cd:SetAllPoints()
    f.use.count = UI.Text(f.use, 11, nil, "RIGHT")
    f.use.count:SetPoint("BOTTOMRIGHT", -2, 2)
    f.use:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    f.use:SetScript("OnEnter", function(b)
        if not b.item then return end
        GameTooltip:SetOwner(b, "ANCHOR_LEFT")
        GameTooltip:SetHyperlink("item:" .. b.item)
        GameTooltip:Show()
    end)
    f.use:SetScript("OnLeave", function() GameTooltip:Hide() end)
    f.use:Hide()
    f.use:RegisterEvent("PLAYER_REGEN_ENABLED")
    f.use:RegisterEvent("BAG_UPDATE_COOLDOWN")
    f.use:RegisterEvent("BAG_UPDATE_DELAYED")
    f.use:SetScript("OnEvent", function() Panel.Update() end)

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
        -- Compact and bare looks: the rest shows while the mouse is over the tracker
        if Look() ~= "full" then
            local over = self:IsMouseOver() or (f.use:IsShown() and f.use:IsMouseOver())
            if over ~= self.over then self.over = over Panel.Update() end
        end
        -- The time left of a timed quest, each second
        self.tick = (self.tick or 0) + 1
        if self.timed and self.tick % 20 == 0 then Panel.Update() end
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

-- Seconds left on a quest of the log that has a time limit, or nil
function Panel.TimeLeft(id)
    if not id or not GetQuestTimers then return nil end
    local timers = { GetQuestTimers() }
    if #timers == 0 then return nil end
    local index
    if C_QuestLog and C_QuestLog.GetLogIndexForQuestID then index = C_QuestLog.GetLogIndexForQuestID(id) end
    if not index and GetNumQuestLogEntries then
        for i = 1, GetNumQuestLogEntries() do
            local qid = select(8, GetQuestLogTitle(i))
            if qid == id then index = i break end
        end
    end
    if not index or core.IsSecret(index) then return nil end
    for i, sec in ipairs(timers) do
        if GetQuestIndexForTimer and GetQuestIndexForTimer(i) == index and not core.IsSecret(sec) then return sec end
    end
    return nil
end

function Panel.Update()
    if not f or not f:IsShown() then return end
    local lvl = State.level
    f:SetWidth(Width())
    for _, g in ipairs(f.grips) do g:SetShown(not ns.Opt().lock) end
    local look = Look()
    local compact = look == "compact"
    local open = look == "full" or f.over
    local head = compact and HEAD_SHORT or HEAD
    f.rate:SetShown(not compact)
    f.trip:SetShown(not compact)
    f.barBg:ClearAllPoints()
    f.barBg:SetPoint("TOPLEFT", PAD, -head + (compact and 9 or 11))
    f.barBg:SetPoint("TOPRIGHT", -PAD, -head + (compact and 9 or 11))
    f.card:ClearAllPoints()
    f.card:SetPoint("TOPLEFT", PAD, -head)
    f.card:SetPoint("TOPRIGHT", -PAD, -head)
    f.level:SetText(L["Level %d"]:format(lvl))
    local share = State.xpMax > 0 and lvl < Quests.MAX_LEVEL and State.xp / State.xpMax or 1
    f.bar:SetWidth(max(0.01, (f:GetWidth() - 2 * PAD) * share))
    local rate = State.Rate()
    local text = ""
    if lvl < Quests.MAX_LEVEL then
        text = L["level %d in %s"]:format(lvl + 1, rate and rate > 0 and Panel.Duration(State.ToLevel()) or "-"):gsub("^%l", string.upper)
        local perHour = rate and rate > 0 and L["%s XP/h, level in %s"]:format(Panel.Number(rate), ""):match("^[^,，、]+")
        if perHour then text = text .. "  ·  " .. perHour end
    end
    f.rate:SetText(text)
    -- Compact: the time to the next level on the line of the level
    if compact and text ~= "" then
        local nextLevel = text:match("^[^·]+"):gsub("%s+$", ""):gsub("^%u", string.lower)
        f.level:SetText(L["Level %d"]:format(lvl) .. "  " .. HEX.muted .. "·  " .. nextLevel .. "|r")
    end
    -- The whole way, from the guide's own reckoning at the player's pace: worked out again at most every 30 seconds
    if lvl < Quests.MAX_LEVEL and (not f.tripAt or GetTime() - f.tripAt > 30 or f.tripLevel ~= lvl) then
        f.tripAt, f.tripLevel = GetTime(), lvl
        local frac = State.xpMax > 0 and State.xp / State.xpMax or 0
        local all, left = ns.Planner.Journey(ns.Opt().mode, lvl, frac, State.pace or 1, State.char and State.Fights() or 1)
        local ra, rl
        if ns.Route then ra, rl = ns.Route.Journey(State.race, State.class, lvl, frac, State.pace or 1) end
        if ra then all, left = ra, rl end
        f.trip:SetText(L["1 to 60: about %s, %s left"]:format(Panel.Hours(all), Panel.Hours(left)))
    elseif lvl >= Quests.MAX_LEVEL then
        f.trip:SetText("")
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
        local here = State.pos and Draw.ZoneOf(State.pos.m, State.x, State.y)
        for i = Guide.plan.at + 1, min(#Guide.plan.steps, Guide.plan.at + MAX_ROWS) do
            local st = Guide.plan.steps[i]
            -- In another zone than the player's: its name after (quests of one chain often share a title)
            local text = Panel.KindLabel(st) .. core.COLON .. Guide.Title(st)
            local zone = st.place and Draw.ZoneOf(st.place.m, st.place.x, st.place.y)
            if zone and here and zone ~= here then text = text .. "  |cff8a8a8a(" .. zone .. ")|r" end
            coming[#coming + 1] = { kind = st.kind, color = Draw.KIND[st.kind], text = text, step = st }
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
    -- An item of the quest of this step to be used, in the bags
    local item
    local q = s and s.q
    for _, id in ipairs(q and q.uses or {}) do
        local n = GetItemCount and GetItemCount(id) or 0
        if not core.IsSecret(n) and n > 0 and GetItemSpell and GetItemSpell(id) then item = id break end
    end
    if not InCombatLockdown() then
        f.use.item = item
        f.use:SetAttribute("item", item and ("item:" .. item) or nil)
        f.use:SetShown(item ~= nil)
    end
    if f.use:IsShown() and f.use.item then
        local id = f.use.item
        f.use.icon:SetTexture(GetItemIcon and GetItemIcon(id) or 134400)
        local n = GetItemCount and GetItemCount(id) or 0
        f.use.count:SetText(not core.IsSecret(n) and n > 1 and n or "")
        local start, dur = 0, 0
        if C_Container and C_Container.GetItemCooldown then start, dur = C_Container.GetItemCooldown(id)
        elseif GetItemCooldown then start, dur = GetItemCooldown(id) end
        if start and dur and not core.IsSecret(start) and dur > 1.5 then f.use.cd:SetCooldown(start, dur) else f.use.cd:SetCooldown(0, 0) end
    end
    local room = 0
    local c, left, y = f.card, f.pointing and 58 or 12, 8
    -- A quest with a time limit: the time left, read from the game
    local timeLeft = Panel.TimeLeft(s and s.q and s.q.id)
    f.timed = timeLeft ~= nil
    if timeLeft then kind = (kind or "") .. "  -  " .. (TIME_REMAINING or "") .. " " .. (SecondsToTime and SecondsToTime(timeLeft) or (floor(timeLeft / 60) .. " min")) end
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
        y = y + UI.Fit(fs, f:GetWidth() - 2 * PAD - left - 8 - room) + gap
    end
    Place(f.kind, 3)
    Place(f.title, 4)
    Place(f.lines, 4)
    y = y + 4
    if f.pointing then y = max(y, dist ~= "" and 62 or 46) end
    c:SetHeight(y)
    c:SetShown(title ~= "")
    -- The item button follows the step's box, out of combat
    if not InCombatLockdown() then
        if f.use.item and c:IsShown() and f:IsShown() and c:GetRight() then
            -- Beside the tracker, on the side of the screen it leaves free: left of it when it stands on the right half
            local k = c:GetEffectiveScale() / UIParent:GetEffectiveScale()
            f.use:SetScale(k)
            f.use:ClearAllPoints()
            local right = (f:GetLeft() + f:GetRight()) / 2 * k > UIParent:GetWidth() / 2
            if right then
                f.use:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", f:GetLeft() - 6, c:GetTop())
            else
                f.use:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", f:GetRight() + 6, c:GetTop())
            end
        else
            f.use:Hide()
        end
    end
    c.step = not State.inside and not capped and s or nil
    y = title ~= "" and head + y or head - 4
    -- Compact or bare, mouse away: the step alone
    if not open then
        for _, w in ipairs({ f.skip, f.again, f.page, f.party, f.footRule, f.nextHead, f.nextRule }) do w:Hide() end
        for _, r in ipairs(f.rows) do r:Hide() end
        f.sizable = false
        f.minHeight = y + 4
        f:SetHeight(floor(y + 4 + 0.5))
        return
    end
    f.page:Show()

    -- Bottom: party, then the buttons
    f.skip:SetShown(s ~= nil and (not Guide.chief or s.kind == "flight" or s.kind == "bind") and not State.inside and not capped)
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
        local bare = Look() == "bare"
        local alpha = bare and 0 or ns.Opt().alpha
        f:SetBackdropColor(c[1], c[2], c[3], alpha)
        local b = P.border
        f:SetBackdropBorderColor(b[1], b[2], b[3], bare and 0 or 1)
        f.card:SetBackdropBorderColor(b[1], b[2], b[3], bare and 0 or 1)
        if f.skin then core.PaintBackground(f.stone, alpha) end
        if f.banner then f.banner:Paint(alpha) end
        local a = P.card
        f.card:SetBackdropColor(a[1], a[2], a[3], alpha)
        -- Over the game: a shadow under each text
        for _, fs in ipairs({ f.level, f.rate, f.trip, f.kind, f.title, f.lines, f.dist, f.nextHead, f.party }) do
            fs:SetShadowColor(0, 0, 0, 1)
            fs:SetShadowOffset(bare and 1 or 0, bare and -1 or 0)
        end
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
