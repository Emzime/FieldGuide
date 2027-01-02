-- The planner: picks what to do next, from what it pays (XP) and what it takes (seconds), then looks a few steps ahead.
-- It works on a snapshot of the player (Modules/State.lua) and changes nothing itself, so it can also run outside the game.
local ns = select(2, ...).Leveling.module
local World, Quests = ns.World, ns.Quests
local floor, max, min, huge, sqrt = math.floor, math.max, math.min, math.huge, math.sqrt

local Planner = {}
ns.Planner = Planner

local TALK, USE = 6, 9         -- seconds to talk to someone, to use an object
local REGION = 350             -- things this close share the trip
-- Weights, tuned on simulated journeys from 1 to 60 of every race
local BASE = {
    ahead = 0.35,              -- part of a quest's worth counted when it is taken (the rest comes with its work)
    opens = 0.3,               -- worth of the quests it opens, when taken
    opensIn = 0.3,             -- the same when handed in
    far = 0.7,                 -- share kept at each further quest of a chain
    started = 1.0,             -- worth of what is already under way (more than 1 to finish it first)
    price = 0.75,              -- a quest must beat this share of what killing creatures would give in the same time
    grind = 0.6,               -- kill creatures only when the best trip pays less than this share of it
    travel = 1,                -- weight of the trips in the choice (their real time is not changed)
    settle = 300,              -- "zone": seconds counted for a change of zone, the more the longer the stays
    stay = 0,                  -- "zone": rather kill creatures here than leave for less than this share of their pay
}
-- Styles chosen by the player: what differs from the weights above
Planner.MODES = {
    fast = {},                                         -- the best XP per second, trips included
    zone = { price = 0.6, grind = 0, settle = 1800, stay = 0.5 },             -- everything the zone offers before going to the next one
    quests = { price = 0.6, travel = 1.5, grind = 0 },               -- creatures alone only when no quest is left
    near = { travel = 2.6, price = 0.5, grind = 0.45 },-- few and short trips
}
Planner.ORDER = { "fast", "zone", "quests", "near" }
Planner.BASE = BASE
local T, mode = {}, nil
Planner.T = T
for k, v in pairs(BASE) do T[k] = v end

------------------------------------------------------------------------
-- Costs
------------------------------------------------------------------------
-- Seconds to kill a creature of the player's level, search and walk to the next one included
-- times the player's own factor: measured in game, or that of the class until then
local kill = 1
local function KillSec(level, mob)
    local s = 11 + (level - 1) * 19 / 59
    local d = max(-10, mob - level)
    return (s * (1 + (d > 0 and 0.1 * d or 0.05 * d)) + 6) * kill
end
-- Starting factors, before the player's own fights are known: warrior, paladin, hunter, rogue, priest, (none), shaman, mage,
-- warlock, (none), druid. A healer or a tank kills more slowly.
local CLASS = { 1.15, 1.10, 0.80, 1.00, 1.05, 1, 1.00, 0.90, 0.85, 1, 1.00 }
local ROLE = { HEALER = 1.35, TANK = 1.20 }
function Planner.KillPrior(class, role) return (CLASS[class or 0] or 1) * (ROLE[role or ""] or 1) end
Planner.KillSec = KillSec

-- XP per second when simply killing creatures around the player's level. Creatures come back slowly, other players want them
-- too and bags fill up: a part of the time is lost, which a quest that sends elsewhere does not have
local GRIND = 0.7
function Planner.GrindRate(level, pace)
    return GRIND * Quests.MobXP(level, max(1, level - 1)) / (KillSec(level, level - 1) * (pace or 1))
end
-- The same with another factor on the time of a kill (under world buffs)
function Planner.GrindRateWith(level, pace, k)
    return Planner.GrindRate(level, pace) * kill / k
end

