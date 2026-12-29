-- Hubs, walking distances, flights and boats: how long it takes to go from one place to another
local ns = select(2, ...).Leveling.module
local floor, sqrt, abs, huge = math.floor, math.sqrt, math.abs, math.huge
local byte = string.byte

local World = {}
ns.World = World

World.RUN = 7          -- yards per second on foot
World.FLY = 32         -- yards per second on a flight path
World.FLY_EXTRA = 14   -- seconds to talk to the flight master, take off and land

ns.HUBS_KNOWN = {}
for map in pairs(ns.HUBS) do ns.HUBS_KNOWN[map] = true end

local hubs, walks = {}, {}      -- [map] = { x = {}, y = {}, n }, [map] = half matrix
local grid = {}                 -- [map] = { [cell] = { hub, ... } }

local function LoadMap(map)
    local h = hubs[map]
    if h ~= nil then return h or nil end
    local text = ns.HUBS[map]
    if not text then hubs[map] = false return nil end
    h = { x = {}, y = {}, n = 0 }
    grid[map] = {}
    for x, y in text:gmatch("(-?%d+),(-?%d+)") do
        local n = h.n + 1
        h.n, h.x[n], h.y[n] = n, tonumber(x), tonumber(y)
        local k = floor(h.x[n] / 400) * 1000 + floor(h.y[n] / 400)
        grid[map][k] = grid[map][k] or {}
        table.insert(grid[map][k], n)
    end
    hubs[map] = h
    walks[map] = ns.Unpack(ns.WALKS[map]) or false
    ns.HUBS[map], ns.WALKS[map] = nil, nil
    return h
end

-- Zone map a place belongs to, by its hub
local zones = {}
function World.Zone(p)
    if not (p and p.h) then return nil end
    local z = zones[p.m]
    if not z then
        z = {}
        for id in (ns.HUBZONES[p.m] or ""):gmatch("%d+") do z[#z + 1] = tonumber(id) end
        zones[p.m] = z
    end
    return z[p.h]
end

-- Nearest hub of a world position
function World.Hub(map, x, y)
    local h = LoadMap(map)
    if not h then return nil end
    local a, b, best, bestD = floor(x / 400), floor(y / 400), nil, huge
    for r = 0, 6 do
        for u = -r, r do
            for v = -r, r do
                if abs(u) == r or abs(v) == r then
                    for _, i in ipairs(grid[map][(a + u) * 1000 + b + v] or {}) do
                        local dx, dy = h.x[i] - x, h.y[i] - y
                        local d = dx * dx + dy * dy
                        if d < bestD then best, bestD = i, d end
                    end
                end
            end
        end
        if best and bestD < (r * 400) ^ 2 then break end
    end
    return best
end

function World.HubPos(map, i)
    local h = LoadMap(map)
    return h.x[i], h.y[i]
end

-- Yards on foot between two hubs of a map (nil: no way on foot)
local function Walk(map, i, j)
    if i == j then return 0 end
    if not LoadMap(map) then return nil end
    local w = walks[map]
    if not w then
        local h = hubs[map]
        return sqrt((h.x[i] - h.x[j]) ^ 2 + (h.y[i] - h.y[j]) ^ 2) * 1.35
    end
    if i < j then i, j = j, i end
    local v = byte(w, (i - 1) * (i - 2) / 2 + j)
    if not v or v == 255 then return nil end
    v = v / 1.27
    return v * v
end
World.Walk = Walk

-- A place is { m = map, x, y, h = hub }
function World.Place(m, x, y, h)
    return { m = m, x = x, y = y, h = h or World.Hub(m, x, y) }
end

-- Yards on foot between two places
local function Yards(a, b)
    if a.m ~= b.m or not (a.h and b.h) then return nil end
    local s = sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2)
    if a.h == b.h then return s * 1.2 end
    local w = Walk(a.m, a.h, b.h)
    if not w then return nil end
    if s < 260 then return math.max(s * 1.2, math.min(w, s * 2.5)) end
    return math.max(s, w)
end
World.Yards = Yards

------------------------------------------------------------------------
-- Travel network: flight points the player knows, boats, zeppelins, portals
------------------------------------------------------------------------
local net = { ports = {}, F = {}, N = {}, how = {}, nearCache = {} }
World.net = net

