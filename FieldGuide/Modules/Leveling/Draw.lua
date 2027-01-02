-- The way on the world map and on the minimap, drawn from the player's position and shortened while walking
local ns = select(2, ...).Leveling.module
local core, State, Guide = ns.core, ns.State, ns.Guide
local floor, max, min, sqrt, cos, sin, abs = math.floor, math.max, math.min, math.sqrt, math.cos, math.sin, math.abs
local HBD = LibStub("HereBeDragons-2.0")

local Draw = {}
ns.Draw = Draw

local COLOR = {
    walk = { 0.98, 0.80, 0.20 }, fly = { 0.35, 0.75, 1.00 }, ride = { 0.35, 0.75, 1.00 }, hearth = { 0.60, 0.90, 0.60 },
}
Draw.KIND = { accept = { 1.00, 0.82, 0.10 }, objective = { 0.95, 0.45, 0.30 }, turnin = { 0.35, 0.85, 0.40 }, grind = { 0.80, 0.55, 0.95 }, flight = { 0.40, 0.75, 1.00 }, bind = { 0.55, 0.85, 0.95 }, dungeon = { 0.95, 0.30, 0.55 }, boss = { 0.90, 0.25, 0.25 } }

Draw.NODE = { herb = { 0.45, 0.95, 0.35 }, ore = { 1.00, 0.62, 0.25 } }