-- Seconds of work of an objective and the XP of the creatures killed for it
-- Drop chances of the data (Classic's) are higher than what players see on the quest in Forever: used at 80 %, unless
-- the player's own loot has measured it (State.DropChance)
local DROP, RUN_YD = 0.8, 7

-- Seconds of walking from one creature to the next, from how thinly they are spread where there are most
local function Spacing(o)
    local best
    for _, p in ipairs(o.places or {}) do
        if (p.r or 0) > 0 and (p.count or 0) > 0 and (not best or p.count > best.count) then best = p end
    end
    if not best then return 0 end
    return min(150, max(8, best.r * sqrt(math.pi / best.count))) / RUN_YD
end
Planner.Spacing = Spacing

local function Work(o, level, left)
    left = left or 1
    local k = o.kind
    if k == "have" then return 0, 0 end
    local n = max(1, o.n * left)
    if k == "kill" or k == "loot" then
        local chance = k == "loot" and (ns.State.DropChance and ns.State.DropChance(o.target) or o.chance * DROP)
        local kills = k == "loot" and min(n * 100 / max(8, chance), n + 60) or n
        local lvl = o.level > 0 and o.level or level
        return kills * (KillSec(level, lvl) * (o.elite and 3 or 1) + Spacing(o)), kills * Quests.MobXP(level, lvl, o.elite)
    elseif k == "gather" or k == "object" then
        return n * (USE + 7), 0
    elseif k == "talk" then
        return TALK * n, 0
    end
    return 20, 0
end
Planner.Work = Work

------------------------------------------------------------------------
-- Conditions
------------------------------------------------------------------------
local function HasBit(mask, bit) return floor(mask / 2 ^ bit) % 2 == 1 end

-- Things that never change for a character: faction, race, class
function Planner.ForMe(q, S)
    if q.side ~= 0 and q.side ~= S.side then return false end
    if (q.races > 0 or q.races2 > 0) and S.race then
        local bit = S.race - 1
        if bit < 32 then if not HasBit(q.races, bit) then return false end
        elseif not HasBit(q.races2, bit - 32) then return false end
    end
    if q.classes > 0 and S.class and not HasBit(q.classes, S.class - 1) then return false end
    -- A library book: only with the book in the bags, or the quest already taken
    if q.need and not (S.log and S.log[q.id]) and not (S.books and S.books[q.need]) then return false end
    return true
end

-- Can one player take the quest now
local function OpenFor(q, V, who)
    local function done(p) return V.doneV[p] or who.done(p) end
    local function has(p) return V.log[p] or who.log[p] end
    if V.level < q.min then return false end
    if q.maxLevel and V.level > q.maxLevel then return false end
    if #q.any > 0 then
        local ok
        for _, p in ipairs(q.any) do if done(p) then ok = true break end end
        if not ok then return false end
    end
    for _, p in ipairs(q.all) do if not done(p) then return false end end
    for _, p in ipairs(q.excl) do if done(p) or has(p) then return false end end
    if q.nxt and (done(q.nxt) or has(q.nxt)) then return false end
    if q.crumb and (done(q.crumb) or has(q.crumb)) then return false end
    return true
end

-- The same for a member of the party outside a computation
local NOBODY = {}
function Planner.CanTake(q, who, level)
    return Planner.ForMe(q, who) and OpenFor(q, { level = level or who.level, doneV = NOBODY, log = NOBODY }, who)
end

-- Share of the players who can take it now; nil as soon as one of them needs it but cannot take it yet:
-- in a group the quests are taken together
function Planner.Open(q, V)
    local id = q.id
    if V.doneV[id] or V.log[id] or V.skipped[id] then return nil end
    local need = 0
    for _, who in ipairs(V.who) do
        if not who.done(id) and not who.log[id] then
            if not OpenFor(q, V, who) then return nil end
            need = need + 1
        end
    end
    if need == 0 then return nil end
    return need / #V.who
end

-- Quests that start something for the whole group when one player takes them: escorts, timed quests
function Planner.Together(q) return q.escort or q.timed end

-- Too hard for now: creatures over the player, or a group quest without a group
local function TooHard(q, V)
    -- Dungeon quests: only on the "Quests + dungeons" route, which takes them for its runs
    if q.dungeon then return not V.dungeon end
    if q.level > V.level + 3 then return true end
    if q.group and not V.group and V.level < q.level + 6 then return true end
    for _, o in ipairs(q.objs) do
        if o.level > V.level + 2 then return true end
        if o.elite and not V.group and V.level < o.level + 6 then return true end
    end
    return false
end
Planner.TooHard = TooHard

------------------------------------------------------------------------
-- Pool: quests of the character that are not done yet
------------------------------------------------------------------------
local pool, poolKey, poolN
function Planner.Pool(S, tick)
    local who = S.who or { S }
    local key, count = tostring(S.side), 0
    for _, p in ipairs(who) do key, count = key .. ":" .. tostring(p.race) .. ":" .. tostring(p.class) .. ":" .. tostring(p.bookKey), count + (p.doneCount or 0) end
    if pool and poolKey == key and count == poolN then return pool end
    local list, i = {}, 0
    for id in pairs(Quests.All()) do
        i = i + 1
        if i % 40 == 0 and tick then tick() end
        local q, all, ok = Quests.Get(id), true, true
        for _, p in ipairs(who) do
            all = all and p.done(id)
            ok = ok and Planner.ForMe(q, p)
        end
        if ok and not all then list[#list + 1] = q end
    end
    table.sort(list, function(a, b) return a.id < b.id end)
    -- What each quest leads to: extra worth for the quests that open others, the further the less
    local after, opens, busy = {}, {}, {}
    for _, q in ipairs(list) do
        for _, p in ipairs(q.any) do after[p] = after[p] or {} table.insert(after[p], { q, #q.any }) end
        for _, p in ipairs(q.all) do after[p] = after[p] or {} table.insert(after[p], { q, #q.all }) end
    end
    local function Worth(id)
        if opens[id] then return opens[id] end
        if busy[id] then return 0 end
        busy[id] = true
        local v = 0
        for _, a in ipairs(after[id] or {}) do
            if not a[1].group and not a[1].unknown then v = v + (a[1].xp + T.far * Worth(a[1].id)) / a[2] end
        end
        busy[id], opens[id] = nil, v
        return v
    end
    for id in pairs(after) do Worth(id) end
    list.opens = opens
    pool, poolKey, poolN = list, key, count
    return list
end
function Planner.Forget() pool = nil end

-- Nearest place of a list to a reference place
local function Nearest(list, ref)
    local best, bestD = nil, huge
    for _, p in ipairs(list) do
        if p.h then
            local d = ref and (p.m == ref.m and sqrt((p.x - ref.x) ^ 2 + (p.y - ref.y) ^ 2) or 1e5) or 0
            if d < bestD then best, bestD = p, d end
        end
    end
    return best
end
Planner.Nearest = Nearest

-- Place where to work on an objective. A small corner on the edge of the area is often the nearest one, but it does not
-- hold enough for the whole quest: the less a place holds next to the best one, the further away it counts.
local CORNER, CORNER_EACH = 400, 50     -- yards, at most and for each thing still to get
local function Spot(o, ref, left)
    local best, bestD, most = nil, huge, 1
    for _, p in ipairs(o.places) do if p.h and (p.count or 1) > most then most = p.count end end
    local far = min(CORNER, CORNER_EACH * max(1, o.n * (left or 1)))
    for _, p in ipairs(o.places) do
        if p.h then
            local d = ref and (p.m == ref.m and sqrt((p.x - ref.x) ^ 2 + (p.y - ref.y) ^ 2) or 1e5) or 0
            -- Already inside a place: no reason to leave it
            if d > max(40, p.r or 0) then d = d + far * (1 - min(1, (p.count or 1) / most)) end
            if d < bestD then best, bestD = p, d end
        end
    end
    return best
end
Planner.Spot = Spot

local worth, worthLevel = {}, nil
-- "started" belongs to the engine and stays as it is
function Planner.SetMode(m)
    m = Planner.MODES[m] and m or "fast"
    if m == mode then return end
    mode = m
    for k, v in pairs(BASE) do if k ~= "started" then T[k] = v end end
    for k, v in pairs(Planner.MODES[m]) do T[k] = v end
    worthLevel = nil
end

function Planner.Reset() mode = nil end

-- Worth of taking a quest: { xp = all of it, cost = seconds of its own work and trips }, kept per level
local function Worth(q, V)
    if worthLevel ~= V.level then worth, worthLevel = {}, V.level end
    local w = worth[q.id]
    if w then return w end
    local xp, cost = Quests.XP(q, V.level), 2 * TALK
    local at = q.starts[1]
    for _, o in ipairs(q.objs) do
        local s, x = Work(o, V.level)
        cost, xp = cost + s * V.pace, xp + x
        local p = Spot(o, at)
        if p and at then
            cost = cost + World.Pair(at, p, V.speed) * 0.6
            at = p
        end
    end
    local e = Nearest(q.ends, at)
    if e and at then cost = cost + World.Pair(at, e, V.speed) * 0.6 end
    if q.escort then cost = cost + 240 end
    w = { xp = xp, cost = cost }
    worth[q.id] = w
    return w
end

------------------------------------------------------------------------
-- Candidates
------------------------------------------------------------------------
local function Region(p) return p.m * 1e8 + floor(p.x / REGION) * 10000 + floor(p.y / REGION) end

-- Everything worth doing from the current state
local function Candidates(V, list, tick)
    local out, n = {}, 0
    local base = V.base
    local function Add(kind, q, place, gain, act, obj)
        if gain <= 0 or not place or not place.h then return end
        n = n + 1
        out[n] = { kind = kind, q = q, place = place, gain = gain, act = act, obj = obj }
    end
    -- Quests of the log: hand in, or work left
    local logN = 0
    for id, l in pairs(V.log) do
        logN = logN + 1
        local q = Quests.Get(id)
        if q and not V.skipped[id] and not l.apart then
            -- Taken by some players only: the others take it first
            if l.missing then
                local w = Worth(q, V)
                Add("accept", q, Nearest(q.starts, V.pos), (w.xp + 30) * 0.6 * T.started, TALK)
            elseif l.complete then
                Add("turnin", q, Nearest(q.ends, V.pos), (Quests.XP(q, V.level) + ((list.opens[id] or 0) * T.opensIn + 20)) * T.started, TALK)
            elseif not TooHard(q, V) then
                local total, todo = 0, {}
                for i, o in ipairs(q.objs) do
                    local left = 1 - (l.obj[i] or 0)
                    if left > 0 and o.kind ~= "have" and #o.places > 0 then
                        local s, x = Work(o, V.level, left)
                        s = s * V.pace
                        total = total + s + 15
                        todo[#todo + 1] = { i, o, s, x, left }
                    end
                end
                for _, t in ipairs(todo) do
                    local p = Spot(t[2], V.pos, t[5])
                    if p then
                        local share = (t[3] + 15) / total
                        local back = Nearest(q.ends, p)
                        local home = back and World.Pair(p, back, V.speed) * 0.35 * share or 0
                        Add("objective", q, p, (Quests.XP(q, V.level) * share + t[4]) * T.started, t[3] + home + (q.escort and 240 or 0), t[1])
                    end
                end
            end
        end
    end
    -- Quests to take
    if logN < V.logMax then
        for i, q in ipairs(list) do
            if i % 60 == 0 and tick then tick() end
            if #q.starts > 0 and not q.unknown and q.level <= V.level + 3 and q.min <= V.level and q.level >= V.level - 12
                and not TooHard(q, V) then
                local need = Planner.Open(q, V)
                local w = need and Worth(q, V)
                local extra = (list.opens[q.id] or 0) * T.opens
                local surplus = w and w.xp - base * w.cost * T.price
                if w and surplus + extra > 0 then
                    Add("accept", q, Nearest(q.starts, V.pos), (max(0, surplus) + extra) * T.ahead * need, TALK)
                end
            end
        end
    end
    return out
end

-- A place to kill creatures of the right level; those the player has skipped only when there is nothing else
function Planner.Camp(V, from, zone, up, horizon)
    local best, bestS, other, otherS = nil, 0, nil, 0
    for i, c in ipairs(ns.CAMPS) do
        local lvl = c[1]
        if lvl <= V.level + (up or 0) and lvl >= V.level - 4 and (c[2] == 3 or c[2] == V.side)
            and (not zone or World.Zone({ m = c[3], h = c[6] }) == zone) then
            local place = { m = c[3], x = c[4], y = c[5], h = c[6] }
            local t = World.Time(from, place)
            if t < huge then
                local rate = Quests.MobXP(V.level, lvl) / KillSec(V.level, lvl) * min(1, 0.7 + c[7] / 40)
                -- A time to spend there (world buffs): what is left of it after the way; otherwise the way weighs lightly
                local s = horizon and rate * max(0, horizon - t) / horizon or rate * 900 / (900 + t * T.travel)
                local camp = { place = place, level = lvl, npc = c[8], time = t, index = i }
                if V.noCamp and V.noCamp[c[8]] then
                    if s > otherS then other, otherS = camp, s end
                elseif s > bestS then
                    best, bestS = camp, s
                end
            end
        end
    end
    return best or not zone and other or nil
end

-- The step of killing creatures at a camp, up to a quarter of an hour or the next level
function Planner.Kill(V, camp)
    if not camp then return nil end
    local need = V.level < Quests.MAX_LEVEL and Quests.LEVEL_XP[V.level] - V.xp or 0
    local xp = max(1, min(need, V.base * 900))
    return { kind = "grind", camp = camp.index, place = camp.place, npc = camp.npc, level = camp.level, travel = camp.time, work = xp / V.base, xp = xp,
        toLevel = V.level + 1, score = V.base, zone = V.zone }
end

-- Quests of the zone that open at the next level, when it is close: worth killing a few creatures here meanwhile
function Planner.Soon(V, list, from)
    if V.level >= Quests.MAX_LEVEL or (Quests.LEVEL_XP[V.level] - V.xp) / V.base > 1500 then return nil end
    local found
    V.level = V.level + 1
    for _, q in ipairs(list) do
        if #q.starts > 0 and not q.unknown and q.min <= V.level and q.level <= V.level + 3 and q.level >= V.level - 5 and World.Zone(q.starts[1]) == V.zone
            and not TooHard(q, V) and Planner.Open(q, V) then found = true break end
    end
    V.level = V.level - 1
    return found and Planner.Kill(V, Planner.Camp(V, from, V.zone)) or nil
end

------------------------------------------------------------------------
-- Virtual player
------------------------------------------------------------------------
local function Virtual(S)
    Planner.SetMode(S.mode)
    local k = S.kill or Planner.KillPrior(S.class)
    if math.abs(k - kill) > 0.001 then kill, worthLevel = k, nil end
    local doneV, log = {}, {}
    for id, l in pairs(S.log) do
        local o = {}
        for i, v in pairs(l.obj or {}) do o[i] = v end
        log[id] = { complete = l.complete, obj = o, missing = l.missing, apart = l.apart }
    end
    local V = {
        level = S.level, xp = S.xp, side = S.side, race = S.race, class = S.class, pos = S.pos, speed = S.speed, pace = S.pace or 1,
        log = log, logMax = S.logMax or 20, group = S.group, dungeon = S.dungeon, skipped = S.skipped or {}, noCamp = S.noCamp, hearth = S.hearth, time = 0,
        done = function(id) return doneV[id] or S.done(id) end, doneV = doneV,
        who = S.who or { S },
        zone = S.mode == "zone" and (S.zone or World.Zone(S.pos)) or nil,
    }
    V.base = Planner.GrindRate(V.level, V.pace)
    return V
end
Planner.Virtual = Virtual

local function Gain(V, xp)
    V.xp = V.xp + xp
    while V.level < Quests.MAX_LEVEL and V.xp >= Quests.LEVEL_XP[V.level] do
        V.xp = V.xp - Quests.LEVEL_XP[V.level]
        V.level = V.level + 1
        V.base = Planner.GrindRate(V.level, V.pace)
        if V.level == 40 and V.mount then V.speed = World.RUN * 1.6 end
    end
end

-- The step is done: move, spend the time, take the XP
function Planner.Apply(V, s)
    V.time = V.time + s.travel + s.work
    V.pos = s.place
    if s.hearth then V.hearth = nil end
    local q = s.q
    if s.kind == "accept" then
        local l = V.log[q.id]
        if l and l.missing then l.missing = nil else l = { complete = true, obj = {} } end
        for i, o in ipairs(q.objs) do
            if o.kind == "have" then l.obj[i] = 1 else l.complete = false end
        end
        V.log[q.id] = l
    elseif s.kind == "objective" then
        local l = V.log[q.id]
        local _, x = Work(q.objs[s.obj], V.level, 1 - (l.obj[s.obj] or 0))
        l.obj[s.obj] = 1
        l.complete = true
        for i in ipairs(q.objs) do if (l.obj[i] or 0) < 1 then l.complete = false end end
        Gain(V, x)
    elseif s.kind == "turnin" then
        V.log[q.id] = nil
        V.doneV[q.id] = true
        Gain(V, Quests.XP(q, V.level))
    elseif s.kind == "grind" then
        Gain(V, s.xp)
    elseif s.kind == "dungeon" then
        -- The run: the creatures' XP, and the objectives inside of the quests under way done
        Gain(V, s.xp)
        for _, id in ipairs(s.quests or {}) do
            local l, q2 = V.log[id], Quests.Get(id)
            if l and q2 then
                for i, o in ipairs(q2.objs) do if #o.places == 0 then l.obj[i] = 1 end end
                l.complete = true
                for i in ipairs(q2.objs) do if (l.obj[i] or 0) < 1 then l.complete = false end end
            end
        end
    end
end

------------------------------------------------------------------------
-- Choice of the next step
------------------------------------------------------------------------
-- keep: { kind, id, obj } of the step under way, favoured so that the guide does not hesitate
function Planner.Next(V, list, tick, keep)
    local from = World.From(V.pos, V.speed)
    local home = V.hearth and World.From(V.hearth, V.speed)
    local cands = Candidates(V, list, tick)
    local regions = {}
    local here
    for i, c in ipairs(cands) do
        if i % 50 == 0 and tick then tick() end
        local t = World.Time(from, c.place)
        -- Hearthstone: only for a clear gain, it is ready once an hour
        if home and t > 420 then
            local h = World.Time(home, c.place) + 15
            if h < t - 300 then t, c.hearth = h, true end
        end
        c.travel = t
        if t < huge then
            local k = Region(c.place)
            local r = regions[k]
            if not r then r = { gain = 0, act = 0, travel = huge } regions[k] = r end
            r.gain, r.act = r.gain + c.gain, r.act + c.act
            if t < r.travel then r.travel = t end
            r[#r + 1] = c
            if V.zone and World.Zone(c.place) == V.zone then r.here, here = true, true end
            if keep and c.kind == keep.kind and c.q.id == keep.id and c.obj == keep.obj then r.keep, c.keep = true, true end
        end
    end
    -- "Stay in the zone": the others wait until this one has nothing left, or nothing before the next level
    if V.zone then
        if here then
            for k, r in pairs(regions) do if not r.here then regions[k] = nil end end
        else
            local soon = Planner.Soon(V, list, from)
            if soon then return soon end
            -- The next zone: the one with the most to do for the trip, not the one with the best single quest
            local sum, top, topS = {}, nil, 0
            for _, r in pairs(regions) do
                local z = World.Zone(r[1].place) or 0
                local s = sum[z] or { gain = 0, act = 0, travel = huge }
                sum[z] = s
                s.gain, s.act, s.travel = s.gain + r.gain, s.act + r.act + 40, min(s.travel, r.travel)
            end
            for z, s in pairs(sum) do
                local v = s.gain / (s.act + s.travel + T.settle)
                if v > topS or v == topS and z < (top or 0) then top, topS = z, v end
            end
            if topS < V.base * T.stay then
                local step = Planner.Kill(V, Planner.Camp(V, from, V.zone))
                if step then return step end
            end
            for k, r in pairs(regions) do if (World.Zone(r[1].place) or 0) ~= top then regions[k] = nil end end
        end
    end
    local best, bestS = nil, 0
    for _, r in pairs(regions) do
        -- Best subset: the richest things first, as long as they raise the pace of the whole visit
        table.sort(r, function(a, b)
            local x, y = a.gain / (a.act + 5), b.gain / (b.act + 5)
            if x ~= y then return x > y end
            return a.q.id < b.q.id
        end)
        local g, a, top = 0, r.travel * T.travel, 0
        for _, c in ipairs(r) do
            local s = (g + c.gain) / (a + c.act + 8)
            if s > top then g, a, top = g + c.gain, a + c.act + 8, s else break end
        end
        if r.keep then top = top * 1.35 end
        if top > bestS or (top == bestS and best and r[1].q.id < best[1].q.id) then best, bestS = r, top end
    end
    if not best or bestS < V.base * T.grind then
        local step = Planner.Kill(V, V.zone and Planner.Camp(V, from, V.zone) or Planner.Camp(V, from))
        if step then return step end
        if not best then return nil end
    end
    local pick, pickS = nil, -1
    for _, c in ipairs(best) do
        local s = c.gain / (c.travel * T.travel + c.act + 5) * (c.keep and 1.5 or 1)
        if s > pickS then pick, pickS = c, s end
    end
    -- An escort or a timed quest starts for everybody at once: first hand in whatever can be handed in around
    if pick.kind == "accept" and Planner.Together(pick.q) then
        for _, c in ipairs(cands) do
            if c.kind == "turnin" and c.travel < pick.travel + 90 and c.place.m == pick.place.m
                and sqrt((c.place.x - pick.place.x) ^ 2 + (c.place.y - pick.place.y) ^ 2) < 600 then pick = c break end
        end
    end
    if V.zone then V.zone = World.Zone(pick.place) or V.zone end
    return { zone = V.zone, kind = pick.kind, q = pick.q, obj = pick.obj, place = pick.place, travel = pick.travel,
        work = pick.kind == "objective" and pick.act or TALK, hearth = pick.hearth, score = bestS }
end

-- A step kept as it is: its trip and its work are estimated again from the present state
local function Redo(V, s)
    s.travel = World.Time(World.From(V.pos, V.speed), s.place)
    if s.travel == huge then return false end
    s.hearth, s.score = nil, nil
    if s.kind == "objective" then
        local l = V.log[s.q.id]
        if not l or l.missing then return false end
        s.work = Work(s.q.objs[s.obj], V.level, 1 - (l.obj[s.obj] or 0)) * V.pace
    elseif s.kind == "turnin" then
        if not (V.log[s.q.id] and V.log[s.q.id].complete) then return false end
        s.work = TALK
    elseif s.kind == "accept" then
        local l = V.log[s.q.id]
        if not (l and l.missing or Planner.Open(s.q, V)) then return false end
        s.work = TALK
    else
        s.xp = max(1, min(Quests.LEVEL_XP[min(59, V.level)] - V.xp, V.base * 900))
        s.work = s.xp / V.base
    end
    return true
end

Planner.Redo = Redo

-- Several steps ahead, one after the other: the first draft that Tour.lua then improves. S: snapshot, n: steps, tick: called often (the caller may yield), keep: step under way (favoured),
-- first: step that must stay the first one
function Planner.Draft(S, n, tick, keep, first, horizon)
    local V = Virtual(S)
    local list = Planner.Pool(S, tick)
    local steps = {}
    for i = 1, n * 3 do
        local s = i == 1 and first and Redo(V, first) and first or Planner.Next(V, list, tick, i == 1 and keep or nil)
        if not s then break end
        s.at = V.time
        s.playerLevel = V.level
        Planner.Apply(V, s)
        -- Same creatures again up to the same level: one single step
        local last = steps[#steps]
        if s.kind == "grind" and last and last.kind == "grind" and last.camp == s.camp and last.toLevel == s.toLevel then
            last.work, last.xp = last.work + s.work, last.xp + s.xp
        else
            steps[#steps + 1] = s
        end
        if #steps >= n or V.level >= Quests.MAX_LEVEL or horizon and V.time > horizon then break end
    end
    return steps, V
end

-- Rough estimate, in seconds of play at the player's pace: from 1 to 60, and what is left from a level and its share done
-- fights: the player's own factor on the time of a kill; about two thirds of the work is made of fights
function Planner.Journey(m, level, share, pace, fights)
    pace = pace * (1 + 0.65 * ((fights or 1) - 1))
    local t = ns.JOURNEY[m] or ns.JOURNEY.fast
    local k = 60 * (t.travel + (1 - t.travel) * pace)
    local total = t[#t]
    if level > #t then return total * k, 0 end
    local a, b = t[level - 1] or 0, t[level]
    return total * k, (total - a - (b - a) * share) * k
end
