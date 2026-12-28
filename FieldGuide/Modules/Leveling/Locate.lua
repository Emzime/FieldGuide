-- Place of the player inside a dungeon, where the game gives none.
-- The game can show its navigation marker for any flight master, and the marker's place on the screen can be read. Several flight
-- masters shown one after the other give the camera that sees them all: its place, turn and tilt. The player stands in front of it.
-- The idea of using the marker comes from OneForAll by Smoergi; the code below is FieldGuide's own.
local ns = select(2, ...).Leveling.module
local core = ns.core
local floor, max, min, sqrt, abs, cos, sin, tan, pi = math.floor, math.max, math.min, math.sqrt, math.abs, math.cos, math.sin, math.tan, math.pi
local atan2 = math.atan2

local Locate = {}
ns.Locate = Locate

local WAIT, FRAMES = 0.035, 2     -- seconds and frames before the marker has reached its new place
local FRESH, WALKING = 8, 1.6     -- seconds a reading stays good, standing and walking
local NEED = 4                    -- markers on the screen for a solution
local MISS, UNSURE = 9, 20        -- worst mean miss (screen units) and worst uncertainty (yards) accepted
local JUMP = 4                    -- a marker that moved more than this: the camera moved
local EVERY = 0.35                -- seconds between two solutions

local driver, marks, now
local on, waiting, seeds, floorZ, inside
local view = {}
local cam, sum, sights = nil, {}, {}
local still, moving, lastSolve, shown, shownAt, shownFrames = 0, false, 0, 1, 0, 0
local before, alpha
local searched = 0
local hold                        -- { x, y, z } expected place, see Misses
local pace = 0                    -- yards per second while walking
local edgeRun, foreign = 0, 0

function Locate.Available()
    return C_SuperTrack and C_SuperTrack.SetSuperTrackedMapPin and C_Navigation and C_Navigation.GetFrame and WorldFrame and true or false
end
local function Kind() return Enum and Enum.SuperTrackingMapPinType and Enum.SuperTrackingMapPinType.TaxiNode or 2 end

------------------------------------------------------------------------
-- What the player was tracking is put back at the end
------------------------------------------------------------------------
local function Remember()
    local T, b = C_SuperTrack, {}
    if T.GetSuperTrackedMapPin then b.kind, b.id = T.GetSuperTrackedMapPin() end
    if T.GetSuperTrackedQuestID then b.quest = T.GetSuperTrackedQuestID() end
    if T.IsSuperTrackingUserWaypoint then b.point = T.IsSuperTrackingUserWaypoint() end
    before = b
    if SuperTrackedFrame and SuperTrackedFrame.SetAlpha then
        alpha = alpha or SuperTrackedFrame:GetAlpha() or 1
        SuperTrackedFrame:SetAlpha(0)
    end
end
local function GiveBack()
    local T, b = C_SuperTrack, before
    if T.ClearSuperTrackedMapPin then pcall(T.ClearSuperTrackedMapPin) end
    if b then
        if b.kind and b.id then pcall(T.SetSuperTrackedMapPin, b.kind, b.id) end
        if b.quest and b.quest ~= 0 and T.SetSuperTrackedQuestID then pcall(T.SetSuperTrackedQuestID, b.quest) end
        if b.point and T.SetSuperTrackedUserWaypoint then pcall(T.SetSuperTrackedUserWaypoint, true) end
    end
    before = nil
    if alpha and SuperTrackedFrame then SuperTrackedFrame:SetAlpha(alpha) alpha = nil end
end

------------------------------------------------------------------------
-- Screen
------------------------------------------------------------------------
-- Size of the screen in the marker's units and focal length. 0.91: what the game's field of view gives, as measured by OneForAll
local function View(nav)
    local s, ws = nav:GetEffectiveScale() or 1, WorldFrame:GetEffectiveScale() or 1
    local w, h = WorldFrame:GetWidth() * ws / s, WorldFrame:GetHeight() * ws / s
    local fov = max(30, min(150, tonumber(GetCVar and GetCVar("cameraFov")) or 90))
    if view.w ~= w or view.h ~= h or view.fov ~= fov then
        view.w, view.h, view.fov = w, h, fov
        view.f = (w / 2) / (0.91 * tan(fov * pi / 360) * (w / h) / (16 / 9))
    end
    view.k = ws / s
    view.edge = (nav:GetWidth() or 16) / 2 + 2
    return view