-- Smallest zone map that holds a world position (its name, for places without one)
local zones
local function ZoneMaps()
    if zones then return zones end
    zones = {}
    for id, d in pairs(HBD.mapData or {}) do
        if d.mapType == 3 and d[1] and d[1] > 0 then zones[#zones + 1] = { id, d.instance, d[1] * (d[2] or 1) } end
    end
    table.sort(zones, function(a, b) return a[3] < b[3] end)
    return zones
end
function Draw.MapOf(m, x, y)
    for _, z in ipairs(ZoneMaps()) do
        if z[2] == m then
            local u, v = HBD:GetZoneCoordinatesFromWorld(y, x, z[1])
            if u and u > 0 and u < 1 and v > 0 and v < 1 then return z[1], u, v end
        end
    end
end
-- The rectangles of the zone maps overlap (Tarren Mill is also on the map of the Alterac Mountains): outside the
-- cities, the zone is the one of the nearest place known
local CITY = { [1453] = true, [1454] = true, [1455] = true, [1456] = true, [1457] = true, [1458] = true }
function Draw.ZoneOf(m, x, y)
    local id = Draw.MapOf(m, x, y)
    if id and not CITY[id] then
        local h = ns.World.Hub(m, x, y)
        local zone = h and ns.World.Zone({ m = m, h = h })
        if zone and HBD.mapData[zone] and HBD:GetZoneCoordinatesFromWorld(y, x, zone) then id = zone end
    end
    return id and core.ZoneName(id)
end

-- Pool of lines on a frame: each one with a dark edge to stay readable on any ground
local function Lines(parent, layer)
    local pool, n = {}, 0
    local P = {}
    function P.Reset() n = 0 end
    function P.Add(ax, ay, bx, by, c, width, alpha)
        n = n + 1
        local l = pool[n]
        if not l then
            l = { parent:CreateLine(nil, layer, nil, 1), parent:CreateLine(nil, layer, nil, 2) }
            pool[n] = l
        end
        l[1]:SetColorTexture(0, 0, 0, 0.85 * alpha)
        l[1]:SetThickness(width * 1.9)
        l[2]:SetColorTexture(c[1], c[2], c[3], alpha)
        l[2]:SetThickness(width)
        for i = 1, 2 do
            l[i]:SetStartPoint(P.anchor, parent, ax, ay)
            l[i]:SetEndPoint(P.anchor, parent, bx, by)
            l[i]:Show()
        end
    end
    function P.Finish() for i = n + 1, #pool do pool[i][1]:Hide() pool[i][2]:Hide() end end
    P.anchor = "CENTER"
    return P
end

-- Part of a segment inside a box (nil: outside)
local function ClipBox(ax, ay, bx, by, x0, y0, x1, y1)
    local t0, t1, dx, dy = 0, 1, bx - ax, by - ay
    for i = 1, 4 do
        local p = i == 1 and -dx or i == 2 and dx or i == 3 and -dy or dy
        local q = i == 1 and ax - x0 or i == 2 and x1 - ax or i == 3 and ay - y0 or y1 - ay
        if p == 0 then if q < 0 then return nil end
        else
            local r = q / p
            if p < 0 then if r > t1 then return nil elseif r > t0 then t0 = r end
            else if r < t0 then return nil elseif r < t1 then t1 = r end end
        end
    end
    return ax + t0 * dx, ay + t0 * dy, ax + t1 * dx, ay + t1 * dy
end
local function ClipCircle(ax, ay, bx, by, r)
    local dx, dy = bx - ax, by - ay
    local a = dx * dx + dy * dy
    if a == 0 then return nil end
    local b, c = 2 * (ax * dx + ay * dy), ax * ax + ay * ay - r * r
    local d = b * b - 4 * a * c
    if d <= 0 then return nil end
    d = sqrt(d)
    local t0, t1 = max(0, (-b - d) / (2 * a)), min(1, (-b + d) / (2 * a))
    if t0 >= t1 then return nil end
    return ax + t0 * dx, ay + t0 * dy, ax + t1 * dx, ay + t1 * dy
end
Draw.ClipBox, Draw.ClipCircle, Draw.Lines = ClipBox, ClipCircle, Lines

-- Every piece of the trip still ahead: fn(x1, y1, x2, y2, kind, map)
local AHEAD = 12          -- yards ahead on the way the line from the player aims at
local function Pieces(fn)
    local legs, at = Guide.legs, Guide.at or 1
    local x, y, m = State.x, State.y, State.pos and State.pos.m
    if not m then return end
    -- In the area of the quest (creatures to kill, things to pick up): nowhere to go, no line on the maps
    if Guide.AtWork() then return end
    for i = at, #legs do
        local leg = legs[i]
        if leg.how == "walk" and leg.path then
            local p, from = leg.path.pts, 1
            if i == at then
                if Guide.seg and Guide.leg == leg then
                    -- From the player to a point a little ahead on the way, not square to it: a player beside the line
                    -- is led on along it rather than sideways back onto it
                    local ax, ay, k = Guide.sx, Guide.sy, Guide.seg + 2
                    local left = AHEAD
                    while left > 0 and k <= #p - 1 do
                        local d = sqrt((p[k] - ax) ^ 2 + (p[k + 1] - ay) ^ 2)
                        if d > left then
                            ax, ay = ax + (p[k] - ax) * left / d, ay + (p[k + 1] - ay) * left / d
                            left = 0
                        else
                            ax, ay, left, k = p[k], p[k + 1], left - d, k + 2
                        end
                    end
                    fn(x, y, ax, ay, "walk", m)
                    if k <= #p - 1 then fn(ax, ay, p[k], p[k + 1], "walk", m) end
                    from = k
                end
            end
            for k = from, #p - 3, 2 do fn(p[k], p[k + 1], p[k + 2], p[k + 3], "walk", m) end
        elseif leg.to.m == m then
            fn(x, y, leg.to.x, leg.to.y, leg.how, m)
        end
        x, y, m = leg.to.x, leg.to.y, leg.to.m
    end
end
Draw.Pieces = Pieces

------------------------------------------------------------------------
-- World map
------------------------------------------------------------------------
local map
local function MapPin(i)
    local p = map.pins[i]
    if p then return p end
    p = CreateFrame("Frame", nil, map)
    p:SetSize(20, 20)
    p.back = p:CreateTexture(nil, "ARTWORK", nil, 1)
    p.back:SetTexture(core.MEDIA .. "Dot")
    p.back:SetVertexColor(0, 0, 0, 0.85)
    p.back:SetAllPoints()
    p.dot = p:CreateTexture(nil, "ARTWORK", nil, 2)
    p.dot:SetTexture(core.MEDIA .. "Dot")
    p.dot:SetPoint("TOPLEFT", 2, -2)
    p.dot:SetPoint("BOTTOMRIGHT", -2, 2)
    p.text = p:CreateFontString(nil, "OVERLAY")
    p.text:SetFont(core.Font(), 11, "OUTLINE")
    p.text:SetPoint("CENTER", 0, 0)
    -- Hover only: clicks go through to the map
    if p.SetMouseMotionEnabled and p.SetMouseClickEnabled then
        p:SetMouseMotionEnabled(true)
        p:SetMouseClickEnabled(false)
        p:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(Guide.Title(self.step), 1, 0.82, 0)
            GameTooltip:AddLine(Guide.Text(self.step), 1, 1, 1, true)
            GameTooltip:Show()
        end)
        p:SetScript("OnLeave", GameTooltip_Hide)
    end
    map.pins[i] = p
    return p
end

