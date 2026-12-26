-- FieldGuide - levelling guide: for a crafting profession, the cheapest (or fastest) series of recipes from the
-- current skill to 300, with the reagents to buy or gather, the recipes to learn and the ranks to train.
--
-- The chance of a skill point follows the colours (the game files store neither the green threshold nor the
-- chance itself): 1 while orange, 1 down to 1/2 through yellow, 1/2 down to 0 through green (Crafts.Chance).
-- A step is a run of one recipe; the route is the one with the lowest total, where each skill point costs
-- (price of one craft + weight of one craft) / chance, and learning a recipe costs once (its price).
local _, ns = ...
local L = ns.L
local FG = ns.FG

local Guide = {}
ns.Guide = Guide

local MAX = 300
local RANKS = { 75, 150, 225 }
-- Weight of one craft (copper) by priority: lowest cost, balanced, fastest (fewer crafts: orange first)
local WEIGHT = { cost = 0, balanced = 1000, speed = 10000 }

---------------------------------------------------------------------------
-- Prices
---------------------------------------------------------------------------
-- Auction house price sources, tried in this order when the option is "auto"; only the installed ones count
local SOURCES = {
    {
        key = "auctionator", name = "Auctionator",
        ok = function() return Auctionator and Auctionator.API and Auctionator.API.v1 and Auctionator.API.v1.GetAuctionPriceByItemID end,
        get = function(id) return Auctionator.API.v1.GetAuctionPriceByItemID("FieldGuide", id) end,
    },
    {
        key = "tsm", name = "TradeSkillMaster",
        ok = function() return TSM_API and TSM_API.GetCustomPriceValue end,
        get = function(id) return TSM_API.GetCustomPriceValue("DBMinBuyout", "i:" .. id) or TSM_API.GetCustomPriceValue("DBMarket", "i:" .. id) end,
    },
    {
        -- Read by FieldGuide itself in auction house searches (one day kept as current)
        key = "fieldguide", name = "FieldGuide",
        ok = function() return ns.db.global.ahPrices and next(ns.db.global.ahPrices) ~= nil end,
        get = function(id) local t = ns.db.global.ahPrices[id] return t and t[1] end,
    },
    {
        key = "vendorflip", name = "VendorFlip",
        ok = function() return VendorFlip and VendorFlip.API and VendorFlip.API.GetAuctionPrice end,
        get = function(id) return VendorFlip.API.GetAuctionPrice(id) end,
    },
}
Guide.SOURCES = SOURCES

local function Settings()
    return ns.db.profile.guide
end

-- Auction price of an item (copper) and the name of its source, from the chosen source (or the first installed)
function Guide.AuctionPrice(id)
    local want = Settings().ahSource
    if want == "none" then return nil end
    for _, s in ipairs(SOURCES) do
        if (want == "auto" or want == s.key) and s.ok() then
            local ok, p = pcall(s.get, id)
            if ok and type(p) == "number" and p > 0 then return p, s.name end
        end
    end
end

-- Name of the auction source in use ("None" when no source is installed)
function Guide.SourceName()
    local want = Settings().ahSource
    if want == "none" then return L["None"] end
    for _, s in ipairs(SOURCES) do
        if (want == "auto" or want == s.key) and s.ok() then return s.name end
    end
    return L["None"]
end

-- Vendor price (copper) of a reagent sold by vendors: read at a vendor, else about four times its sell price
-- (the usual ratio for vendor goods, shown as an estimate)
function Guide.VendorPrice(id)
    local read = ns.db.global.vendorPrices and ns.db.global.vendorPrices[id]
    local f = ns.Crafts.Haggle()
    if read then return read * f, false end
    if ns.CRAFT_REAGENT_VENDORS and ns.CRAFT_REAGENT_VENDORS[id] then
        local sell = select(11, ns.GetItemInfo(id))
        if sell and sell > 0 then return sell * 4 * f, true end
    end
end

-- Gathered by one of the character's gathering professions (herb, ore, leather, fish)
local function GatheredByMe(id)
    local g = ns.Crafts.GatherResource and ns.Crafts.GatherResource(id)
    return g and FG:Skill(g.type) and true or false
end

