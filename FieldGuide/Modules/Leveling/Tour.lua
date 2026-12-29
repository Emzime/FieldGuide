-- The tour: a draft of the coming hour and more is improved as a whole. Quests that pay on the way are added, those that
-- cost more than they bring are taken out, and the steps are put in the order that walks the least: everything is taken at
-- a camp before leaving it, done in one round, and handed in together.
local ns = select(2, ...).Leveling.module
local World, Quests, Planner = ns.World, ns.Quests, ns.Planner
local max, min, huge, floor = math.max, math.min, math.huge, math.floor

local Tour = {}
ns.Tour = Tour
local P = {
    horizon = 7200,      -- seconds of play looked at
    steps = 100,          -- steps at most in a tour
    chain = 0.06,        -- share of the worth of the quests a quest opens, counted when it is handed in
    left = 0.5,          -- worth of the work done but not handed in at the end of the tour
    keep = 1.02,         -- the tour under way is left only for one better by this much
    price = 0.85,        -- XP per second of the time spent, next to killing creatures
    rounds = 3,
    shakes = 16,         -- pieces taken out and rebuilt another way
    zones = 1,           -- other zones compared
}
Tour.P = P
-- Styles of the player: weight of the trips and of the time
local STYLE = { fast = { 1, 1 }, zone = { 1, 0.7 }, quests = { 1.2, 0.55 }, near = { 2.2, 0.8 } }

local RANK = { accept = 1, objective = 2, turnin = 3 }
local TALK = 6

------------------------------------------------------------------------
-- A tour played by the virtual player
------------------------------------------------------------------------
local function PlaceOf(s, ref, left)
    if s.kind == "accept" then return #s.q.starts == 1 and s.q.starts[1] or Planner.Nearest(s.q.starts, ref)
    elseif s.kind == "turnin" then return #s.q.ends == 1 and s.q.ends[1] or Planner.Nearest(s.q.ends, ref)
    elseif s.kind == "objective" then
        local o = s.q.objs[s.obj]
        return #o.places == 1 and o.places[1] or Planner.Spot(o, ref, left)
    end
    return s.place
end

local function Count(t) local n = 0 for _ in pairs(t) do n = n + 1 end return n end

