-- Quest table: records are kept as text and read when first needed
local ns = select(2, ...).Leveling.module

local Quests = {}
ns.Quests = Quests

local RAW, cache = ns.QUESTS, {}
ns.QUESTS = nil
local num = tonumber

local function Ids(s)
    local t = {}
    for v in s:gmatch("%d+") do t[#t + 1] = num(v) end
    return t
end

-- "n197:0:-8902:-162:83" -> { kind, id, m, x, y, h }
-- A = person of the Alliance, H = of the Horde: the other camp's givers are left out
local function Camp()
    local side = ns.side or UnitFactionGroup and UnitFactionGroup("player")
    return (side == "Alliance" or side == 1) and "H" or (side == "Horde" or side == 2) and "A" or nil
end
local function Points(s)
    local t, enemy = {}, Camp()
    for kind, id, m, x, y, h in s:gmatch("(%a)(%d+):(%d+):(-?%d+):(-?%d+):(%d+)") do
        if kind ~= enemy then
            if kind == "A" or kind == "H" then kind = "n" end
            t[#t + 1] = { kind = kind, id = num(id), m = num(m), x = num(x), y = num(y), h = num(h) }
        end
    end
    return t
end

local KIND = { k = "kill", l = "loot", g = "gather", o = "object", t = "talk", e = "event", h = "have", i = "item" }

function Quests.Get(id)
    local q = cache[id]
    if q ~= nil then return q or nil end
    local s = RAW[id]
    if not s then cache[id] = false return nil end
    local f = {}
    for v in (s .. ";"):gmatch("([^;]*);") do f[#f + 1] = v end
    q = {
        id = id, level = num(f[1]), min = num(f[2]), side = num(f[3]), races = num(f[4]), races2 = num(f[5]),
        classes = num(f[6]), xp = num(f[7]), flags = num(f[8]), starts = Points(f[9]), ends = Points(f[10]),
        any = Ids(f[12]), all = Ids(f[13]), excl = Ids(f[14]), nxt = num(f[15]), maxLevel = num(f[16]), items = Ids(f[17]),
        crumb = num(f[18]), uses = Ids(f[19] or ""), objs = {},
    }
    local fl = q.flags
    q.group, q.escort, q.timed = fl % 2 == 1, math.floor(fl / 2) % 2 == 1, math.floor(fl / 4) % 2 == 1
    q.byItem, q.unknown = math.floor(fl / 8) % 2 == 1, math.floor(fl / 16) % 2 == 1
    -- No data tells where to go, but the game's map does once the quest is taken
    q.blind = math.floor(fl / 32) % 2 == 1 and #q.ends > 0
    -- Library books: offered only while this item is in the bags
    if math.floor(fl / 64) % 2 == 1 then q.need = q.items[1] end
    -- On the way to a raid or a dungeon key: its follow-up is always taken
    q.attune = math.floor(fl / 128) % 2 == 1
    -- Nobody to hand it in to on this side
    if #q.ends == 0 then q.unknown = true end
    for part in f[11]:gmatch("[^|]+") do
        local kind, target, n, lvl, chance, elite, places = part:match("^(%a)(%d+):(%d+):(%d+):(%d+):(%d+):(.*)$")
        local o = { kind = KIND[kind], target = num(target), n = num(n), level = num(lvl), chance = num(chance), elite = elite == "1", places = {} }
        for m, x, y, h, r, c in places:gmatch("(%d+):(-?%d+):(-?%d+):(%d+):(%d+):(%d+)") do
            o.places[#o.places + 1] = { m = num(m), x = num(x), y = num(y), h = num(h), r = num(r), count = num(c) }
        end
        q.objs[#q.objs + 1] = o
    end
    -- Done in a dungeon (Data/DungeonQuests.lua): the objectives with no place are inside, not unknown; some have no XP
    -- in the data. A quest of the main table counts only when something is left to do inside.
    q.dungeon = math.floor(fl / 256) % 2 == 1
    if not q.dungeon and ns.DUNGEON_MARK and ns.DUNGEON_MARK[id] then
        for _, o in ipairs(q.objs) do if #o.places == 0 and o.kind ~= "have" then q.dungeon = true end end
    end
    if q.dungeon then
        q.unknown = #q.ends == 0
        if (q.xp or 0) == 0 and ns.DUNGEON_XP and ns.DUNGEON_XP[id] then q.xp = ns.DUNGEON_XP[id] end
    end
    cache[id] = q
    if ns.Places then ns.Places.Fill(q) end
    return q
end

function Quests.Forget() wipe(cache) end
function Quests.Known(id) return RAW[id] ~= nil end
function Quests.All() return RAW end

------------------------------------------------------------------------
-- Names: the client's own first, then the game's names of the data files, then English
------------------------------------------------------------------------
local NAMES = ns.NAMES
local function Find(kind, id)
    local pat = "\n" .. id .. "\t([^\n]*)\n"
    local t = NAMES[kind .. "_loc"]
    return (t and ("\n" .. t):match(pat)) or ("\n" .. (NAMES[kind] or "")):match(pat)
end
local seen = { q = {}, n = {}, o = {} }
local function Name(kind, id)
    local n = seen[kind][id]
    if not n then
        n = Find(kind, id)
        if n then seen[kind][id] = n end
    end
    return n
end

function Quests.Title(id)
    if seen.q[id] and seen.q[-id] then return seen.q[id] end
    local f = C_QuestLog and (C_QuestLog.GetTitleForQuestID or C_QuestLog.GetQuestInfo)
    local ok, t = pcall(function() return f and f(id) end)
    if ok and type(t) == "string" and not ns.core.IsSecret(t) and t ~= "" then
        seen.q[id], seen.q[-id] = t, true
        return t
    end
    return Name("q", id) or ("#" .. id)
end
function Quests.Npc(id) return Name("n", id) or ("#" .. id) end
function Quests.Object(id) return Name("o", id) or ("#" .. id) end
function Quests.PointName(p) return p.kind == "o" and Quests.Object(p.id) or Quests.Npc(p.id) end

------------------------------------------------------------------------
-- XP rules of WoW Forever (measured on players' turn-ins by the Polestar project)
------------------------------------------------------------------------
local LEVEL_XP = { 400, 900, 1400, 2100, 2800, 3600, 4500, 5400, 6500, 7600, 8800, 10100, 11400, 12900, 14400, 16000, 17700, 19400, 21300,
    23200, 25200, 27300, 29400, 31700, 34000, 36400, 38900, 41400, 44300, 47400, 50800, 54500, 58600, 62800, 67100, 71600, 76100, 80800,
    85700, 90700, 95800, 101000, 106300, 111800, 117500, 123200, 129100, 135100, 141200, 147500, 153900, 160400, 167100, 173900, 180800,
    187900, 195000, 202300, 209800 }
Quests.LEVEL_XP = LEVEL_XP
Quests.MAX_LEVEL = 60

-- XP a quest gives at a player level: full up to 5 levels over, then a fifth less for each level more, a tenth from
-- 10 levels over
function Quests.XP(q, level)
    local d = level - q.level
    local share = d <= 5 and 1 or d == 6 and 0.8 or d == 7 and 0.6 or d == 8 and 0.4 or d == 9 and 0.2 or 0.1
    return q.xp * share
end

local function ZeroDiff(l)
    return l <= 7 and 5 or l <= 9 and 6 or l <= 11 and 7 or l <= 15 and 8 or l <= 19 and 9 or l <= 29 and 11 or l <= 39 and 12
        or l <= 44 and 13 or l <= 49 and 14 or l <= 54 and 15 or l <= 59 and 16 or 17
end
function Quests.GreyLevel(l)
    if l <= 5 then return 0 end
    if l <= 39 then return l - math.floor(l / 10) - 5 end
    if l <= 59 then return l - math.floor(l / 5) - 1 end
    return l - 9
end
-- XP of a creature killed alone
function Quests.MobXP(level, mob, elite)
    local v
    if mob >= level then
        v = (level * 5 + 45) * (1 + 0.05 * math.min(4, mob - level))
    elseif mob <= Quests.GreyLevel(level) then
        return 0
    else
        v = math.max(0, (mob * 5 + 45) * (1 - (level - mob) / ZeroDiff(level)))
    end
    return elite and v * 2 or v
end
