-- A flight master close by, or in the zone the character has just come to, that it does not know yet comes before anything
-- else.
-- Known points: the flight maps opened at flight masters (State.char.taxi).
local core = select(2, ...)
local ns = core.Leveling.module
local State = ns.State
local Secret = core.IsSecret

local Flights = {}
ns.Flights = Flights

local NEAR = 400        -- yards: close enough to go there first
local ZONE = 2500       -- yards: in the same zone, the zone's flight master is the first thing to see
local GONE = 700        -- yards: the player went on without it

local steps = {}        -- taxi node -> its step, always the same table
local current

-- true: known, false: to be learned. Only a flight map opened at a flight master tells for sure which points the
-- character knows (State.LearnTaxi): the world map's list of flight masters can show points never visited as known
local function Known(id)
    return State.char.taxi[id] and true or false
end

local function Yards(t) return math.sqrt((t[2] - State.x) ^ 2 + (t[3] - State.y) ^ 2) end

-- Step to the flight master to be learned now, or nil
function Flights.Step()
    local c = State.char
    if not State.pos or not State.x then return nil end
    local best, bestD
    local here = ns.Draw.ZoneOf(State.pos.m, State.x, State.y)
    for id, t in pairs(ns.TAXI) do
        if t[1] == State.pos.m and (t[4] == 3 or t[4] == State.side) and (not t[6] or t[6] == State.classFile)
            and not c.taxi[id] and not (c.noTaxi and c.noTaxi[id]) then
            local d = Yards(t)
            local reach = id == current and GONE or NEAR
            -- Not in the starting zones: there is nowhere to fly to yet
            if State.level >= 10 and d > reach and d <= ZONE and here and ns.Draw.ZoneOf(t[1], t[2], t[3]) == here then reach = ZONE end
            if d <= reach and (not bestD or d < bestD or id == current) then
                if not Known(id) then best, bestD = id, id == current and 0 or d end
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
    if not State.pos or State.pos.m ~= s.place.m then return State.pos ~= nil end
    -- Left behind: far away, and out of its zone
    local t = ns.TAXI[s.taxi]
    return Yards(t) > GONE and ns.Draw.ZoneOf(State.pos.m, State.x, State.y) ~= ns.Draw.ZoneOf(t[1], t[2], t[3])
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