-- Plays the steps in order. Those that are not possible at their turn are left out (strict: nil at the first one).
-- Returns { steps = played, value = XP at the end of the horizon, time, xp }
function Tour.Play(ctx, seq, strict)
    local S, w = ctx.S, ctx.travel
    local V = Planner.Virtual(S)
    local H, rate = ctx.horizon, V.base * ctx.price
    ctx.rate = rate
    local out, xp, clock, value = {}, 0, 0, nil
    local logN = Count(V.log)
    for _, s in ipairs(seq) do
        local q, ok, work, gain = s.q, true, TALK, 0
        local l = q and V.log[q.id]
        if s.kind == "accept" then
            if l then ok = l.missing and true or false
            else ok = logN < V.logMax and Planner.Open(q, V) ~= nil and not (Planner.TooHard(q, V)) end
        elseif s.kind == "objective" then
            ok = l and not l.missing and not l.apart and (l.obj[s.obj] or 0) < 1 and not Planner.TooHard(q, V)
        elseif s.kind == "turnin" then
            ok = l and l.complete and not l.missing and not l.apart
        end
        local place = ok and PlaceOf(s, V.pos, l and s.obj and 1 - (l.obj[s.obj] or 0))
        ok = place and place.h and true or false
        local t, hearth = 0, nil
        if ok then
            t = World.Pair(V.pos, place, V.speed)
            if V.hearth and t > 420 then
                local h = World.Pair(V.hearth, place, V.speed) + 15
                if h < t - 300 then t, hearth = h, true end
            end
            if t == huge then ok = false end
        end
        if ok then
            if s.kind == "objective" then
                work, gain = Planner.Work(q.objs[s.obj], V.level, 1 - (l.obj[s.obj] or 0))
                work = work * V.pace + (q.escort and 240 or 0)
            elseif s.kind == "turnin" then
                gain = Quests.XP(q, V.level) + (ctx.opens[q.id] or 0) * P.chain
            elseif s.kind == "grind" then
                gain = max(1, min((Quests.LEVEL_XP[V.level] or 1) - V.xp, s.xp))
                work = gain / V.base
            end
            local n = { kind = s.kind, q = q, obj = s.obj, place = place, travel = t, work = work, hearth = hearth, at = V.time, playerLevel = V.level,
                camp = s.camp, npc = s.npc, level = s.level, toLevel = s.kind == "grind" and V.level + 1 or nil, xp = gain }
            local spent = t * w + work
            if not value and clock + spent > H then value = xp + gain * (H - clock) / spent end
            clock, xp = clock + spent, xp + gain
            if s.kind == "accept" and not l then logN = logN + 1 elseif s.kind == "turnin" then logN = logN - 1 end
            Planner.Apply(V, n)
            -- The same creatures count for the other quests under way that want them
            if s.kind == "objective" and q.objs[s.obj].kind == "kill" then Tour.Shared(V, q, s.obj) end
            out[#out + 1] = n
            if V.level >= Quests.MAX_LEVEL then break end
        elseif strict then return nil end
    end
    if not value then
        -- What is under way at the end still counts for a part
        local left = 0
        for id, l in pairs(V.log) do
            local q = Quests.Get(id)
            if q and #q.objs > 0 then
                local done = 0
                for i in ipairs(q.objs) do done = done + (l.obj[i] or (l.complete and 1 or 0)) end
                left = left + Quests.XP(q, V.level) * done / #q.objs * P.left
            end
        end
        value = xp + left + (H - clock) * rate
    end
    return { steps = out, value = value, time = clock, xp = xp }
end

function Tour.Shared(V, q, obj)
    local o = q.objs[obj]
    for id, l in pairs(V.log) do
        if id ~= q.id and not l.complete then
            local p = Quests.Get(id)
            for i, x in ipairs(p and p.objs or {}) do
                if x.kind == "kill" and x.target == o.target and (l.obj[i] or 0) < 1 then
                    l.obj[i] = min(1, (l.obj[i] or 0) + o.n / max(1, x.n))
                    l.complete = true
                    for j in ipairs(p.objs) do if (l.obj[j] or 0) < 1 then l.complete = false end end
                end
            end
        end
    end
end

------------------------------------------------------------------------
-- Order
------------------------------------------------------------------------
-- a has to come before b
local function Before(a, b)
    if not (a.q and b.q) then return false end
    if a.q.id == b.q.id then return RANK[a.kind] < RANK[b.kind] end
    if a.kind == "turnin" and b.kind == "accept" then
        for _, p in ipairs(b.q.any) do if p == a.q.id then return true end end
        for _, p in ipairs(b.q.all) do if p == a.q.id then return true end end
    end
    return false
end

local function Span(ctx, a, b) return a and b and World.Pair(a, b, ctx.speed) or 0 end

-- Moves short runs of steps where they cost the least walking
local function Reorder(ctx, tour, from)
    local seq = tour.steps
    local n, tries, tick = #seq, 0, ctx.tick
    local better, pass = true, 0
    while better and pass < 6 do
        better, pass = false, pass + 1
        for len = 1, 4 do
            local i = from
            while i + len - 1 <= #seq do
                if tick then tick() end
                local a, z = seq[i], seq[i + len - 1]
                local prev = i > 1 and seq[i - 1].place or ctx.pos
                local nxt = seq[i + len]
                local cut = Span(ctx, prev, a.place) + (nxt and Span(ctx, z.place, nxt.place) - Span(ctx, prev, nxt.place) or 0)
                local bestK, bestG = nil, 6
                if cut > 6 then
                    -- Later
                    local ok = true
                    for k = i + len, #seq do
                        for j = i, i + len - 1 do if Before(seq[j], seq[k]) then ok = false break end end
                        if not ok then break end
                        local p, x = seq[k].place, seq[k + 1]
                        local g = cut - (Span(ctx, p, a.place) + (x and Span(ctx, z.place, x.place) - Span(ctx, p, x.place) or 0))
                        if g > bestG then bestK, bestG = k, g end
                    end
                    -- Earlier: between k and k + 1
                    for k = i - 1, from, -1 do
                        ok = true
                        for j = i, i + len - 1 do if Before(seq[k], seq[j]) then ok = false break end end
                        if not ok then break end
                        local p, x = k > 1 and seq[k - 1].place or ctx.pos, seq[k]
                        local g = cut - (Span(ctx, p, a.place) + Span(ctx, z.place, x.place) - Span(ctx, p, x.place))
                        if g > bestG then bestK, bestG = -k, g end
                    end
                end
                if bestK and tries < 90 then
                    tries = tries + 1
                    local new, run = {}, {}
                    for j = i, i + len - 1 do run[#run + 1] = seq[j] end
                    for j = 1, #seq do
                        if bestK == -j then for _, s in ipairs(run) do new[#new + 1] = s end end
                        if j < i or j >= i + len then new[#new + 1] = seq[j] end
                        if bestK == j then for _, s in ipairs(run) do new[#new + 1] = s end end
                    end
                    local t = Tour.Play(ctx, new, true)
                    if t and t.value > tour.value + 0.5 then
                        tour, seq, better = t, t.steps, true
                    end
                end
                i = i + 1
            end
        end
    end
    return tour
end

------------------------------------------------------------------------
-- Quests added and taken out
------------------------------------------------------------------------
-- Cheapest place for a step after position "after": position and seconds added
local function Slot(ctx, seq, s, after, last)
    local best, bestT, where = nil, huge, nil
    last = min(last or #seq, #seq)
    for k = after, last do
        local prev = k > 0 and seq[k].place or ctx.pos
        local place = PlaceOf(s, prev, 1)
        if place and place.h then
            local nxt = seq[k + 1]
            local t = Span(ctx, prev, place) + (nxt and Span(ctx, place, nxt.place) - Span(ctx, prev, nxt.place) or 0)
            if t < bestT then best, bestT, where = k, t, place end
        end
    end
    return best, bestT, where
end

local function Put(seq, k, s) table.insert(seq, k + 1, s) end

-- The whole quest placed in a copy of the steps; second value: what it brings, less the time it takes
local function Insert(ctx, tour, q, from)
    local V, seq = ctx.V, tour.steps
    -- Already in the log: only what is left of it
    local l = V.log[q.id]
    if l and (l.missing or l.apart or Planner.TooHard(q, V)) then return nil end
    -- First position where it can be taken
    local after = from - 1
    if l then after = from - 1
    elseif V.level < q.min or Planner.TooHard(q, V) or #q.any > 0 or #q.all > 0 then
        local pos = {}
        for i, s in ipairs(seq) do if s.kind == "turnin" then pos[s.q.id] = i end end
        for _, p in ipairs(q.all) do
            if not V.done(p) then
                if not pos[p] then return nil end
                after = max(after, pos[p])
            end
        end
        if #q.any > 0 then
            local first = huge
            for _, p in ipairs(q.any) do
                if V.done(p) then first = 0 break end
                if pos[p] and pos[p] < first then first = pos[p] end
            end
            if first == huge then return nil end
            after = max(after, first)
        end
        while after < #seq and seq[after + 1].playerLevel < q.min do after = after + 1 end
    end
    local level = (seq[min(#seq, after + 1)] or V).playerLevel or V.level
    if level < q.min and not l then return nil end
    local rate = ctx.rate
    local xp = Quests.XP(q, level) + (ctx.opens[q.id] or 0) * P.chain
    local work, todo = (l and 1 or 2) * TALK, {}
    local part = false      -- a quest of the log with something left whose place is not known yet
    for i, o in ipairs(q.objs) do
        local left = l and (l.complete and 0 or 1 - (l.obj[i] or 0)) or 1
        if o.kind ~= "have" and left > 0 then
            if #o.places == 0 then
                if not l then return nil end
                part = true
            else
                local s, x = Planner.Work(o, level, left)
                work, xp = work + s * V.pace, xp + x
                todo[#todo + 1] = i
            end
        end
    end
    if l and #q.objs == 0 and not l.complete then part = true end
    if part and #todo == 0 then return nil end
    if q.escort then work = work + 240 end
    local net = xp - work * rate
    if net <= 0 then return nil end
    local new, k, t = {}, nil, nil
    for i, s in ipairs(seq) do new[i] = s end
    local first, last = after, after
    if not l then
        local a = { kind = "accept", q = q }
        k, t, a.place = Slot(ctx, seq, a, after)
        if not k or net - t * ctx.travel * rate <= 0 then return nil end
        net = net - t * ctx.travel * rate
        Put(new, k, a)
        first, last = k + 1, k + 1
    end
    for _, i in ipairs(todo) do
        local s = { kind = "objective", q = q, obj = i }
        k, t, s.place = Slot(ctx, new, s, first)
        net = net - (t or huge) * ctx.travel * rate
        if not k or net <= 0 then return nil end
        Put(new, k, s)
        last = k < last and last + 1 or k + 1
    end
    if part then return new, net end
    local e = { kind = "turnin", q = q }
    k, t, e.place = Slot(ctx, new, e, last)
    net = net - (t or huge) * ctx.travel * rate
    if not k or net <= 0 then return nil end
    Put(new, k, e)
    return new, net
end

local function Within(ctx, q)
    if not ctx.zone then return true end
    if World.Zone(q.starts[1]) ~= ctx.zone then return false end
    for _, o in ipairs(q.objs) do if o.places[1] and World.Zone(o.places[1]) ~= ctx.zone then return false end end
    return true
end

local function Fill(ctx, tour, from)
    local V, tick = ctx.V, ctx.tick
    local tried = {}
    for _ = 1, 4 do
        local inside, last, ways = {}, V.level, {}
        for _, s in ipairs(tour.steps) do
            if s.q then inside[s.q.id] = true end
            last = max(last, s.playerLevel)
        end
        local level = V.level
        for i, q in ipairs(ctx.list) do
            if tick and i % 25 == 0 then tick() end
            local id = q.id
            if id ~= ctx.ban and not inside[id] and not tried[id] and not V.skipped[id] and not V.doneV[id] and (V.log[id]
                or #q.starts > 0 and not q.unknown and q.min <= last and q.level <= last + 3 and q.level >= level - 9 and Within(ctx, q)) then
                V.level = last
                local hard = Planner.TooHard(q, V)
                V.level = level
                if not hard then
                    local new, net = Insert(ctx, tour, q, from)
                    if new then ways[#ways + 1] = { q, net } end
                end
            end
        end
        if #ways == 0 then break end
        table.sort(ways, function(a, b) if a[2] ~= b[2] then return a[2] > b[2] end return a[1].id < b[1].id end)
        local added = 0
        for i = 1, min(#ways, 25) do
            if tick then tick() end
            if #tour.steps >= P.steps then break end
            local q = ways[i][1]
            local new = Insert(ctx, tour, q, from)
            local t = new and Tour.Play(ctx, new, true)
            if t and t.value > tour.value + 1 then tour, added = t, added + 1 else tried[q.id] = true end
        end
        if added == 0 then break end
    end
    return tour
end

-- Quests whose place the game only shows once they are taken: a few at a time, and only from a giver on the way
local BLIND, BLIND_TRIP, BLIND_NEAR = 4, 40, 30      -- how many at once, seconds of detour, steps looked at
local function Blind(ctx, tour, from)
    local V, count = ctx.V, 0
    if ctx.S.who and #ctx.S.who > 1 then return tour end
    local logN = 0
    for id, l in pairs(V.log) do
        logN = logN + 1
        local q = Quests.Get(id)
        if q and q.unknown and not l.complete then count = count + 1 end
    end
    if logN > V.logMax - 6 then return tour end
    local ways = {}
    for _, q in ipairs(ctx.list) do
        if q.blind and q.unknown and not q.group and #q.starts > 0 and q.min <= V.level and q.level <= V.level + 2 and q.level >= V.level - 6
            and not Planner.TooHard(q, V) and Planner.Open(q, V) and Within(ctx, q) then
            local k, t, place = Slot(ctx, tour.steps, { kind = "accept", q = q }, from - 1, BLIND_NEAR)
            if k and t * ctx.travel < BLIND_TRIP then ways[#ways + 1] = { q, t, place } end
        end
    end
    table.sort(ways, function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end return a[1].id < b[1].id end)
    for i = 1, min(#ways, BLIND - count) do
        local s = { kind = "accept", q = ways[i][1] }
        local k, _, place = Slot(ctx, tour.steps, s, from - 1, BLIND_NEAR)
        s.place = place
        local new = {}
        for j, x in ipairs(tour.steps) do new[j] = x end
        Put(new, k, s)
        local t = Tour.Play(ctx, new, true)
        if t then tour = t end
    end
    return tour
end

local function Prune(ctx, tour, from)
    local seen = {}
    for i = from, #tour.steps do
        local s = tour.steps[i]
        if not s then break end
        local key = s.q and s.q.id or s
        if not seen[key] then
            seen[key] = true
            if ctx.tick then ctx.tick() end
            local new = {}
            for j, x in ipairs(tour.steps) do if j < from or (x.q and x.q.id or x) ~= key then new[#new + 1] = x end end
            local t = Tour.Play(ctx, new)
            if t.value > tour.value + 1 then return Prune(ctx, t, from) end
        end
    end
    return tour
end

-- Takes a few quests out, those close to one another, and builds this piece again without the best one of them first:
-- kept only when the whole tour gains
local seed = 1
local function Random(n) seed = (seed * 16807) % 2147483647 return seed % n + 1 end
local function Shake(ctx, tour, from)
    for _ = 1, P.shakes do
        if ctx.tick then ctx.tick() end
        local seq = tour.steps
        if #seq - from < 6 then break end
        local mid = seq[from - 1 + Random(#seq - from + 1)]
        local out, count = {}, 0
        local size = 2 + Random(5)
        -- The quests that have a step nearest to the one drawn
        local near, seen = {}, {}
        for i = from, #seq do
            local s = seq[i]
            if s.q then
                local d = World.Pair(mid.place, s.place, ctx.speed)
                local n = seen[s.q.id]
                if n then n[2] = min(n[2], d) else n = { s.q.id, d } seen[s.q.id] = n near[#near + 1] = n end
            end
        end
        table.sort(near, function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end return a[1] < b[1] end)
        for i = 1, min(size, #near) do out[near[i][1]] = true count = count + 1 end
        local rest = {}
        for i, s in ipairs(seq) do if i < from or not (s.q and out[s.q.id]) then rest[#rest + 1] = s end end
        ctx.ban = near[1] and near[Random(min(size, #near))][1]
        local t = Fill(ctx, Tour.Play(ctx, rest), from)
        ctx.ban = nil
        t = Reorder(ctx, Fill(ctx, t, from), from)
        if t.value > tour.value + 1 then tour = Prune(ctx, t, from) end
    end
    return tour
end

-- Zones with the most to win for the trip that leads there
function Tour.Zones(ctx, count)
    local V, sum = ctx.V, {}
    local rate = V.base * ctx.price
    local row = World.From(V.pos, V.speed)
    for i, q in ipairs(ctx.list) do
        if ctx.tick and i % 40 == 0 then ctx.tick() end
        if #q.starts > 0 and not q.unknown and q.min <= V.level and q.level <= V.level + 3 and q.level >= V.level - 9
            and not Planner.TooHard(q, V) and Planner.Open(q, V) then
            local z = World.Zone(q.starts[1])
            local net = Quests.XP(q, V.level) + (ctx.opens[q.id] or 0) * 0.5 - 90 * rate
            for _, o in ipairs(q.objs) do
                local s, x = Planner.Work(o, V.level)
                net = net + x - s * V.pace * rate
            end
            if z and net > 0 then
                local c = sum[z]
                if not c then c = { z = z, net = 0, trip = huge } sum[z] = c end
                c.net = c.net + net
                c.trip = min(c.trip, (World.Time(row, q.starts[1])))
            end
        end
    end
    local all, out = {}, {}
    for _, c in pairs(sum) do
        c.net = min(c.net, rate * ctx.horizon) - c.trip * ctx.travel * rate
        if c.net > 0 then all[#all + 1] = c end
    end
    table.sort(all, function(a, b) if a.net ~= b.net then return a.net > b.net end return a.z < b.z end)
    for i = 1, min(count, #all) do out[i] = all[i].z end
    return out
end

------------------------------------------------------------------------
-- Several steps ahead
------------------------------------------------------------------------
local under                              -- steps of the tour under way
function Tour.Forget() under = nil end
-- Steps left in the tour under way
function Tour.Left() return under and #under or 0 end

local function Improve(ctx, steps, from)
    local tour = Tour.Play(ctx, steps)
    for _ = 1, P.rounds do
        local v = tour.value
        tour = Fill(ctx, tour, from)
        tour = Reorder(ctx, tour, from)
        tour = Prune(ctx, tour, from)
        if tour.value < v * 1.002 then break end
    end
    return tour
end

local function Same(a, b)
    return a.kind == b.kind and a.obj == b.obj and (a.q and a.q.id) == (b.q and b.q.id) and a.camp == b.camp
end

-- Same arguments as Planner.Draft. light: only brings the tour under way up to date with what the player has just done;
-- otherwise other tours are built and compared with it
function Planner.Route(S, n, tick, keep, first, light)
    Planner.Reset()                 -- a computation left halfway may have changed the weights
    local V = Planner.Virtual(S)
    local style = STYLE[S.mode] or STYLE.fast
    local list = Planner.Pool(S, tick)
    local ctx = { S = S, V = V, pos = V.pos, speed = V.speed, zone = V.zone, list = list, opens = list.opens, tick = tick,
        horizon = P.horizon, travel = style[1], price = style[2] * P.price }
    local from = first and 2 or 1
    local best
    if under then
        local seq = { first }
        for _, s in ipairs(under) do
            -- Not the creatures the player has skipped
            local out = s.kind == "grind" and S.noCamp and S.noCamp[s.npc]
            if not out and not (first and Same(s, first)) then seq[#seq + 1] = s end
        end
        best = Improve(ctx, seq, from)
        best.value = best.value * P.keep
    end
    local function Try(draft)
        local t = Improve(ctx, draft, from)
        if not best or t.value > best.value then best = t end
    end
    light = light and best and #best.steps > 0
    if not light then
        Try((Planner.Draft(S, P.steps, tick, keep, first, P.horizon)))
        local T = Planner.T
        local ahead, price = T.ahead, T.price
        T.ahead, T.price = 1, 0.4
        local draft = Planner.Draft(S, P.steps, tick, keep, first, P.horizon)
        T.ahead, T.price = ahead, price
        Try(draft)
        -- Other zones: a tour built from nothing in each of the most promising ones, then opened to the rest
        if not ctx.zone then
            for _, z in ipairs(Tour.Zones(ctx, P.zones)) do
                ctx.zone = z
                local t = Fill(ctx, Tour.Play(ctx, { first }), from)
                ctx.zone = nil
                if #t.steps > 0 then Try(t.steps) end
            end
        end
    end
    if not light then best = Shake(ctx, best, from) end
    best = Blind(ctx, best, from)
    -- A quest taken must be handed in within the tour: one whose hand-in fell beyond its end is not taken now
    for _ = 1, 3 do
        local ends, cut = {}, false
        for _, s in ipairs(best.steps) do if s.kind == "turnin" and s.q then ends[s.q.id] = true end end
        local kept = {}
        for _, s in ipairs(best.steps) do
            if s.q and (s.kind == "accept" or s.kind == "objective") and not ends[s.q.id] and not V.log[s.q.id] and not (S.log and S.log[s.q.id]) then cut = true
            else kept[#kept + 1] = s end
        end
        if not cut then break end
        local t = Tour.Play(ctx, kept)
        if not t then break end
        best = t
    end
    under = best.steps
    if #best.steps == 0 then
        -- Nothing pays more than killing creatures from here
        local row = World.From(V.pos, V.speed)
        local step = Planner.Kill(V, V.zone and Planner.Camp(V, row, V.zone) or Planner.Camp(V, row))
        if step then step.at, step.playerLevel, step.zone = 0, V.level, World.Zone(step.place) end
        return { step }, V, best
    end
    local out = {}
    for i = 1, min(n, #best.steps) do
        local s = best.steps[i]
        s.zone = World.Zone(s.place)
        out[i] = s
    end
    return out, V, best
end
