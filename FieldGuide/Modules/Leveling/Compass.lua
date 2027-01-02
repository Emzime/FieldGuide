-- Direction arrow on its own, to be placed anywhere on the screen, with the distance left and the present step
local core = select(2, ...)
local ns = core.Leveling.module
local L, UI = ns.L, core.UI
local State, Guide = ns.State, ns.Guide
local atan2, floor, pi, abs = math.atan2, math.floor, math.pi, math.abs

local Compass = {}
ns.Compass = Compass
local f

-- Is the arrow shown apart from the panel?
-- The compact tracker keeps the arrow inside it
function Compass.Free()
    local o = ns.Opt()
    return o.arrow and o.arrowFree and not (o.panel and o.panelLook == "compact")
end

-- Angle of the way ahead seen from where the player looks (0 = straight ahead, to the left when positive), or nil
function Compass.Angle()
    if State.inside then
        -- The camera's own direction stands for the player's
        local D, Loc = ns.Dungeon, ns.Locate
        local p = D.sure and D.path
        if not p or #p < 4 or not Loc.yaw then return nil end
        local x, y = p[3], p[4]
        for i = 3, #p - 1, 2 do
            x, y = p[i], p[i + 1]
            if (x - p[1]) ^ 2 + (y - p[2]) ^ 2 > 144 then break end
        end
        return atan2(y - p[2], x - p[1]) - Loc.yaw
    end
    if Guide.AtWork() then return nil end
    local x, y = Guide.Ahead(18)
    local facing = GetPlayerFacing and GetPlayerFacing()
    if not x or not State.x or not facing or core.IsSecret(facing) then return nil end
    -- North is x, west is y; angles grow to the left, like the game's facing
    return atan2(y - State.y, x - State.x) - facing
end

-- What the arrow points to: distance (text), title, or nil when there is nowhere to go
function Compass.Target()
    if State.inside then
        local D = ns.Dungeon
        local g = D.now and D.goal
        if not g then return nil end
        return g.yards and g.yards < 1e5 and (D.sure and "" or "~") .. L["%d yd"]:format(g.yards) or "", g.title or ""
    end
    local s = Guide.Step()
    if not s or State.level >= ns.Quests.MAX_LEVEL or Guide.flying then return nil end
    return Guide.left and (Guide.AtWork() and L["here"] or L["%d yd"]:format(Guide.left)) or "", Guide.Title(s)
end

-- Green straight ahead, yellow on the side, red behind
local function Tint(angle)
    local off = abs((angle + pi) % (2 * pi) - pi) / pi
    if off < 0.5 then return 0.30 + 1.30 * off, 0.90 - 0.16 * off, 0.30 - 0.20 * off end
    return 0.95, 0.82 - 1.10 * (off - 0.5), 0.20
end

-- Gem of the book theme's arrow: blue ahead, yellow on the side, red behind
function Compass.GemTint(angle)
    local off = abs((angle + pi) % (2 * pi) - pi) / pi
    if off < 0.15 then return 0.25, 0.75, 1.00 end
    if off < 0.5 then return 1.00, 0.80, 0.15 end
    return 1.00, 0.22, 0.15
end

local function Turn()
    local angle = Compass.Angle()
    f.arrow:SetShown(angle ~= nil)
    f.edge:SetShown(angle ~= nil)
    f.gem:SetShown(angle ~= nil and f.book)
    if not angle then return end
    f.arrow:SetRotation(angle)
    f.edge:SetRotation(angle)
    if f.book then
        f.gem:SetRotation(angle)
        f.gem:SetVertexColor(Compass.GemTint(angle))
        return
    end
    local r, g, b = Tint(angle)
    f.arrow:SetVertexColor(r, g, b, 1)
end

