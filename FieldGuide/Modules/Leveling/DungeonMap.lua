-- Plan of the dungeon: ways and rooms drawn from the places where players and creatures walk, bosses, quest objectives, the player
local ns = select(2, ...).Leveling.module
local core, L = ns.core, ns.L
local Dungeon, Locate, Draw, State = ns.Dungeon, ns.Locate, ns.Draw, ns.State
local UI, P = core.BUI, core.BPAL
local floor, max, min = math.floor, math.max, math.min

local Plan = {}
ns.DungeonMap = Plan

local SIZE, TOP = 320, 30
local f

local function Dot(parent, layer, sub)
    local t = parent:CreateTexture(nil, layer, nil, sub)
    t:SetTexture(core.MEDIA .. "Dot")
    return t
end

-- World yards to the moving sheet: north up, west left
local function At(x, y) return (f.west - y) * f.k, (x - f.north) * f.k end

local function Button(label, tip, click)
    local b = UI.Box(f, "input", "Button")
    b:SetSize(20, 20)
    b.text = UI.Text(b, 13, P.muted, "CENTER")
    b.text:SetPoint("CENTER")
    b.text:SetText(label)
    UI.Tip(b, tip)
    UI.HoverBorder(b)
    b:SetScript("OnClick", click)
    return b
end

local function Create()
    f = UI.Box(UIParent, "win")
    f:SetSize(SIZE, SIZE + TOP)
    f:SetFrameStrata("LOW")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self) if not ns.Opt().lock then self:StartMoving() end end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local a, _, b, x, y = self:GetPoint()
        ns.Opt().dungeonPoint = { a, b, x, y }
    end)
    local p = ns.Opt().dungeonPoint
    if p then f:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else f:SetPoint("LEFT", UIParent, "LEFT", 40, 60) end
    f.title = UI.Text(f, 13, core.BACCENT)
    f.title:SetPoint("TOPLEFT", 10, -9)
    f.title:SetPoint("TOPRIGHT", -106, -9)
    local close = Button("x", L["Close"], function() f.closed = true f:Hide() end)
    close:SetPoint("TOPRIGHT", -5, -5)
    local plus = Button("+", L["Zoom in"], function() Plan.Zoom(1.3) end)
    plus:SetPoint("RIGHT", close, "LEFT", -4, 0)
    local minus = Button("-", L["Zoom out"], function() Plan.Zoom(1 / 1.3) end)
    minus:SetPoint("RIGHT", plus, "LEFT", -4, 0)
    f.lockOn = Button("o", L["Keep the map centred on you"], function()
        ns.Opt().dungeonFollow = not ns.Opt().dungeonFollow
        f.dx, f.dy = 0, 0
        Plan.Move()
    end)
    f.lockOn:SetPoint("RIGHT", minus, "LEFT", -4, 0)

    f.view = CreateFrame("Frame", nil, f)
    f.view:SetPoint("TOPLEFT", 4, -TOP)
    f.view:SetPoint("BOTTOMRIGHT", -4, 4)
    f.view:SetClipsChildren(true)
    f.view:EnableMouse(true)
    f.view:EnableMouseWheel(true)
    f.view:SetScript("OnMouseWheel", function(_, d) Plan.Zoom(d > 0 and 1.2 or 1 / 1.2) end)
    -- The sheet carries everything drawn; it slides under the view
    f.sheet = CreateFrame("Frame", nil, f.view)
    f.sheet:SetSize(2, 2)
    f.sheet:SetPoint("CENTER")
    f.view:RegisterForDrag("LeftButton")
    f.view:SetScript("OnDragStart", function() f.drag = { GetCursorPosition() } end)
    f.view:SetScript("OnDragStop", function() f.drag = nil end)
    f.rooms, f.pins = {}, {}
    f.ways = Draw.Lines(f.sheet, "BORDER")
    f.over = CreateFrame("Frame", nil, f.sheet)
    f.over:SetAllPoints()
    f.path = Draw.Lines(f.over, "BORDER")
    f.me = f.over:CreateTexture(nil, "OVERLAY", nil, 7)
    f.me:SetSize(20, 20)
    f.hint = UI.Text(f.view, 11, P.muted, "CENTER")
    f.hint:SetPoint("BOTTOMLEFT", 6, 6)
    f.hint:SetPoint("BOTTOMRIGHT", -6, 6)
    f.hint:SetWordWrap(true)
    f.dx, f.dy = 0, 0
    local wait = 0
    f:SetScript("OnUpdate", function(_, e)
        if f.drag then
            local x, y = GetCursorPosition()
            local s = f:GetEffectiveScale()
            ns.Opt().dungeonFollow = false
            f.dx, f.dy = f.dx + (x - f.drag[1]) / s, f.dy + (y - f.drag[2]) / s
            f.drag[1], f.drag[2] = x, y
            Plan.Move()
        end
        wait = wait - e
        if wait > 0 then return end
        wait = 0.1
        Plan.Me()
    end)