end
-- Place of the marker from the bottom left; second value: held at the edge of the screen
local function Read()
    local N = C_Navigation
    if N.HasValidScreenPosition and not N.HasValidScreenPosition() then return nil end
    local nav = N.GetFrame()
    if not nav then return nil end
    local x, y = nav:GetCenter()
    local wx, wy = WorldFrame:GetCenter()
    if core.IsSecret(x) or core.IsSecret(wx) or type(x) ~= "number" or type(wx) ~= "number" then return nil end
    local v = View(nav)
    if v.w < 1 then return nil end
    x, y = x - wx * v.k + v.w / 2, y - wy * v.k + v.h / 2
    local e = v.edge
    return x, y, (N.WasClampedToScreen and N.WasClampedToScreen() or x < e or y < e or x > v.w - e or y > v.h - e) and true or false
end

-- Where a point shows for camera q = { x, y, z, yaw, tilt }: yaw 0 looks north and grows to the west, tilt > 0 looks down
local function Project(q, m)
    local cy, sy, cp, sp = cos(q[4]), sin(q[4]), cos(q[5]), sin(q[5])
    local dx, dy, dz = m.x - q[1], m.y - q[2], m.z - q[3]
    local ahead = dx * cy + dy * sy
    local deep = ahead * cp - dz * sp
    if deep < 1 then return nil end
    return view.w / 2 + (dx * sy - dy * cy) * view.f / deep, view.h / 2 + (ahead * sp + dz * cp) * view.f / deep
end
Locate.Project = function(v, q, m) view = v return Project(q, m) end

------------------------------------------------------------------------
-- The camera that fits the readings: damped least squares
------------------------------------------------------------------------
local function Zoom()
    local z = GetCameraZoom and GetCameraZoom()
    if core.IsSecret(z) or type(z) ~= "number" then return 8 end
    return max(0, min(50, z))
end
-- The player for a camera: the zoom ahead along its view, feet two yards lower
local function Stand(q)
    local d = Zoom()
    local c = d * cos(q[5])
    return q[1] + c * cos(q[4]), q[2] + c * sin(q[4]), q[3] - d * sin(q[5]) - 2
end

-- Misses of all readings, then how far the player's height is from the known floors (a weak pull)
local function Misses(q, seen, r)
    local n = 0
    local px, py = q[1], q[2]
    local vx, vy = pace * cos(q[4]), pace * sin(q[4])
    for _, m in ipairs(seen) do
        -- Walking: the reading was made a little further back, the player going where he looks
        q[1], q[2] = px - vx * (now - m.t), py - vy * (now - m.t)
        local x, y = Project(q, m)
        if x then r[n + 1], r[n + 2] = x - m.sx, y - m.sy else r[n + 1], r[n + 2] = 600, 600 end
        n = n + 2
    end
    q[1], q[2] = px, py
    local x, y, z = Stand(q)
    local fz = floorZ and floorZ(x, y, z)
    n = n + 1
    r[n] = fz and max(-40, min(40, z - fz)) / 4 or 0
    -- Too few markers for a full measure: the place cannot be far from the last one
    if hold then
        r[n + 1], r[n + 2], r[n + 3] = (x - hold.x) / 1.5, (y - hold.y) / 1.5, (z - hold.z) / 1.5
        n = n + 3
    end
    local s = 0
    for i = 1, n do s = s + r[i] * r[i] end
    return s, n
end