local function Place()
    local p = ns.Opt().arrowPoint
    f:ClearAllPoints()
    if p then f:SetPoint("CENTER", UIParent, "BOTTOMLEFT", p[1] / f:GetScale(), p[2] / f:GetScale())
    else f:SetPoint("CENTER", UIParent, "CENTER", 0, 210 / f:GetScale()) end
end

-- Look of the arrow: plain, or gold with a gem in the book theme
local function Dress()
    local book = core.Book()
    f.book = book
    f.arrow:SetTexture(book and core.BOOK_ART .. "Arrow" or core.MEDIA .. "Arrow")
    f.arrow:SetVertexColor(1, 1, 1, 1)
    f.arrow:SetSize(book and 64 or 48, book and 64 or 48)
    f.edge:SetAlpha(book and 0 or 1)
    f.gem:SetSize(64, 64)
    f.gem:SetShown(book)
    local g = core.BACCENT
    f.plain = f.plain or { f.dist:GetTextColor() }
    if book then f.dist:SetTextColor(g[1], g[2], g[3]) else f.dist:SetTextColor(unpack(f.plain)) end
    for _, fs in ipairs({ f.dist, f.title }) do fs:SetFont(core.Font(), fs == f.dist and (book and 16 or 14) or 11, "OUTLINE") end
end