-- Unit cost of a reagent: { cost, ah, vendor, gathered, estimate }
local unitCache = {}
local function Unit(id)
    local u = unitCache[id]
    if u then return u end
    local ah = Guide.AuctionPrice(id)
    local vendor, vendorEst = Guide.VendorPrice(id)
    -- A vendor price not read at a vendor is only a guess (some sellers are limited or seasonal, e.g. the
    -- Darkmoon Faire herbs): with an auction price known, the guess is not used nor shown
    if ah and vendorEst then vendor, vendorEst = nil, nil end
    local gathered = GatheredByMe(id)
    local cost, est
    if gathered and Settings().gathered == "free" then
        cost = 0
    elseif ah and vendor then
        cost, est = math.min(ah, vendor), (vendor < ah) and vendorEst
    elseif ah or vendor then
        cost, est = ah or vendor, (not ah) and vendorEst
    else
        -- No price known: its sell price as a floor, flagged
        local sell = select(11, ns.GetItemInfo(id))
        cost, est = sell or 0, true
    end
    u = { cost = cost, ah = ah, vendor = vendor, gathered = gathered, estimate = est }
    unitCache[id] = u
    return u
end
Guide.Unit = Unit

---------------------------------------------------------------------------
-- Legacy tree perk "Working Overtime" (5 ranks): a higher chance of a skill point from any tradeskill.
-- The rank is read from the Legacy tree (C_Traits); one rank's value is read from the spell.
---------------------------------------------------------------------------
local OVERTIME = 1225451
function Guide.LegacyBonus()
    local rank = ns.Crafts.PerkRank(OVERTIME)
    if rank <= 0 then return 0 end
    -- The tooltip gives the bonus of one rank ("4 %"); ranks add up (5 ranks = 20 %)
    local per = 4
    local desc = (C_Spell and C_Spell.GetSpellDescription and C_Spell.GetSpellDescription(OVERTIME)) or (GetSpellDescription and GetSpellDescription(OVERTIME))
    if desc and not ns.IsSecret(desc) then
        local n = tonumber(((desc:match("(%d+[%.,]?%d*)%s*%%") or ""):gsub(",", ".")))
        if n and n > 0 and n <= 10 then per = n end
    end
    return rank * per
end

-- Chance of a point with the bonus added (orange stays 100%, grey stays 0)
local function Chance(levels, skill, bonus)
    local p = ns.Crafts.Chance(levels, skill)
    if p and p > 0 and p < 1 and bonus > 0 then p = math.min(1, p + bonus / 100) end
    return p
end
Guide.Chance = Chance

---------------------------------------------------------------------------
-- Candidates: crafts of the profession the character knows or can learn (trainer, vendor recipe)
---------------------------------------------------------------------------
local function Candidates(prof)
    local C = ns.Crafts
    local out = {}
    local faction = UnitFactionGroup("player")
    for spell, d in pairs(ns.CRAFT_SPELLS or {}) do
        -- A craft the Forever windows do not offer is only used when the player knows it
        local retired = ns.CRAFT_RETIRED and ns.CRAFT_RETIRED[spell] and not (IsPlayerSpell and IsPlayerSpell(spell))
        if d[1] == prof and not retired then
            local entry = C.EntryForSpell(spell)
            local levels = C.Levels(spell, entry and entry.req, entry and entry.trainer)
            local known = (entry and C:IsKnown(entry)) or (IsPlayerSpell and IsPlayerSpell(spell)) or false
            local acq, how, where
            if known then
                acq, how = 0, "known"
            elseif ns.CRAFT_STARTERS and ns.CRAFT_STARTERS[spell] then
                -- Comes with the skill itself (Instant Poison): nothing to learn
                acq, how = 0, "skill"
            elseif entry and entry.trainer and not entry.seen then
                -- Fee read at a trainer (0 until a trainer window lists it)
                local training = ns.POISON_TRAINING and ns.POISON_TRAINING[spell]
                acq, how = (ns.db.global.trainerCosts and ns.db.global.trainerCosts[spell]) or (training and training[2]) or 0, "trainer"
                where = C:Trainers(entry)[1]
            elseif entry and not entry.trainer and C.ReputationOK(entry.item) ~= false then
                -- Vendor recipes asking for a reputation the character does not have are left out
                local v = C:Vendors(entry, faction)[1]
                if v and v.map then
                    local catalogue = ns.CRAFT_FOREVER and entry.item and ns.CRAFT_FOREVER[entry.item]
                    acq, how, where = v.price or (catalogue and catalogue[3] and catalogue[3] * ns.Crafts.Haggle()) or 0, "vendor", v
                end
            end
            if levels and acq then
                -- Cost of one craft: its reagents, less what the product sells for at a vendor
                local cost, est = 0, false
                local r = d[6] or {}
                for i = 1, #r, 2 do
                    local u = Unit(r[i])
                    cost = cost + u.cost * r[i + 1]
                    est = est or u.estimate
                end
                -- craft (to choose the route): less what the product sells for; gross (shown): what is spent
                local value = d[5] > 0 and select(11, ns.GetItemInfo(d[5])) or 0
                out[#out + 1] = { spell = spell, entry = entry, levels = levels, known = known, acq = acq, how = how, where = where,
                    reagents = r, craft = math.max(0, cost - (value or 0)), gross = cost, estimate = est, product = d[5] > 0 and d[5] or nil,
                    value = value or 0, ups = (ns.db.global.skillUps and ns.db.global.skillUps[spell]) or 1 }
            end
        end
    end
    return out