local function DrawMap()
    local id = WorldMapFrame:GetMapID()
    local data = id and HBD.mapData and HBD.mapData[id]
    local canvas = WorldMapFrame:GetCanvas()
    local w, h = canvas:GetWidth(), canvas:GetHeight()
    local scale = WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale() or 1
    if not scale or scale <= 0 then scale = 1 end
    map.lines.Reset()
    local used = 0
    if ns.Opt().map and Guide.on and data and data[1] and data[1] > 0 and Guide.plan then
        local mapWorld = data.instance
        Pieces(function(ax, ay, bx, by, how, m)
            if m ~= mapWorld then return end
            local u1, v1 = HBD:GetZoneCoordinatesFromWorld(ay, ax, id, true)
            local u2, v2 = HBD:GetZoneCoordinatesFromWorld(by, bx, id, true)
            if not (u1 and u2) then return end
            u1, v1, u2, v2 = ClipBox(u1, v1, u2, v2, 0, 0, 1, 1)
            if u1 then map.lines.Add(u1 * w, -v1 * h, u2 * w, -v2 * h, COLOR[how], (how == "walk" and 3.5 or 2.5) / scale, how == "walk" and 0.95 or 0.7) end
        end)
        -- Herbs and ores on the way
        local d = 0
        for _, v in ipairs(ns.Harvest.near) do
            if v.m == mapWorld then
                local u, w2 = HBD:GetZoneCoordinatesFromWorld(v.y, v.x, id, true)
                if u and u > 0 and u < 1 and w2 > 0 and w2 < 1 then
                    d = d + 1
                    local t = map.dots[d]
                    if not t then
                        t = map:CreateTexture(nil, "OVERLAY")
                        t:SetTexture(core.MEDIA .. "Dot")
                        map.dots[d] = t
                    end
                    local c = Draw.NODE[v.r.type]
                    t:SetVertexColor(c[1], c[2], c[3], 1)
                    t:SetSize(7 / scale, 7 / scale)
                    t:ClearAllPoints()
                    t:SetPoint("CENTER", map, "TOPLEFT", u * w, -w2 * h)
                    t:Show()
                end
            end
        end
        map.dotN = d
        -- The present step and the next ones, numbered
        local n = 0
        for i = Guide.plan.at, min(#Guide.plan.steps, Guide.plan.at + 5) do
            local s = Guide.plan.steps[i]
            n = n + 1
            if s.place.m == mapWorld then
                local u, v = HBD:GetZoneCoordinatesFromWorld(s.place.y, s.place.x, id, true)
                if u and u > 0 and u < 1 and v > 0 and v < 1 then
                    used = used + 1
                    local p = MapPin(used)
                    p.step = s
                    p:SetScale(1 / scale)
                    p:ClearAllPoints()
                    p:SetPoint("CENTER", map, "TOPLEFT", u * w * scale, -v * h * scale)
                    p:SetFrameLevel(map:GetFrameLevel() + 20 - n)
                    p:SetSize(n == 1 and 24 or 18, n == 1 and 24 or 18)
                    local c = Draw.KIND[s.kind]
                    p.dot:SetVertexColor(c[1] * 0.75, c[2] * 0.75, c[3] * 0.75, 1)
                    p.text:SetText(n)
                    p:Show()
                end
            end
        end
    end
    map.lines.Finish()
    for i = (map.dotN or 0) + 1, #map.dots do map.dots[i]:Hide() end
    map.dotN = 0
    for i = used + 1, #map.pins do map.pins[i]:Hide() end
end

-- The game paints the explored areas over the map in layers of its own: the route goes just above them, under the
-- icons. The layers move when something adds one, so the level is asked again each time the map opens.
local LAYERS = { "PIN_FRAME_LEVEL_MAP_HIGHLIGHT", "PIN_FRAME_LEVEL_QUEST_BLOB", "PIN_FRAME_LEVEL_FOG_OF_WAR", "PIN_FRAME_LEVEL_MAP_EXPLORATION" }
local function Level()
    local best = 2010
    local levels = WorldMapFrame.GetPinFrameLevelsManager and WorldMapFrame:GetPinFrameLevelsManager()
    if levels and levels.GetValidFrameLevel then
        for _, name in ipairs(LAYERS) do
            local ok, n = pcall(levels.GetValidFrameLevel, levels, name)
            if ok and type(n) == "number" and n >= best then best = n + 1 end
        end
    end
    return best
end

local function InitMap()
    if map or not (WorldMapFrame and WorldMapFrame.GetCanvas) then return end
    local canvas = WorldMapFrame:GetCanvas()
    map = CreateFrame("Frame", nil, canvas)
    map:SetAllPoints(canvas)
    map:SetFrameLevel(Level())
    map.pins, map.dots = {}, {}
    map.lines = Lines(map, "ARTWORK")
    map.lines.anchor = "TOPLEFT"
    local wait = 0
    map:SetScript("OnUpdate", function(_, e)
        wait = wait - e
        if wait > 0 then return end
        wait = 0.1
        DrawMap()
    end)
    map:SetScript("OnShow", function(self) wait = 0 self:SetFrameLevel(Level()) end)
end

------------------------------------------------------------------------
-- Minimap
------------------------------------------------------------------------
local mini
-- Yards from the centre to the edge, without the function of recent clients
local OUTDOOR = { [0] = 233.33, 200, 166.67, 133.33, 100, 66.67 }
local INDOOR = { [0] = 150, 120, 90, 60, 40, 25 }
local function Radius()
    if C_Minimap and C_Minimap.GetViewRadius then return C_Minimap.GetViewRadius() end
    local inside = GetCVar("minimapZoom") ~= GetCVar("minimapInsideZoom") and Minimap:GetZoom() == tonumber(GetCVar("minimapInsideZoom"))
    return (inside and INDOOR or OUTDOOR)[Minimap:GetZoom()] or 200
end

local function DrawMini()
    mini.lines.Reset()
    local shown, dots = false, 0
    if ns.Opt().minimap and Guide.on and Guide.plan and State.x and not State.inside and not Guide.flying then
        local r = Radius()
        local half = min(Minimap:GetWidth(), Minimap:GetHeight()) / 2
        local k = r and r > 0 and half / r
        local square = GetMinimapShape and GetMinimapShape() == "SQUARE"
        local turn = GetCVar("rotateMinimap") == "1" and GetPlayerFacing and GetPlayerFacing()
        if turn and core.IsSecret(turn) then turn = nil end
        local ca, sa = 1, 0
        if turn then ca, sa = cos(turn), sin(turn) end
        local px, py, here = State.x, State.y, State.pos and State.pos.m
        local edge = half - 3
        if k then
            local function To(x, y)
                -- World: x north, y west. Screen: up is north, left is west
                local sx, sy = -(y - py) * k, (x - px) * k
                if turn then sx, sy = sx * ca + sy * sa, sy * ca - sx * sa end
                return sx, sy
            end
            Pieces(function(ax, ay, bx, by, how, m)
                if m ~= here or how == "hearth" then return end
                local x1, y1 = To(ax, ay)
                local x2, y2 = To(bx, by)
                if square then x1, y1, x2, y2 = ClipBox(x1, y1, x2, y2, -edge, -edge, edge, edge)
                else x1, y1, x2, y2 = ClipCircle(x1, y1, x2, y2, edge) end
                if x1 then mini.lines.Add(x1, y1, x2, y2, COLOR[how], 2, 0.9) end
            end)
            for _, v in ipairs(ns.Harvest.near) do
                local x, y = To(v.x, v.y)
                if v.m == here and (square and max(abs(x), abs(y)) < edge or not square and x * x + y * y < edge * edge) then
                    dots = dots + 1
                    local t = mini.dots[dots]
                    if not t then
                        t = mini:CreateTexture(nil, "OVERLAY")
                        t:SetTexture(core.MEDIA .. "Dot")
                        t:SetSize(6, 6)
                        mini.dots[dots] = t
                    end
                    local c = Draw.NODE[v.r.type]
                    t:SetVertexColor(c[1], c[2], c[3], 1)
                    t:SetPoint("CENTER", mini, "CENTER", x, y)
                    t:Show()
                end
            end
            local s = Guide.Step()
            if s and s.place.m == here then
                local x, y = To(s.place.x, s.place.y)
                if square and max(abs(x), abs(y)) < edge or not square and x * x + y * y < edge * edge then
                    local c = Draw.KIND[s.kind]
                    mini.goal:SetPoint("CENTER", mini, "CENTER", x, y)
                    mini.goal:SetVertexColor(c[1], c[2], c[3], 1)
                    shown = true
                end
            end
        end
    end
    mini.goal:SetShown(shown)
    for i = dots + 1, #mini.dots do mini.dots[i]:Hide() end
    mini.lines.Finish()
end

local function InitMini()
    if mini then return end
    mini = CreateFrame("Frame", nil, Minimap)
    mini:SetAllPoints(Minimap)
    mini:SetFrameLevel(Minimap:GetFrameLevel() + 3)
    mini.lines = Lines(mini, "ARTWORK")
    mini.dots = {}
    mini.goal = mini:CreateTexture(nil, "OVERLAY")
    mini.goal:SetTexture(core.MEDIA .. "Dot")
    mini.goal:SetSize(10, 10)
    mini.goal:Hide()
    local wait = 0
    mini:SetScript("OnUpdate", function(_, e)
        wait = wait - e
        if wait > 0 then return end
        wait = 0.04
        -- The position is read here too: the way must stay under the player's arrow between two checks
        if Guide.on and not State.inside and not State.unmapped then
            local ok, x, y, _, m = pcall(UnitPosition, "player")
            if ok and type(x) == "number" and not core.IsSecret(x) and State.pos and m == State.pos.m then State.x, State.y = x, y end
        end
        DrawMini()
    end)
end

ns.On("shown", function()
    InitMini()
    InitMap()
end)