end

local function Pin(i)
    local p = f.pins[i]
    if p then return p end
    p = CreateFrame("Button", nil, f.over)
    p.back = Dot(p, "ARTWORK", 1)
    p.back:SetVertexColor(0, 0, 0, 0.9)
    p.back:SetAllPoints()
    p.dot = Dot(p, "ARTWORK", 2)
    p.dot:SetPoint("TOPLEFT", 2, -2)
    p.dot:SetPoint("BOTTOMRIGHT", -2, 2)
    p:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.name or "", 1, 0.82, 0)
        if self.note then GameTooltip:AddLine(self.note, 1, 1, 1, true) end
        if self.npc then GameTooltip:AddLine(Dungeon.dead[self.npc] and L["Click: still to defeat"] or L["Click: already defeated"], 0.7, 0.7, 0.7) end
        GameTooltip:Show()
    end)
    p:SetScript("OnLeave", GameTooltip_Hide)
    p:SetScript("OnClick", function(self) if self.npc then Dungeon.Toggle(self.npc) end end)
    f.pins[i] = p
    return p
end

-- Scale that shows the whole dungeon, and its middle
local function Fit(d)
    local x0, x1, y0, y1 = 1e9, -1e9, 1e9, -1e9
    -- Wings far from each other: only the one the player is in
    local at = #d.entrances > 1 and Dungeon.Where()
    local function See(x, y)
        if at and (x - at.x) ^ 2 + (y - at.y) ^ 2 > 700 ^ 2 then return end
        x0, x1, y0, y1 = min(x0, x), max(x1, x), min(y0, y), max(y1, y)
    end
    for _, p in ipairs(d.floor) do See(p.x, p.y) end
    for _, l in ipairs(d.net.lines) do for i = 1, #l, 2 do See(l[i], l[i + 1]) end end
    for _, b in ipairs(d.bosses) do See(b.x, b.y) end
    if x0 > x1 then x0, x1, y0, y1 = at and at.x or 0, at and at.x or 0, at and at.y or 0, at and at.y or 0 end
    f.north, f.west = (x0 + x1) / 2, (y0 + y1) / 2
    f.fit = (SIZE - 30) / max(60, x1 - x0, y1 - y0)
end

-- Everything that does not move: drawn again only for another dungeon or another zoom
function Plan.Draw()
    local d = Dungeon.now
    if not (f and d) then return end
    f.id = d.id
    Fit(d)
    f.k = f.fit * ns.Opt().dungeonZoom
    local tone = core.Book() and P.sel or P.border
    for i, p in ipairs(d.floor) do
        local t = f.rooms[i]
        if not t then t = Dot(f.sheet, "BACKGROUND") f.rooms[i] = t end
        local x, y = At(p.x, p.y)
        t:SetSize(26 * f.k, 26 * f.k)
        t:SetVertexColor(tone[1], tone[2], tone[3], 0.75)
        t:SetPoint("CENTER", f.sheet, "CENTER", x, y)
        t:Show()
    end
    for i = #d.floor + 1, #f.rooms do f.rooms[i]:Hide() end
    f.ways.Reset()
    for _, l in ipairs(d.net.lines) do
        for i = 1, #l - 3, 2 do
            local ax, ay = At(l[i], l[i + 1])
            local bx, by = At(l[i + 2], l[i + 3])
            f.ways.Add(ax, ay, bx, by, l.main and P.muted or P.dim, l.main and 1.6 or 1.1, 0.7)
        end
    end
    f.ways.Finish()
    Plan.Move()
end