end

---------------------------------------------------------------------------
-- Route
---------------------------------------------------------------------------
-- Steps from the current skill to 300: steps { { from, to, c (candidate), crafts, cost, learn }, ... }, ranks to
-- train on the way, the skill where the route stops when no usable recipe is left (nil when it reaches 300), start
-- Routes are kept a little while: the window rebuilds its sheet often (item data arriving, bags, clicks) and a
-- route only changes with the skill, the settings or the prices
local planCache = {}
local function Pack(...) return { n = select("#", ...), ... } end
local PLAN_TTL = 30
function Guide:Invalidate() wipe(planCache) end
local function Cached(kind, prof, compute)
    local rank, max = FG:Skill(prof)
    local set = Settings()
    local key = table.concat({ kind, prof, tostring(rank), tostring(max), set.priority or "", set.ahSource or "",
        set.gathered or "", tostring(Guide.LegacyBonus()), tostring(ns.Crafts.Haggle()) }, ":")
    Guide.bonus = Guide.LegacyBonus()
    local c = planCache[key]
    if not (c and GetTime() - c.t < PLAN_TTL) then
        c = { t = GetTime(), r = Pack(compute()) }
        planCache[key] = c
    end
    return unpack(c.r, 1, c.r.n)
end

function Guide:Plan(prof)
    return Cached("craft", prof, function() return self:ComputePlan(prof) end)
end

function Guide:ComputePlan(prof)
    wipe(unitCache)
    -- Profession not learned yet: the route starts at 1 (learn it at a trainer first)
    local start = FG:Skill(prof)
    local learned = start ~= nil
    start = start or 1
    if start >= MAX then return {}, {}, nil, start, learned end
    local cands = Candidates(prof)
    local W = WEIGHT[Settings().priority] or WEIGHT.balanced
    local bonus = Guide.LegacyBonus()
    self.bonus = bonus
    local INF = math.huge
    -- dp[s]: lowest total to reach skill s; f[c][t]: lowest total reaching t with c as the running recipe.
    -- A craft gives one point, or several while orange when the game says so (skillUps read in the
    -- profession window), so a craft can jump from s to s + ups.
    local dp, pick = { [start] = 0 }, {}
    local f, segStart = {}, {}
    for i = 1, #cands do f[i], segStart[i] = {}, {} end
    local reach = start -- highest skill reached so far
    for s = start, MAX - 1 do
        if s > start then
            local best, bestI = INF, nil
            for i = 1, #cands do
                local v = f[i][s]
                if v and v < best then best, bestI = v, i end
            end
            if bestI then dp[s], pick[s] = best, bestI end
        end
        local base = dp[s]
        if base then
            local any = false
            for i, c in ipairs(cands) do
                local p = Chance(c.levels, s, bonus)
                if p and p > 0 then
                    local g = 1
                    if p >= 1 and (c.ups or 1) > 1 then g = math.max(1, math.min(c.ups, c.levels[4] - s, MAX - s)) end
                    local keep = f[i][s] or INF
                    local new = base + c.acq
                    local v, st
                    if keep <= new then v, st = keep, segStart[i][s] else v, st = new, s end
                    v = v + (c.craft + W) / p
                    local t = s + g
                    if v < (f[i][t] or INF) then
                        f[i][t], segStart[i][t] = v, st
                        any = true
                        if t > reach then reach = t end
                    end
                end
            end
            if not any and reach <= s then
                -- No recipe gives a point here: the route stops
                local steps, ranks = self:Back(cands, pick, segStart, start, s, prof)
                return steps, ranks, s, start, learned
            end
        end
    end
    do
        local best, bestI = INF, nil
        for i = 1, #cands do
            local v = f[i][MAX]
            if v and v < best then best, bestI = v, i end
        end
        pick[MAX] = bestI
    end
    local steps, ranks = self:Back(cands, pick, segStart, start, MAX, prof)
    return steps, ranks, nil, start, learned
end