-- side: 1 Alliance, 2 Horde; known: [taxi node id] = true
function World.Build(side, known, class, skyborne)
    local ports = {}
    local taxi = {}
    for id, t in pairs(ns.TAXI) do
        if known[id] and (t[4] == 3 or t[4] == side) and (not t[6] or t[6] == class) then
            ports[#ports + 1] = { m = t[1], x = t[2], y = t[3], h = t[5], taxi = id }
            taxi[id] = #ports
        end
    end
    local rides = {}
    for i, t in ipairs(ns.TRANSPORTS) do
        if (t[2] == 3 or t[2] == side) and (not t[8] or skyborne) then
            local a, b = t[3], t[4]
            local p = { m = a[1], x = a[2], y = a[3], h = a[4], ride = i, name = a[6], area = a[5] }
            local q = { m = b[1], x = b[2], y = b[3], h = b[4], ride = i, name = b[6], area = b[5] }
            ports[#ports + 1] = p
            ports[#ports + 1] = q
            rides[#rides + 1] = { #ports - 1, #ports, t[5], t[7] and huge or t[6], i }
        end
    end
    local n = #ports
    local F, N, how = {}, {}, {}
    for i = 1, n do
        F[i], N[i], how[i] = {}, {}, {}
        for j = 1, n do
            local y = i ~= j and Yards(ports[i], ports[j])
            F[i][j] = i == j and 0 or (y and y / World.RUN) or huge
            N[i][j] = j
            how[i][j] = "walk"
        end
    end
    for i = 1, #ns.FLIGHTS, 3 do
        local a, b = taxi[ns.FLIGHTS[i]], taxi[ns.FLIGHTS[i + 1]]
        if a and b then
            local s = ns.FLIGHTS[i + 2] / World.FLY + World.FLY_EXTRA
            if s < F[a][b] then F[a][b], how[a][b] = s, "fly" end
        end
    end
    for _, r in ipairs(rides) do
        if r[3] < F[r[1]][r[2]] then F[r[1]][r[2]], how[r[1]][r[2]] = r[3], "ride" end
        if r[4] < F[r[2]][r[1]] then F[r[2]][r[1]], how[r[2]][r[1]] = r[4], "ride" end
    end
    for k = 1, n do
        local Fk = F[k]
        for i = 1, n do
            local a = F[i][k]
            if a < huge then
                local Fi, Ni = F[i], N[i]
                local via = Ni[k]
                for j = 1, n do
                    local d = a + Fk[j]
                    if d < Fi[j] then Fi[j], Ni[j] = d, via end
                end
            end
        end
    end
    net.ports, net.F, net.N, net.how, net.nearCache = ports, F, N, how, {}
    World.speed = World.speed or World.RUN
end

-- Ports close to a hub on foot: { port, seconds, port, seconds... } (5 at most)
local function Near(place)
    local key = place.m * 10000 + place.h
    local c = net.nearCache[key]
    if c then return c end
    local all = {}
    for i, p in ipairs(net.ports) do
        if p.m == place.m then
            local y = p.h == place.h and 0 or Walk(p.m, p.h, place.h)
            if y then all[#all + 1] = { i, y } end
        end
    end
    table.sort(all, function(a, b) return a[2] < b[2] end)
    c = {}
    for i = 1, math.min(5, #all) do c[#c + 1], c[#c + 2] = all[i][1], all[i][2] end
    net.nearCache[key] = c
    return c
end

-- From one place to every port: a row reused for many destinations
function World.From(place, speed)
    speed = speed or World.speed or World.RUN
    local row, first = {}, {}
    local near = Near(place)
    for j = 1, #net.ports do
        local best, by = huge, nil
        for k = 1, #near, 2 do
            local t = near[k + 1] / speed + net.F[near[k]][j]
            if t < best then best, by = t, near[k] end
        end
        row[j], first[j] = best, by
    end
    return { place = place, row = row, first = first, speed = speed }
end

-- Seconds from a row (World.From) to a place; second value: the port to leave from, third: the port to land at
function World.Time(from, to)
    if not to.h then return huge end
    local y = Yards(from.place, to)
    local best, a, b = y and y / from.speed or huge, nil, nil
    if best < 45 then return best end
    local near = Near(to)
    for k = 1, #near, 2 do
        local t = from.row[near[k]] + near[k + 1] / from.speed
        if t < best - 20 then best, a, b = t, from.first[near[k]], near[k] end
    end
    return best, a, b
end

-- Cached time between two places (used for the inside of a quest)
local pair, pairN = {}, 0
function World.Pair(a, b, speed)
    if a.m == b.m and a.h == b.h then return sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) * 1.2 / speed end
    if a.m == b.m then
        local y = Yards(a, b)
        if y and y < 1500 then return y / speed end
    end
    local key = (a.m * 10000 + a.h) * 1e8 + b.m * 10000 + b.h
    local v = pair[key]
    if not v then
        v = World.Time(World.From(a, speed), b)
        if pairN > 6000 then pair, pairN = {}, 0 end
        pair[key], pairN = v, pairN + 1
    end
    return v
end
function World.ClearPairs() pair, pairN = {}, 0 end

-- Legs of a trip: { { how = "walk" | "fly" | "ride", to = place, port = port }, ... }
-- from: a row made by World.From
function World.Legs(from, to)
    local t, a, b = World.Time(from, to)
    local legs = {}
    if t == huge then return legs, t end
    if not a then
        legs[1] = { how = "walk", to = to }
        return legs, t
    end
    legs[1] = { how = "walk", to = net.ports[a], port = net.ports[a] }
    local i, guard = a, 0
    while i ~= b and guard < 30 do
        local j = net.N[i][b]
        local how, last = net.how[i][j], legs[#legs]
        -- Flights in a row are one flight for the player; walking from port to port is one walk, straight to the last one
        -- (the path finds its own way: no need to pass by a flight master or a portal on foot)
        if (how == "fly" or how == "walk") and last.how == how then
            last.to, last.port = net.ports[j], net.ports[j]
        else
            legs[#legs + 1] = { how = how, to = net.ports[j], port = net.ports[j], from = net.ports[i] }
        end
        i, guard = j, guard + 1
    end
    if legs[#legs].how == "walk" then legs[#legs].to, legs[#legs].port = to, nil
    else legs[#legs + 1] = { how = "walk", to = to } end
    return legs, t
end
