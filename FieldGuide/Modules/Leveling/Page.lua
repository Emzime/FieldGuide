-- Page of the levelling guide in the FieldGuide window: start and stop, pace, route ahead, party, quests left out
local ns = select(2, ...).Leveling.module
local core, L = ns.core, ns.L
local State, Guide, Sync, Quests, Draw, Panel = ns.State, ns.Guide, ns.Sync, ns.Quests, ns.Draw, ns.Panel
local floor, max, min = math.floor, math.max, math.min
local UI = core.UI
local P, HEX = core.PAL, core.HEX

local Page = {}
ns.Page = Page

local PAD, GAP = 12, 10
local view

local function Card(parent, title)
    local c = UI.Box(parent, "card")
    c.head = UI.Text(c, 12, core.ACCENT)
    c.head:SetPoint("TOPLEFT", 10, -9)
    c.head:SetText(title)
    c.body = UI.Text(c, 13)
    c.body:SetPoint("TOPLEFT", 10, -28)
    c.body:SetPoint("TOPRIGHT", -10, -28)
    c.body:SetWordWrap(true)
    c.body:SetSpacing(4)
    return c
end

local function Hours(s)
    if s < 36000 then return Panel.Duration(s) end
    return ("%d h"):format(floor(s / 3600 + 0.5))
end

-- The four styles side by side, the chosen one lit
local function Styles(c)
    local card = Card(c, L["Levelling style"])
    card.tabs = {}
    for i, m in ipairs(ns.Planner.ORDER) do
        local b = UI.Box(card, "input", "Button")
        b:SetHeight(28)
        b.mode = m
        b.text = UI.Text(b, 13, P.muted, "CENTER")
        b.text:SetPoint("LEFT", 4, 0)
        b.text:SetPoint("RIGHT", -4, 0)
        b.text:SetText(L["MODE_" .. m])
        UI.Tip(b, L["MODE_" .. m .. "_DESC"])
        UI.HoverBorder(b)
        b:SetScript("OnClick", function()
            if Guide.chief or ns.Opt().mode == m then return end
            ns.Opt().mode = m
            ns.Fire("options")
            Page.Update()
        end)
        card.tabs[i] = b
    end
    card.body:ClearAllPoints()
    card.body:SetPoint("TOPLEFT", 10, -66)
    card.body:SetPoint("TOPRIGHT", -10, -66)
    return card
end