-- Handle in the corner: the arrow grows and shrinks around its centre
local function Grip()
    local g = CreateFrame("Button", nil, f)
    g:SetSize(16, 16)
    g:SetPoint("BOTTOMRIGHT")
    g:SetAlpha(0)
    local t = UI.Icon(g, "Resize", 12, { 1, 1, 1 })
    t:SetPoint("CENTER")
    local function Reach()
        local x, y = GetCursorPosition()
        local s = UIParent:GetEffectiveScale()
        local cx, cy = f:GetCenter()
        return math.max(20, math.sqrt((x / s - cx * f:GetScale()) ^ 2 + (y / s - cy * f:GetScale()) ^ 2))
    end
    local function Stop()
        if not g:GetScript("OnUpdate") then return end
        g:SetScript("OnUpdate", nil)
        if not f:IsMouseOver() then f.ground:Hide() g:SetAlpha(0) end
    end
    g:SetScript("OnMouseDown", function(_, button)
        if button ~= "LeftButton" or ns.Opt().lock then return end
        GameTooltip_Hide()
        local from, scale = Reach(), ns.Opt().arrowScale
        g:SetScript("OnUpdate", function()
            if not IsMouseButtonDown("LeftButton") then Stop() return end
            local s = math.max(0.5, math.min(2.5, floor(scale * Reach() / from * 20 + 0.5) / 20))
            if s ~= ns.Opt().arrowScale then ns.Opt().arrowScale = s Compass.Refresh() end
        end)
    end)
    g:SetScript("OnMouseUp", Stop)
    g:SetScript("OnHide", Stop)
    g:SetScript("OnDoubleClick", function()
        if ns.Opt().lock then return end
        Stop()
        ns.Opt().arrowScale = 1
        Compass.Refresh()
    end)
    g:SetScript("OnEnter", function(self)
        f.ground:Show()
        g:SetAlpha(1)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText(L["Drag to resize, double-click for the usual size"], 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    g:SetScript("OnLeave", function()
        GameTooltip_Hide()
        if not g:GetScript("OnUpdate") and not f:IsMouseOver() then f.ground:Hide() g:SetAlpha(0) end
    end)
    return g
end

local function Create()
    f = CreateFrame("Frame", nil, UIParent)
    f:SetSize(150, 92)
    f:SetFrameStrata("LOW")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    f.ground = f:CreateTexture(nil, "BACKGROUND")
    f.ground:SetAllPoints()
    f.ground:SetColorTexture(0, 0, 0, 0.45)
    f.ground:Hide()
    f.edge = f:CreateTexture(nil, "ARTWORK", nil, 1)
    f.edge:SetTexture(core.MEDIA .. "Arrow")
    f.edge:SetVertexColor(0, 0, 0, 0.85)
    f.edge:SetSize(56, 56)
    f.edge:SetPoint("CENTER", f, "TOP", 0, -28)
    f.arrow = f:CreateTexture(nil, "ARTWORK", nil, 2)
    f.arrow:SetTexture(core.MEDIA .. "Arrow")
    f.arrow:SetSize(48, 48)
    f.arrow:SetPoint("CENTER", f.edge)
    f.gem = f:CreateTexture(nil, "ARTWORK", nil, 3)
    f.gem:SetTexture(core.BOOK_ART .. "Gem")
    f.gem:SetPoint("CENTER", f.edge)
    f.dist = f:CreateFontString(nil, "OVERLAY")
    f.dist:SetFont(core.Font(), 14, "OUTLINE")
    f.dist:SetPoint("TOP", 0, -58)
    f.title = f:CreateFontString(nil, "OVERLAY")
    f.title:SetFont(core.Font(), 11, "OUTLINE")
    f.title:SetTextColor(0.85, 0.85, 0.85)
    f.title:SetPoint("TOPLEFT", 2, -76)
    f.title:SetPoint("TOPRIGHT", -2, -76)
    f.title:SetJustifyH("CENTER")
    f.title:SetWordWrap(false)
    Dress()
    f.grip = Grip()
    f:SetScript("OnDragStart", function(self) if not ns.Opt().lock then self:StartMoving() end end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        -- Kept in screen units: a change of size does not move it
        local x, y = self:GetCenter()
        if x then ns.Opt().arrowPoint = { x * self:GetScale(), y * self:GetScale() } end
        Place()
    end)
    f:SetScript("OnEnter", function(self)
        self.ground:Show()
        self.grip:SetAlpha(1)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText(L["Drag to place the arrow where you like"], 1, 1, 1, 1, true)
        GameTooltip:AddLine(L["Mouse wheel: make it bigger or smaller"], 0.7, 0.7, 0.7, true)
        GameTooltip:Show()
    end)
    -- Same limits as the slider of the options
    f:SetScript("OnMouseWheel", function(_, way)
        local o = ns.Opt()
        if o.lock then return end
        o.arrowScale = math.max(0.5, math.min(2.5, floor((o.arrowScale + way * 0.1) * 20 + 0.5) / 20))
        Compass.Refresh()
    end)
    f:SetScript("OnLeave", function(self)
        GameTooltip_Hide()
        if self:IsMouseOver() then return end   -- on the handle
        self.ground:Hide()
        self.grip:SetAlpha(0)
    end)
    f:SetScript("OnUpdate", function(self, e)
        self.wait = (self.wait or 0) - e
        if self.wait > 0 then return end
        self.wait = 0.03
        Turn()
    end)
end

function Compass.Update()
    local dist, title
    if Guide.on and Compass.Free() then dist, title = Compass.Target() end
    if not dist then
        if f then f:Hide() end
        return
    end
    if not f then Create() Compass.Refresh() end
    f.dist:SetText(dist)
    f.title:SetText(title)
    if not f:IsShown() then f:Show() Turn() end
end

function Compass.Refresh()
    if f then
        f:SetScale(ns.Opt().arrowScale)
        Place()
        -- Locked: clicks go through to the world
        f:EnableMouse(not ns.Opt().lock)
        f:EnableMouseWheel(not ns.Opt().lock)
        f.grip:SetShown(not ns.Opt().lock)
        if ns.Opt().lock then f.ground:Hide() end
        if f.book ~= core.Book() then Dress() end
        if f.book then local g = core.BACCENT f.dist:SetTextColor(g[1], g[2], g[3]) end
    end
end

for _, e in ipairs({ "shown", "options" }) do ns.On(e, function() Compass.Refresh() Compass.Update() end) end
for _, e in ipairs({ "update", "second", "path", "dungeon" }) do ns.On(e, Compass.Update) end