-- Solves a 5 x 5 system; with "inverse" returns the first two terms of the inverse's diagonal too
local function Linear(A, b, inverse)
    local M, w = {}, inverse and 8 or 6
    for i = 1, 5 do
        M[i] = { A[i][1], A[i][2], A[i][3], A[i][4], A[i][5], b[i], i == 1 and 1 or 0, i == 2 and 1 or 0 }
    end
    for c = 1, 5 do
        local p = c
        for i = c + 1, 5 do if abs(M[i][c]) > abs(M[p][c]) then p = i end end
        if abs(M[p][c]) < 1e-14 then return nil end
        M[c], M[p] = M[p], M[c]
        for i = 1, 5 do
            if i ~= c then
                local f = M[i][c] / M[c][c]
                if f ~= 0 then for j = c, w do M[i][j] = M[i][j] - f * M[c][j] end end
            end
        end
    end
    local d = {}
    for i = 1, 5 do d[i] = M[i][6] / M[i][i] end
    return d, inverse and M[1][7] / M[1][1], inverse and M[2][8] / M[2][2]
end

local STEP = { 0.5, 0.5, 0.5, 1e-4, 1e-4 }
-- Returns the camera, its mean miss and the uncertainty of its place in yards
local function Fit(q, seen, rounds)
    q = { q[1], q[2], q[3], q[4], q[5] }
    local r, t, J, A, g = {}, {}, {}, {}, {}
    local err, n = Misses(q, seen, r)
    local damp = 1e-3
    for _ = 1, rounds do
        for j = 1, 5 do
            local old = q[j]
            q[j] = old + STEP[j]
            Misses(q, seen, t)
            q[j] = old
            local c = J[j] or {}
            for i = 1, n do c[i] = (t[i] - r[i]) / STEP[j] end
            J[j] = c
        end
        for a = 1, 5 do
            A[a] = A[a] or {}
            for b = 1, a do
                local s = 0
                for i = 1, n do s = s + J[a][i] * J[b][i] end
                A[a][b] = s
                if b < a then A[b][a] = s end
            end
            local s = 0
            for i = 1, n do s = s + J[a][i] * r[i] end
            g[a] = s
        end
        local better
        while damp < 1e8 do
            local D = {}
            for a = 1, 5 do D[a] = { A[a][1], A[a][2], A[a][3], A[a][4], A[a][5] } D[a][a] = A[a][a] * (1 + damp) + 1e-9 end
            local d = Linear(D, g)
            if not d then return nil end
            local p = { q[1] - d[1], q[2] - d[2], q[3] - d[3], (q[4] - d[4] + pi) % (2 * pi) - pi, q[5] - d[5] }
            local e = abs(p[5]) < 1.5 and Misses(p, seen, t)
            if e and e < err then
                better = err - e
                q, err, r, t, damp = p, e, t, r, max(1e-9, damp / 5)
                break
            end
            damp = damp * 5
        end
        if not better or better < err * 1e-6 then break end
    end
    local _, ix, iy = Linear(A, g, true)
    local s2 = max(4, err / max(1, n - 5))
    return q, sqrt(err / (#seen)), ix and sqrt(max(0, ix + iy) * s2) or 999
end
Locate.Fit = Fit

-- First idea of the camera: every direction from each likely place, the best ones refined
local function Search(seen)
    local tries, t = {}, {}
    for _, s in ipairs(seeds) do
        for a = 0, 35 do
            for _, tilt in ipairs({ 0, 0.2, 0.4 }) do
                local q = { s.x, s.y, s.z + 6, a * pi / 18 - pi, tilt }
                tries[#tries + 1] = { Misses(q, seen, t), q }
            end
        end
    end
    table.sort(tries, function(a, b) return a[1] < b[1] end)
    local best, bm, bs
    for i = 1, min(3, #tries) do
        local q, miss, sigma = Fit(tries[i][2], seen, 40)
        if q and (not best or miss < bm) then best, bm, bs = q, miss, sigma end
        if best and bm < MISS then break end
    end
    return best, bm, bs
end

-- Where the views of several cameras cross: exact whatever the real distance between the camera and the player
local function Cross()
    local a, b, c, u, v, w = 0, 0, 0, 0, 0, 0
    for _, s in ipairs(sights) do
        local dx, dy = cos(s[4]), sin(s[4])
        local m, n, o, k = 1 - dx * dx, -dx * dy, 1 - dy * dy, s[6]
        a, b, c = a + k * m, b + k * n, c + k * o
        u, v, w = u + k * (m * s[1] + n * s[2]), v + k * (n * s[1] + o * s[2]), w + k
    end
    local det = a * c - b * b
    if w == 0 or det < 0.04 * (a + c) ^ 2 then return nil end      -- all from nearly the same side
    local x, y = (c * u - b * v) / det, (a * v - b * u) / det
    for _, s in ipairs(sights) do if (x - s[1]) * cos(s[4]) + (y - s[2]) * sin(s[4]) < -3 then return nil end end
    return x, y
end

local function Solve()
    local seen, since = {}, max(still, now - (moving and WALKING or FRESH))
    for _, m in ipairs(marks) do if m.t and m.t >= since and not m.edge then seen[#seen + 1] = m end end
    Locate.seen = #seen
    hold = nil
    if cam and Locate.at and now - (Locate.free or 0) < 2.5 and #seen < NEED then
        local x, y, z = Locate.Here()
        hold = { x = x, y = y, z = z }
    end
    if #seen < (hold and 2 or NEED) then return end
    pace = 0
    if moving then
        local s = GetUnitSpeed and GetUnitSpeed("player")
        pace = type(s) == "number" and not core.IsSecret(s) and s or 7
    end
    local q, miss, sigma
    if cam then q, miss, sigma = Fit(cam, seen, moving and 12 or 25) end
    if not q or miss > MISS then
        -- Turned a lot since: every direction again, not too often while walking
        if moving and now - searched < 1 then return end
        searched = now
        q, miss, sigma = Search(seen)
    end
    Locate.miss, Locate.sigma = miss, sigma
    if not q or miss > (moving and MISS * 1.4 or MISS) or sigma > UNSURE then return end
    local x, y, z = Stand(q)
    -- A place outside the dungeon, or a leap that few markers support, is a false solution
    if inside and not inside(x, y) then return end
    if Locate.free and #seen < 12 then
        local reach = 25 + 9 * (now - Locate.free)
        if (x - Locate.x) ^ 2 + (y - Locate.y) ^ 2 > reach * reach then return end
    end
    cam = q
    if moving then
        wipe(sum)
        wipe(sights)
    else
        local k = 1 / max(0.5, sigma) ^ 2
        sum.k, sum.x, sum.y, sum.z = (sum.k or 0) + k, (sum.x or 0) + x * k, (sum.y or 0) + y * k, (sum.z or 0) + z * k
        x, y, z = sum.x / sum.k, sum.y / sum.k, sum.z / sum.k
        if #sights >= 30 then table.remove(sights, 1) end
        sights[#sights + 1] = { q[1], q[2], q[3], q[4], q[5], k }
        local cx, cy = Cross()
        if cx then x, y = cx, cy end
    end
    Locate.x, Locate.y, Locate.z, Locate.yaw, Locate.at, Locate.pace = x, y, z, q[4], now, pace
    if not hold then Locate.free = now end
    seeds = { { x = x, y = y, z = z } }
end

------------------------------------------------------------------------
-- One flight master after the other
------------------------------------------------------------------------
local turn = 0
local function Pick()
    turn = turn + 1
    local seen = 0
    for _, m in ipairs(marks) do if m.t and not m.edge and m.t >= still then seen = seen + 1 end end
    -- Mostly the ones on the screen; now and then, or while too few are known, the one not looked at for the longest time
    local all = seen < NEED + 2 or turn % 4 == 0
    local best, bt
    for i, m in ipairs(marks) do
        if i ~= shown and (all or m.t and not m.edge) then
            local t = m.t or -1
            if not bt or t < bt then best, bt = i, t end
        end
    end
    return best or shown % #marks + 1
end
local function Show(i)
    shown, shownAt, shownFrames = i, now, 0
    pcall(C_SuperTrack.SetSuperTrackedMapPin, Kind(), marks[i].id)
end

local function Restart()
    still = now
    wipe(sum)
    wipe(sights)
end

local function Step()
    if not on then return end
    now = GetTime()
    if UnitAffectingCombat("player") then
        if not waiting then waiting = true GiveBack() end
        return
    end
    if waiting then
        waiting = nil
        Remember()
        Restart()
        Show(shown)
        return
    end
    if IsMouselooking and IsMouselooking() then Restart() end
    shownFrames = shownFrames + 1
    if now - shownAt < WAIT or shownFrames < FRAMES then return end
    local m = marks[shown]
    -- Somebody else chooses the marker too (another addon, the player): step aside
    if C_SuperTrack.GetSuperTrackedMapPin then
        local _, id = C_SuperTrack.GetSuperTrackedMapPin()
        if id ~= m.id then foreign = foreign + 1 else foreign = max(0, foreign - 0.2) end
        if foreign > 8 then
            before = nil
            Locate.Stop()
            Locate.busy = true
            return
        end
    end
    local x, y, edge = Read()
    if x then
        edgeRun = edge and edgeRun + 1 or 0
        if not moving and m.t and m.t >= still and not m.edge and not edge and (abs(m.sx - x) > JUMP or abs(m.sy - y) > JUMP) then Restart() end
        m.sx, m.sy, m.edge, m.t = x, y, edge, now
    else
        m.t, m.edge = now, true
    end
    if now - lastSolve > EVERY then
        lastSolve = now
        Solve()
    end
    Show(Pick())
end

-- Every marker sits at the edge: the camera looks down too much
function Locate.Steep() return on and not waiting and edgeRun > #marks * 0.8 and (not Locate.at or GetTime() - Locate.at > 5) end
function Locate.Running() return on end
-- The place now: the last one measured, carried on in the direction of the view while walking
function Locate.Here()
    local t = moving and Locate.pace and min(1.5, GetTime() - Locate.at) or 0
    local d = (Locate.pace or 0) * t
    return Locate.x + d * cos(Locate.yaw), Locate.y + d * sin(Locate.yaw), Locate.z
end

-- places: { x, y, z } where the player may be at first; z(x, y, z): height of the known floor there;
-- known(x, y): is there any known ground near this place
function Locate.Start(places, z, known)
    if on or not Locate.Available() or #places == 0 then return false end
    -- Two flight masters in each direction, the nearest ones: they tell the place best
    local bins, c = {}, places[1]
    for id, a in pairs(ns.ANCHORS) do
        local d, b = sqrt((a[1] - c.x) ^ 2 + (a[2] - c.y) ^ 2), floor(atan2(a[2] - c.y, a[1] - c.x) / (pi / 18))
        if d > 60 then
            bins[b] = bins[b] or {}
            table.insert(bins[b], { id = id, x = a[1], y = a[2], z = a[3], d = d })
        end
    end
    marks = {}
    for _, l in pairs(bins) do
        table.sort(l, function(a, b) return a.d < b.d end)
        for i = 1, min(3, #l) do marks[#marks + 1] = l[i] end
    end
    table.sort(marks, function(a, b) return a.id < b.id end)
    if #marks < NEED then return false end
    seeds, floorZ, inside, cam = places, z, known, nil
    Locate.x, Locate.at, Locate.free, Locate.busy = nil, nil, nil, nil
    edgeRun, foreign, lastSolve, waiting = 0, 0, 0, nil
    now = GetTime()
    Restart()
    Remember()
    if not driver then
        driver = CreateFrame("Frame")
        driver:RegisterEvent("PLAYER_STARTED_MOVING")
        driver:RegisterEvent("PLAYER_STOPPED_MOVING")
        driver:SetScript("OnEvent", function(_, e)
            moving = e == "PLAYER_STARTED_MOVING"
            now = GetTime()
            if on then Restart() end
        end)
        driver:SetScript("OnUpdate", function()
            local ok, err = pcall(Step)
            if not ok then
                Locate.Stop()
                geterrorhandler()(err)
            end
        end)
    end
    driver:Show()
    on = true
    Show(1)
    return true
end
function Locate.Stop()
    if not on then return end
    on = false
    driver:Hide()
    if not waiting then GiveBack() end
    waiting = nil
end