local function Row(i)
    local r = view.rows[i]
    if r then return r end
    r = CreateFrame("Button", nil, view.route)
    r:SetHeight(38)
    r.hover = r:CreateTexture(nil, "BACKGROUND")
    r.hover:SetAllPoints()
    r.hover:SetColorTexture(P.hover[1], P.hover[2], P.hover[3], 1)
    r.hover:Hide()
    r.num = UI.Text(r, 13, P.dim, "CENTER")
    r.num:SetPoint("LEFT", 6, 0)
    r.num:SetWidth(20)
    r.title = UI.Text(r, 13)
    r.title:SetPoint("TOPLEFT", 34, -4)
    r.title:SetPoint("TOPRIGHT", -190, -4)
    r.sub = UI.Text(r, 11, P.muted)
    r.sub:SetPoint("TOPLEFT", 34, -21)
    r.sub:SetPoint("TOPRIGHT", -190, -21)
    r.time = UI.Text(r, 11, P.dim, "RIGHT")
    r.time:SetPoint("RIGHT", -10, 0)
    r.time:SetWidth(176)
    r:SetScript("OnEnter", function(self)
        self.hover:Show()
        GameTooltip:SetOwner(self, "ANCHOR_CURSOR_RIGHT", 16, -16)
        GameTooltip:SetText(Guide.Title(self.step), 1, 0.82, 0)
        GameTooltip:AddLine(Guide.Text(self.step), 1, 1, 1, true)
        GameTooltip:AddLine(L["Click to place a map pin."], 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    r:SetScript("OnLeave", function(self) self.hover:Hide() GameTooltip:Hide() end)
    r:SetScript("OnClick", function(self)
        local s = self.step
        local id, u, v = Draw.MapOf(s.place.m, s.place.x, s.place.y)
        if id then core.PlacePin(id, u * 100, v * 100, Guide.Title(s), Guide.Text(s)) end
    end)
    view.rows[i] = r
    return r
end

local function Create(parent)
    view = CreateFrame("Frame", nil, parent)
    view:SetAllPoints()
    view.scroll = UI.ScrollArea(view)
    view.scroll:SetPoint("TOPLEFT", PAD, -PAD)
    view.scroll:SetPoint("BOTTOMRIGHT", -4, PAD)
    local c = view.scroll.child
    view.start = UI.Box(c, "input", "Button")
    view.start:SetHeight(30)
    view.start:SetPoint("TOPLEFT")
    view.start.text = UI.Text(view.start, 14, P.text, "CENTER")
    view.start.text:SetPoint("CENTER")
    UI.HoverBorder(view.start)
    core.GameButton(view.start)
    view.start:SetScript("OnClick", function() core.Leveling:Toggle() Page.Update() end)
    view.note = UI.Text(c, 12, P.muted)
    view.note:SetPoint("LEFT", view.start, "RIGHT", 12, 0)
    view.note:SetPoint("RIGHT", c, "RIGHT", -16, 0)
    view.style = Styles(c)
    view.pace = Card(c, L["Pace"])
    view.party = Card(c, L["Group"])
    view.route = Card(c, L["Route ahead"])
    view.skipped = Card(c, L["Quests left out"])
    view.back = UI.Box(view.skipped, "input", "Button")
    view.back:SetHeight(24)
    view.back.text = UI.Text(view.back, 12, P.muted, "CENTER")
    view.back.text:SetPoint("CENTER")
    view.back.text:SetText(L["Put them back in the guide"])
    view.back:SetWidth(math.ceil(view.back.text:GetStringWidth()) + 24)
    view.back:SetPoint("BOTTOMLEFT", 10, 10)
    UI.HoverBorder(view.back)
    core.GameButton(view.back)
    view.back:SetScript("OnClick", function() wipe(ns.Char().skipped) Guide.Replan("skip", true) Page.Update() end)
    view.rows = {}
end

function Page.Show(parent)
    if view and view:GetParent() ~= parent then Page.Release() end
    if not view then Create(parent) end
    view:Show()
    Page.Update()
end
function Page.Release()
    if view then view:Hide() view:SetParent(nil) view = nil end
end

function Page.Update()
    if not view or not view:IsVisible() then return end
    local c = view.scroll.child
    local w = (c:GetWidth() or 0) - 14
    if w < 100 then return end
    local on = Guide.on
    local AD = core.ACCENT_DARK
    view.start.text:SetText(on and L["Stop the guide"] or L["Start the guide"])
    view.start:SetWidth(math.ceil(view.start.text:GetStringWidth()) + 40)
    if on then view.start:SetBackdropColor(P.input[1], P.input[2], P.input[3], 1) else view.start:SetBackdropColor(AD[1], AD[2], AD[3], 1) end
    view.note:SetText(L["The route follows your level, XP, quests, place and pace."])
    for _, k in ipairs({ "pace", "party", "route", "skipped" }) do view[k]:SetShown(on and true or false) end
    -- Style: also there before the guide is started
    local st, mode = view.style, ns.Opt().mode
    st:ClearAllPoints()
    st:SetPoint("TOPLEFT", 0, -40)
    st:SetWidth(w)
    local bw = floor((w - 20 - 3 * 6) / 4)
    for i, b in ipairs(st.tabs) do
        local lit = b.mode == mode
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", 10 + (i - 1) * (bw + 6), -28)
        b:SetWidth(bw)
        local bg, fg = lit and AD or P.input, lit and P.text or P.muted
        b:SetBackdropColor(bg[1], bg[2], bg[3], 1)
        b.text:SetTextColor(fg[1], fg[2], fg[3])
        b:SetAlpha(Guide.chief and 0.5 or 1)
    end
    local about = L["MODE_" .. mode .. "_DESC"]
    if Guide.chief then about = L["The style of %s applies to the whole group."]:format(Guide.chief)
    elseif mode == "zone" and on and State.char.zone then about = about .. "\n" .. L["Zone to finish: %s"]:format(core.ZoneName(State.char.zone) or "?") end
    local all, left = ns.Planner.Journey(mode, State.level or 1, State.level and State.xpMax and State.xpMax > 0 and State.xp / State.xpMax or 0, State.pace or 1)
    local total = L["Levels 1 to 60: about %s of play"]:format(Hours(all))
    if left > 0 then total = total .. ".  " .. L["From here: about %s (rough estimate)"]:format(Hours(left)) end
    st.body:SetText(HEX.muted .. about .. "|r\n" .. total)
    local top = 66 + math.ceil(st.body:GetStringHeight()) + 12
    st:SetHeight(top)
    top = 40 + top + GAP
    if not on then c:SetHeight(top) view.scroll:UpdateThumb() return end

    -- Pace and party side by side, or one under the other in a narrow window
    local s = State.session
    local lines = {}
    local rate = State.Rate()
    lines[#lines + 1] = L["Level %d"]:format(State.level) .. HEX.muted .. ("  %s / %s XP|r"):format(Panel.Number(State.xp), Panel.Number(State.xpMax))
    lines[#lines + 1] = rate and rate > 0 and L["%s XP/h, level in %s"]:format(Panel.Number(rate), Panel.Duration(State.ToLevel())) or HEX.muted .. L["XP per hour: measured after a minute of play"] .. "|r"
    if s.xp > 0 then
        lines[#lines + 1] = HEX.muted .. L["Session: %s XP, %d%% from quests, %d%% from creatures"]:format(Panel.Number(s.xp),
            floor(s.quest / s.xp * 100 + 0.5), floor(s.mob / s.xp * 100 + 0.5)) .. "|r"
    end
    lines[#lines + 1] = HEX.muted .. L["Your pace: %d%% of the estimated time"]:format(floor(State.pace * 100 + 0.5)) .. "|r"
    view.pace.body:SetText(table.concat(lines, "\n"))
    local party = Panel.PartyLines()
    if #party == 0 then party[1] = HEX.muted .. L["In a group, players who have FieldGuide follow the same steps together."] .. "|r" end
    view.party.body:SetText(table.concat(party, "\n"))
    local y = top
    local two = w >= 560
    local cw = two and floor((w - GAP) / 2) or w
    local h = {}
    for i, k in ipairs({ "pace", "party" }) do
        view[k]:SetWidth(cw)
        view[k]:ClearAllPoints()
        h[i] = 28 + math.ceil(view[k].body:GetStringHeight()) + 12
    end
    if two then h[1] = max(h[1], h[2]) h[2] = h[1] end
    view.pace:SetPoint("TOPLEFT", 0, -y)
    view.pace:SetHeight(h[1])
    if two then view.party:SetPoint("TOPLEFT", cw + GAP, -y) else y = y + h[1] + GAP view.party:SetPoint("TOPLEFT", 0, -y) end
    view.party:SetHeight(h[2])
    y = y + h[2] + GAP

    -- Steps
    view.route:ClearAllPoints()
    view.route:SetPoint("TOPLEFT", 0, -y)
    view.route:SetWidth(w)
    local plan, n, ry = Guide.plan, 0, 28
    view.route.body:SetText((not plan or not Guide.Step()) and HEX.muted .. (State.level >= Quests.MAX_LEVEL and L["Level 60 reached"] or L["Computing the route..."]) .. "|r" or "")
    if plan then
        for i = plan.at, #plan.steps do
            local st = plan.steps[i]
            n = n + 1
            local r = Row(n)
            r.step = st
            r:ClearAllPoints()
            r:SetPoint("TOPLEFT", 4, -ry)
            r:SetPoint("TOPRIGHT", -4, -ry)
            r.num:SetText(n)
            local col = n == 1 and core.ACCENT or P.dim
            r.num:SetTextColor(col[1], col[2], col[3])
            r.title:SetText(core.Hex(Draw.KIND[st.kind]) .. Panel.KindLabel(st) .. core.COLON .. "|r" .. Guide.Title(st))
            local zone = Draw.ZoneOf(st.place.m, st.place.x, st.place.y)
            r.sub:SetText(Guide.Text(st) .. (zone and "  -  " .. zone or ""))
            -- A route received from the leader comes without its times
            r.time:SetText((st.travel or 0) + (st.work or 0) > 0 and L["trip %s, work %s"]:format(Panel.Duration(st.travel), Panel.Duration(st.work)) or "")
            r:Show()
            ry = ry + 38
        end
    end
    for i = n + 1, #view.rows do view.rows[i]:Hide() end
    if n == 0 then ry = ry + 22 end
    view.route:SetHeight(ry + 8)
    y = y + ry + 8 + GAP

    local names = {}
    for id in pairs(ns.Char().skipped) do names[#names + 1] = Quests.Title(id) end
    table.sort(names)
    view.skipped:SetShown(#names > 0)
    if #names > 0 then
        view.skipped:ClearAllPoints()
        view.skipped:SetPoint("TOPLEFT", 0, -y)
        view.skipped:SetWidth(w)
        view.skipped.body:SetText(HEX.muted .. table.concat(names, ", ") .. "|r")
        local sh = 28 + math.ceil(view.skipped.body:GetStringHeight()) + 46
        view.skipped:SetHeight(sh)
        y = y + sh + GAP
    end
    c:SetHeight(y)
    view.scroll:UpdateThumb()
end

local wait = 0
ns.On("update", Page.Update)
ns.On("shown", Page.Update)
ns.On("second", function()
    wait = wait + 1
    if wait % 4 == 0 then Page.Update() end
end)