-- Goals, bosses and path
function Plan.Move()
    local d = Dungeon.now
    if not (f and d and f.k and f:IsShown()) then return end
    f.title:SetText(Dungeon.name or "")
    -- Found in another wing than first thought
    local w = Dungeon.Where()
    if w and #d.entrances > 1 and (w.x - f.north) ^ 2 + (w.y - f.west) ^ 2 > 700 ^ 2 then
        f.north, f.west = w.x, w.y
        Plan.Draw()
        return
    end
    local n = 0
    local function Put(p, kind, size, name, note, npc, faded)
        n = n + 1
        local b = Pin(n)
        local c = Draw.KIND[kind] or P.muted
        b.name, b.note, b.npc = name, note, npc
        b:SetSize(size, size)
        b.dot:SetVertexColor(c[1], c[2], c[3], 1)
        b:SetAlpha(faded and 0.35 or 1)
        local x, y = At(p.x, p.y)
        b:ClearAllPoints()
        b:SetPoint("CENTER", f.sheet, "CENTER", x, y)
        b:Show()
    end
    for _, e in ipairs(d.entrances) do Put(e, "none", 9, L["Entrance"]) end
    for _, b in ipairs(d.rares) do Put(b, "grind", 9, ns.Quests.Npc(b.npc), L["Rare"]) end
    for _, b in ipairs(d.bosses) do Put(b, "boss", 14, Dungeon.BossName(b), L["Boss"], b.npc, Dungeon.dead[b.npc]) end
    for _, g in ipairs(Dungeon.goals) do
        if g.kind ~= "boss" then for _, p in ipairs(g.places) do Put(p, g.kind, g == Dungeon.goal and 14 or 11, g.title, g.text) end end
    end
    for i = n + 1, #f.pins do f.pins[i]:Hide() end
    f.path.Reset()
    local p = Dungeon.path
    if p then
        for i = 1, #p - 3, 2 do
            local ax, ay = At(p[i], p[i + 1])
            local bx, by = At(p[i + 2], p[i + 3])
            f.path.Add(ax, ay, bx, by, core.BACCENT, 3, 1)
        end
    end
    f.path.Finish()
    local hint = Dungeon.Hint() or d.approx and L["Way approximate in this dungeon."]
    f.hint:SetText(hint or "")
    Plan.Me()
end

function Plan.Me()
    local d = Dungeon.now
    if not (f and d and f.k) then return end
    local at, sure = Dungeon.Where()
    if at then
        local x, y = At(at.x, at.y)
        f.me:ClearAllPoints()
        f.me:SetPoint("CENTER", f.sheet, "CENTER", x, y)
        if sure then
            f.me:SetTexture(core.MEDIA .. "Arrow")
            f.me:SetRotation(Locate.yaw or 0)
        else
            f.me:SetTexture(core.MEDIA .. "Dot")
            f.me:SetRotation(0)
        end
        f.me:SetVertexColor(1, 1, 1, sure and 1 or 0.6)
        f.me:SetSize(sure and 20 or 10, sure and 20 or 10)
        f.me:Show()
    else
        f.me:Hide()
    end
    local x, y = f.dx, f.dy
    if ns.Opt().dungeonFollow and at and ns.Opt().dungeonZoom > 1.05 then
        local u, v = At(at.x, at.y)
        x, y = -u, -v
        f.dx, f.dy = x, y
    end
    f.sheet:SetPoint("CENTER", f.view, "CENTER", x, y)
end

function Plan.Zoom(by)
    local z = max(1, min(8, ns.Opt().dungeonZoom * by))
    f.dx, f.dy = f.dx * z / ns.Opt().dungeonZoom, f.dy * z / ns.Opt().dungeonZoom
    ns.Opt().dungeonZoom = z
    if z == 1 then f.dx, f.dy = 0, 0 end
    Plan.Draw()
end

function Plan.Refresh()
    if Dungeon.now and ns.Guide.on and ns.Opt().dungeonMap and not (f and f.closed) then
        if not f then Create() end
        f:SetBackdropColor(P.win[1], P.win[2], P.win[3], ns.Opt().alpha)
        f:SetScale(ns.Opt().scale)
        f:Show()
        Plan.Draw()
    elseif f then
        f:Hide()
    end
end
function Plan.Release()
    if f then f:Hide() f:SetParent(nil) f = nil end
    Plan.Refresh()
end
ns.On("dungeon", function()
    if f then f.closed = nil end
    Plan.Refresh()
end)
ns.On("options", Plan.Refresh)
ns.On("shown", Plan.Refresh)
ns.On("dungeonmove", Plan.Move)
