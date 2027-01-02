-- What the player's own play measures for the guide, kept for all characters:
-- * drop chances of quest items: each corpse looted while a quest of the log wants an item is counted for that item, and
--   whether the item was in it. Only creatures that have dropped it at least once count as its sources.
-- * dungeon entrances: the last place outside before going into a dungeon.
local ns = select(2, ...).Leveling.module
local core = ns.core
local State, Quests = ns.State, ns.Quests

local Loot = {}
ns.Loot = Loot

local TRUST = 15          -- corpses of its sources before a measured chance is used
local seen = {}           -- corpses already counted (a corpse opened twice counts once)

local function Secret(v) return v == nil or (core.IsSecret and core.IsSecret(v)) end

local function NpcOf(guid)
    if Secret(guid) then return nil end
    local kind, _, _, _, _, id = strsplit("-", guid)
    if kind ~= "Creature" then return nil end
    return tonumber(id)
end

local function Store()
    local g = core.db and core.db.global
    if not g then return nil end
    g.drops = g.drops or {}
    return g.drops
end

-- Items the quests of the log still want from creatures
local function Wanted()
    local out = {}
    for id, l in pairs(State.log or {}) do
        local q = not l.complete and Quests.Get(id)
        if q then
            for i, o in ipairs(q.objs) do
                if o.kind == "loot" and (l.obj[i] or 0) < 1 and o.target then out[o.target] = true end
            end
        end
    end
    return out
end

function Loot.OnLoot()
    if not (GetNumLootItems and GetLootSourceInfo) then return end
    local want = Wanted()
    if not next(want) then return end
    local store = Store()
    if not store then return end
    -- Corpses of this loot window, and the wanted items in each
    local corpses = {}
    for slot = 1, GetNumLootItems() do
        local link = GetLootSlotLink and GetLootSlotLink(slot)
        local item = not Secret(link) and link and tonumber(link:match("item:(%d+)"))
        local src = { GetLootSourceInfo(slot) }
        for k = 1, #src, 2 do
            local guid = src[k]
            local npc = NpcOf(guid)
            if npc and not seen[guid] then
                corpses[guid] = corpses[guid] or { npc = npc, got = {} }
                if item and want[item] then corpses[guid].got[item] = true end
            end
        end
    end
    for guid, c in pairs(corpses) do
        seen[guid] = true
        for item in pairs(want) do
            local t = store[item] or {}
            store[item] = t
            local r = t[c.npc] or { 0, 0 }
            t[c.npc] = r
            r[1] = r[1] + 1
            if c.got[item] then r[2] = r[2] + 1 end
        end
    end
end

-- Measured chance (percent) of an item on the quest, or nil while too few corpses have been looted
function Loot.DropChance(item)
    local store = item and Store()
    local t = store and store[item]
    if not t then return nil end
    local n, got = 0, 0
    for _, r in pairs(t) do
        if r[2] > 0 then n, got = n + r[1], got + r[2] end
    end
    if n < TRUST then return nil end
    return math.max(1, 100 * got / n)
end
State.DropChance = Loot.DropChance

------------------------------------------------------------------------
-- Dungeon entrances
------------------------------------------------------------------------
local outside            -- last place outside an instance
local visit              -- the dungeon the player is in, counted once a visit
local function Watch()
    if not IsInInstance then return end
    local inside, kind = IsInInstance()
    if not inside then
        visit = nil
        if State.pos and State.pos.m then outside = { m = State.pos.m, x = State.pos.x, y = State.pos.y } end
        return
    end
    if kind ~= "party" or not outside or not GetInstanceInfo then return end
    local map = select(8, GetInstanceInfo())
    if visit == map then return end
    visit = map
    local g = core.db and core.db.global
    if not (map and g) then return end
    g.entrances = g.entrances or {}
    local e = g.entrances[map]
    if not e then
        g.entrances[map] = { m = outside.m, x = math.floor(outside.x + 0.5), y = math.floor(outside.y + 0.5), n = 1 }
    else
        e.n = (e.n or 1) + 1
    end
end

Loot.Watch = Watch

local f = CreateFrame("Frame")
f:RegisterEvent("LOOT_READY")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("ZONE_CHANGED_NEW_AREA")
f:RegisterEvent("ZONE_CHANGED")
f:SetScript("OnEvent", function(_, event)
    if event == "LOOT_READY" then pcall(Loot.OnLoot) else pcall(Watch) end
end)
-- The place outside, kept fresh: going into a dungeon happens at its door
if C_Timer and C_Timer.NewTicker then C_Timer.NewTicker(3, function() pcall(Watch) end) end
