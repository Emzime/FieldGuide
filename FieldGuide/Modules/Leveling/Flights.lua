-- A flight master close by that the character does not know yet comes before anything else.
-- Known points: what the game says about the zone, and the flight maps opened so far (State.char.taxi).
local core = select(2, ...)
local ns = core.Leveling.module
local State = ns.State
local Secret = core.IsSecret

local Flights = {}
ns.Flights = Flights

local NEAR = 400        -- yards: close enough to go there first
local GONE = 700        -- yards: the player went on without it

local steps = {}        -- taxi node -> its step, always the same table
local current

-- true: known, false: to be learned, nil: the game does not say, and no flight map has been opened yet
local function Known(id, t)
    local c = State.char
    if c.taxi[id] then return true end
    local map = ns.Draw.MapOf(t[1], t[2], t[3])
    if map and C_TaxiMap and C_TaxiMap.GetTaxiNodesForMap then
        local ok, nodes = pcall(C_TaxiMap.GetTaxiNodesForMap, map)
        for _, n in ipairs(ok and type(nodes) == "table" and nodes or {}) do
            if not Secret(n.nodeID) and n.nodeID == id and not Secret(n.isUndiscovered) then
                c.taxiNames = c.taxiNames or {}
                if type(n.name) == "string" and not Secret(n.name) then c.taxiNames[id] = n.name end
                return not n.isUndiscovered
            end
        end
    end
    if c.taxiNames and next(c.taxiNames) then return false end
end

local function Yards(t) return math.sqrt((t[2] - State.x) ^ 2 + (t[3] - State.y) ^ 2) end

-- Step to the flight master to be learned now, or nil
function Flights.Step()
    local c = State.char
    if not State.pos or not State.x then return nil end
    local best, bestD
    for id, t in pairs(ns.TAXI) do
        if t[1] == State.pos.m and (t[4] == 3 or t[4] == State.side) and (not t[6] or t[6] == State.classFile)
            and not c.taxi[id] and not (c.noTaxi and c.noTaxi[id]) then
            local d = Yards(t)
            if d <= (id == current and GONE or NEAR) and (not bestD or d < bestD or id == current) then
                local k = Known(id, t)
                if k then
                    c.taxi[id] = true
                    State.Travel()
                    ns.Fire("replan", "taxi")
                elseif k == false then
                    best, bestD = id, id == current and 0 or d
                end
            end
        end
    end
    current = best
    if not best then return nil end
    local s = steps[best]
    if not s then
        local t = ns.TAXI[best]
        s = { kind = "flight", taxi = best, place = { m = t[1], x = t[2], y = t[3], h = t[5] }, work = 6 }
        steps[best] = s
    end
    s.travel = bestD == 0 and Yards(ns.TAXI[best]) / (State.speed or 7) or bestD / (State.speed or 7)
    return s
end

-- Finished with it: learned, left out, or left behind
function Flights.Done(s)
    local c = State.char
    if c.taxi[s.taxi] or c.noTaxi and c.noTaxi[s.taxi] then return true end
    return State.pos ~= nil and (State.pos.m ~= s.place.m or Yards(ns.TAXI[s.taxi]) > GONE)
end

function Flights.Name(s)
    local n = State.char.taxiNames and State.char.taxiNames[s.taxi]
    return n or ns.Draw.ZoneOf(s.place.m, s.place.x, s.place.y) or "?"
end

function Flights.Skip(s)
    State.char.noTaxi = State.char.noTaxi or {}
    State.char.noTaxi[s.taxi] = true
end
function Flights.Restore() State.char.noTaxi = nil end