-- Crafts that reach `to` from `from` in 9 runs out of 10 (not only on average): the chance of each point
-- changes with the skill, so the odds of having 0, 1, 2... points are followed craft after craft. A craft
-- gives `ups` points while orange.
local CONFIDENCE = 0.9
function Guide.CoveredCrafts(c, from, to, bonus)
    local need = to - from
    if need <= 0 then return 0 end
    local chance, gain = {}, {}
    for k = 0, need - 1 do
        local p = Chance(c.levels, from + k, bonus) or 0
        chance[k] = p
        gain[k] = (p >= 1 and (c.ups or 1) > 1) and math.max(1, math.min(c.ups, need - k, c.levels[4] - (from + k))) or 1
    end
    local odds, nxt = { [0] = 1 }, {}
    local crafts = 0
    while (odds[need] or 0) < CONFIDENCE and crafts < 5000 do
        crafts = crafts + 1
        wipe(nxt)
        nxt[need] = odds[need] or 0
        for k = 0, need - 1 do
            local o = odds[k]
            if o and o > 0 then
                local p = chance[k]
                if p > 0 then
                    local t = math.min(need, k + gain[k])
                    nxt[k] = (nxt[k] or 0) + o * (1 - p)
                    nxt[t] = (nxt[t] or 0) + o * p
                else
                    nxt[k] = (nxt[k] or 0) + o
                end
            end
        end
        odds, nxt = nxt, odds
    end
    return crafts
end

-- Walks the route back from `stop` into steps: the best recipe reaching s, from where its run started
function Guide:Back(cands, pick, segStart, start, stop, prof)
    local steps = {}
    local s = stop
    while s > start do
        local i = pick[s]
        local k = segStart[i][s]
        local c = cands[i]
        local crafts = Guide.CoveredCrafts(c, k, s, self.bonus or 0)
        table.insert(steps, 1, { from = k, to = s, c = c, crafts = crafts, cost = crafts * c.gross,
            resale = c.product and crafts * (c.value or 0) or 0 })
        s = k
    end
    -- Learning costs once, on the first step of each recipe
    local seen = {}
    for _, st in ipairs(steps) do
        if not seen[st.c] and not st.c.known then st.learn = st.c.acq end
        seen[st.c] = true
    end
    -- Ranks to train on the way (75, 150, 225), from the current cap
    local _, max = FG:Skill(prof)
    local ranks = {}
    for _, r in ipairs(ns.CLASS_SKILL[prof] and {} or RANKS) do
        if r >= (max or 0) and r < (steps[#steps] and steps[#steps].to or 0) then ranks[#ranks + 1] = r end
    end
    return steps, ranks
end

-- Reagents of the whole route (or of steps from index i): { { id, count, unit }, ... }, total cost
function Guide.Shopping(steps, first, last)
    local need, order = {}, {}
    for i = first or 1, last or #steps do
        local st = steps[i]
        local r = st.c.reagents
        for j = 1, #r, 2 do
            if not need[r[j]] then need[r[j]] = 0 order[#order + 1] = r[j] end
            need[r[j]] = need[r[j]] + r[j + 1] * st.crafts
        end
    end
    local out, total = {}, 0
    for _, id in ipairs(order) do
        local u = Unit(id)
        -- Already in the bags or the bank: only the rest is bought
        local have = (GetItemCount and GetItemCount(id, true)) or 0
        if ns.IsSecret(have) then have = 0 end
        local buy = math.max(0, need[id] - have)
        out[#out + 1] = { id = id, count = need[id], have = math.min(have, need[id]), buy = buy, unit = u }
        total = total + u.cost * buy
    end
    return out, total
end

---------------------------------------------------------------------------
-- Gathering professions (herbalism, mining, skinning, fishing)
---------------------------------------------------------------------------
-- For each skill, the resource to gather (the highest orange or yellow one, else the highest green one, as the
-- window's "next target") and the zone with the most spawn points for it (on the player's continent first).
-- Skinning: beasts of the highest level the skill can skin, in a zone of that level. Steps are runs of the same
-- target and zone. Fishing: the skill-up chance depends on the skill, not on the fish: no count of catches.

-- Resource to aim at with a given skill
-- Resources found only inside an instance, or with almost no spawn point known, are left out
local function Farmable(r)
    if r.group or r.inside or r.where then return false end
    local counts = ns.SpawnMap and ns.SpawnMap:Supports(r) and ns.SpawnMap:Count(r)
    if not counts then return true end
    local n = 0
    for _, c in pairs(counts) do n = n + c end
    return n >= 10 or r.type == "fish"
end

local function GatherTarget(prof, skill, boxes)
    local best, green
    for _, r in ipairs(ns.Data.Resources) do
        -- Lockpicking: chests and footlockers first; lockboxes (from Pick Pocket) only where none fits
        if r.type == prof and Farmable(r) and (not r.pick or boxes) then
            local b = ns.Band(r.req, skill, ns.Data:Thresholds(r))
            if (b == "orange" or b == "yellow") and (not best or r.req > best.req) then best = r end
            if b == "green" and (not green or r.req > green.req) then green = r end
        end
    end
    if not (best or green) and prof == "lock" and not boxes then return GatherTarget(prof, skill, true) end
    return best or green
end

-- Zone with the most points for a resource (fishing: only zones fished without losing catches at this skill)
local function MostZone(r, skill)
    local counts = ns.SpawnMap and ns.SpawnMap:Count(r) or {}
    local here = ns.CurrentZone and ns.CurrentZone()
    local cont = here and ns.Data.Continent(here)
    local best, bestN, bestMine
    for _, id in ipairs((ns.Data:Zones(r))) do
        local okFish = r.type ~= "fish" or (ns.Data.FishZoneSkill[id] or 1) <= skill
        if okFish then
            local n = counts[id] or 0
            local mine = cont ~= nil and ns.Data.Continent(id) == cont
            if not best or (mine and not bestMine) or (mine == bestMine and n > bestN) then
                best, bestN, bestMine = id, n, mine
            end
        end
    end
    return best, bestN
end

-- Skinning: zone whose creature levels hold the wanted level (player's continent first, then the closest range)
local function SkinZone(level)
    local here = ns.CurrentZone and ns.CurrentZone()
    local cont = here and ns.Data.Continent(here)
    local best, bestScore
    for id, range in pairs(ns.Data.ZoneLevels) do
      if type(id) == "number" then -- zones whose map is not known yet are left out
        local inside = level >= range[1] and level <= range[2]
        local score = (inside and 0 or 1000) + ((cont and ns.Data.Continent(id) ~= cont) and 100 or 0)
            + math.abs((range[1] + range[2]) / 2 - level)
        if not bestScore or score < bestScore or (score == bestScore and id < best) then best, bestScore = id, score end
      end
    end
    return best
end

-- Chance of a point when gathering a resource (players' estimate, same shape as crafting)
local function GatherChance(req, skill, bonus)
    -- Green taken halfway between yellow and grey: the usual estimate for gathering
    local p = ns.Crafts.Chance({ req, req + 25, req + 62, req + 100 }, skill)
    if p and p > 0 and p < 1 and (bonus or 0) > 0 then p = math.min(1, p + bonus / 100) end
    return p or 0
end

-- Steps { from, to, r (resource, nil for skinning), zone, points, level (skinning), gathers }, ranks, start, learned
function Guide:PlanGather(prof)
    return Cached("gather", prof, function() return self:ComputePlanGather(prof) end)
end

function Guide:ComputePlanGather(prof)
    local start = FG:Skill(prof)
    local learned = start ~= nil
    start = start or 1
    local bonus = Guide.LegacyBonus()
    self.bonus = bonus
    local steps = {}
    local cur
    for s = start, MAX - 1 do
        local key, step
        if prof == "skin" then
            local level = math.min(60, ns.MaxCreatureLevel(s))
            local zone = SkinZone(level)
            key = zone
            step = { zone = zone, level = level, minLevel = level, chance = 1 }
        else
            local r = GatherTarget(prof, s)
            if not r then break end
            local zone, n = MostZone(r, s)
            key = r.key .. ":" .. tostring(zone)
            step = { r = r, zone = zone, points = n, chance = prof ~= "fish" and GatherChance(r.req, s, bonus) or nil }
        end
        if cur and cur.key == key then
            cur.to = s + 1
            if prof == "skin" then cur.level = step.level end
        else
            step.key, step.from, step.to, step.gathers = key, s, s + 1, 0
            steps[#steps + 1] = step
            cur = step
        end
        if step.chance and step.chance > 0 then cur.gathers = cur.gathers + 1 / step.chance end
    end
    for _, st in ipairs(steps) do st.gathers = prof ~= "fish" and math.ceil(st.gathers) or nil end
    local _, max = FG:Skill(prof)
    local ranks = {}
    for _, r in ipairs(ns.CLASS_SKILL[prof] and {} or RANKS) do
        if r >= (max or 0) and r < (steps[#steps] and steps[#steps].to or 0) then ranks[#ranks + 1] = r end
    end
    return steps, ranks, start, learned
end
