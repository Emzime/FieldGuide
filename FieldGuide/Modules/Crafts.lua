-- FieldGuide - crafting professions: where to get recipes, patterns, formulas and plans
-- Sources: the recipe catalogue (CraftsData.lua, from LibCrafts-1.0), the cooking recipes of the
-- fishing data, the vendors read in game (every merchant window the player opens), and the
-- recipes and reagents read from the profession windows.
local _, ns = ...
local L, FG = ns.L, ns.FG

local Crafts = {}
ns.Crafts = Crafts

-- Recipe item subclass (item class 9) -> profession
local SUBCLASS = { [1] = "lw", [2] = "tail", [3] = "eng", [4] = "bs", [5] = "cook", [6] = "alch", [7] = "fa", [8] = "ench" }
local RECIPE_CLASS = (Enum and Enum.ItemClass and Enum.ItemClass.Recipe) or 9

local entries = {}      -- [recipeItemID] = entry in ns.Data.Resources
local knownCache = {}   -- [recipeItemID] = true / false (cleared when a recipe is learned)
local usedStatic = {}   -- [reagentItemID] = { [prof] = { [craftSpellID] = true } }
local preloaded = {}    -- [prof] = true once its recipe items were requested
local spellsWork = {}   -- [prof] = true when IsPlayerSpell answers for its crafts
local trainerCrafts = {} -- [prof] = { { spell, req }, ... } recipes taught by the profession trainers
local trainerEntries = {} -- [craft spell] = list entry of a recipe taught by the trainers

---------------------------------------------------------------------------
-- Entries
---------------------------------------------------------------------------
-- One list entry per recipe item; vendors = static ones { name, mapID, faction, x, y }
local function Entry(itemID, prof)
    local r = entries[itemID]
    if r then return r end
    r = { key = "rec_" .. itemID, type = prof, craft = true, item = itemID, req = 0, vendors = {}, from = {}, zones = {}, sources = "" }
    entries[itemID] = r
    ns.Data.Resources[#ns.Data.Resources + 1] = r
    ns.Data.byKey[r.key] = r
    return r
end

-- Ask the client for the recipe items of a profession (names, tooltips), once
function Crafts:Preload(prof)
    if preloaded[prof] or not (C_Item and C_Item.RequestLoadItemDataByID) then return end
    preloaded[prof] = true
    for id, r in pairs(entries) do
        if r.type == prof then C_Item.RequestLoadItemDataByID(id) end
    end
end

---------------------------------------------------------------------------
-- World data (cMaNGOS classic-db): vendors, quests, drops and chests of every recipe
---------------------------------------------------------------------------
local FACTION_KEY = { A = "Alliance", H = "Horde" }
local CONTINENT = { [0] = 1415, [1] = 1414 } -- Eastern Kingdoms, Kalimdor
local HBD = LibStub and LibStub("HereBeDragons-2.0", true)

local function World(r) return ns.CRAFT_WORLD and ns.CRAFT_WORLD[r.item] end

-- Name of an NPC ("n"), quest ("q") or object ("o") of the world data, in the client's language when known
local function WName(kind, id)
    local t = ns.WORLD_NAMES and ns.WORLD_NAMES[kind]
    return t and t[id] or ("#" .. id)
end

-- Point stored at index i of a record: zone map, x, y (guessed from rectangles), then the world position.
-- In game, the client says which zone the world position really is in (borders), cached in the record.
local function Point(t, i, guessOnly)
    if t._z then return t._z, t._x, t._y end
    local ui, x, y, inst, wx, wy = t[i], t[i + 1], t[i + 2], t[i + 3], t[i + 4], t[i + 5]
    if guessOnly then return ui, x, y end
    local cont = CONTINENT[inst]
    if HBD and cont and C_Map and C_Map.GetMapInfoAtPosition and (wx ~= 0 or wy ~= 0) then
        local cx, cy = HBD:GetZoneCoordinatesFromWorld(wy, wx, cont)
        local info = cx and C_Map.GetMapInfoAtPosition(cont, cx, cy)
        if info and info.mapID and info.mapID ~= cont then
            local zx, zy = HBD:GetZoneCoordinatesFromWorld(wy, wx, info.mapID)
            if zx then ui, x, y = info.mapID, math.floor(zx * 1000 + 0.5) / 10, math.floor(zy * 1000 + 0.5) / 10 end
        end
    end
    t._z, t._x, t._y = ui, x, y
    return ui, x, y
end
Crafts.Point = Point

-- Quest title in the client's language when the client knows the quest, else the English one
local function QuestTitle(id, english)
    if GetLocale() == "enUS" or GetLocale() == "enGB" or (ns.WORLD_NAMES and english ~= ("#" .. id)) then
        -- The names file of the client's language already has it (else the English title)
        if GetLocale() ~= "enUS" and GetLocale() ~= "enGB" and C_QuestLog and C_QuestLog.GetTitleForQuestID then
            local t = C_QuestLog.GetTitleForQuestID(id)
            if t and t ~= "" then return t end
        end
        return english
    end
    if C_QuestLog and C_QuestLog.GetTitleForQuestID then
        local t = C_QuestLog.GetTitleForQuestID(id)
        if t and t ~= "" then return t end
        if C_QuestLog.RequestLoadQuestByID then C_QuestLog.RequestLoadQuestByID(id) end
    end
    return english
end

-- Monsters dropping it when it is a world drop (too many to list): count and level range
function Crafts:WorldDrop(r)
    local w = World(r)
    if w and w.dn and w.dn > #(w.d or {}) then return w.dn, w.dl[1], w.dl[2] end
end

-- Zones of a recipe: its vendors' zones, then drop and object zones (filters and search use them)
local function UpdateZones(r)
    local seen, list = {}, {}
    local function add(id) if id and not seen[id] then seen[id] = true list[#list + 1] = id end end
    local vendors = Crafts:Vendors(r, nil, true)
    for _, v in ipairs(vendors) do add(v.map) end
    local rec = ns.db.global.recipes[r.item]
    local w = World(r)
    for _, kind in ipairs({ { "q", 5 }, { "d", 5 }, { "o", 2 } }) do
        for _, t in ipairs(w and w[kind[1]] or {}) do if t[kind[2]] and t[kind[2]] > 0 then add(t[kind[2]]) end end
    end
    local kinds = Crafts:SourceKinds(r)
    for _, kind in ipairs({ "quests", "drops" }) do
        for _, info in pairs(rec and rec[kind] or {}) do add(info.map) end
    end
    -- List groups: "At vendors" / "Quest rewards" / "Loot and world objects"
    if #vendors > 0 or kinds:find("V", 1, true) then
        r.group = "rvendor"
    elseif kinds:find("Q", 1, true) then
        r.group = "rquest"
    elseif kinds == "" then
        r.group = "rother"
    else
        r.group = "rworld"
    end
    add(r.drop)
    if r.object then add(r.object.map) end
    r.zones = list
end

-- Gathered resource for an item (herb, ore, leather, fish...): its own item, then extra and gives
local resByItem
local function GatherResource(itemID)
    if not resByItem then
        resByItem = {}
        for _, g in ipairs(ns.Data.Resources) do
            if not g.craft and not g.mobs then
                if g.item and not g.loot then resByItem[g.item] = resByItem[g.item] or g end
                for _, id in ipairs(g.extra or {}) do resByItem[id] = resByItem[id] or g end
                for _, id in ipairs(g.gives or {}) do resByItem[id] = resByItem[id] or g end
            end
        end
    end
    return resByItem[itemID]
end
Crafts.GatherResource = GatherResource

-- What makes a reagent: a craft of a profession (craft spell and its recipe item, if any) or Mining smelting
local madeBy, taughtBy
local function MadeBy(itemID)
    if not madeBy then
        madeBy, taughtBy = {}, {}
        -- Several items may teach the same craft (recipe, cookbook...): all of them are kept
        for item, spell in pairs(ns.RECIPE_TEACHES or {}) do
            taughtBy[spell] = taughtBy[spell] or {}
            table.insert(taughtBy[spell], item)
        end
        local function add(product, info)
            local cur = madeBy[product]
            -- Several crafts may give the same item: the one learned first
            if not cur or info.yellow < cur.yellow then madeBy[product] = info end
        end
        for spell, c in pairs(ns.CRAFT_SPELLS or {}) do
            if c[5] and c[5] > 0 then add(c[5], { prof = c[1], spell = spell, yellow = c[3], reagents = c[6] }) end
        end
        for spell, c in pairs(ns.SMELT_SPELLS or {}) do
            add(c[4], { prof = "ore", smelt = true, spell = spell, yellow = c[2], reagents = c[5] })
        end
    end
    local m = madeBy[itemID]
    if m and m.recipe == nil then
        m.recipe = false
        for _, item in ipairs(taughtBy[m.spell] or {}) do
            if entries[item] then m.recipe = entries[item] break end
        end
    end
    return m
end
Crafts.MadeBy = MadeBy

-- List entry of a craft spell: the recipe item teaching it, else the trainer entry
function Crafts.EntryForSpell(spell)
    if not spell then return nil end
    MadeBy(0)
    local best
    for _, item in ipairs(taughtBy[spell] or {}) do
        local r = entries[item]
        -- A recipe with a known source first
        if r and (not best or (best.group == "rother" and r.group ~= "rother")) then best = r end
    end
    return best or trainerEntries[spell]
end

-- Craft seen in the game's profession window with no list entry (no recipe item, no trainer known):
-- an entry of its own, named from its spell ("Source not known yet")
function Crafts:SpellEntry(spell, prof)
    local d = ns.CRAFT_SPELLS and ns.CRAFT_SPELLS[spell]
    if not d or trainerEntries[spell] or Crafts.EntryForSpell(spell) then return nil end
    local product = d[5] > 0 and d[5] or nil
    local r = { key = "tr_" .. spell, type = prof or d[1], craft = true, trainer = true, seen = true, spell = spell, req = 0,
        levels = Crafts.Levels(spell, 0), item = product, product = product, reagents = d[6] or {},
        vendors = {}, from = {}, zones = {}, sources = "", group = "rother" }
    trainerEntries[spell] = r
    ns.Data.Resources[#ns.Data.Resources + 1] = r
    ns.Data.byKey[r.key] = r
    for i = 1, #r.reagents, 2 do
        local g = GatherResource(r.reagents[i])
        if g then r.from[#r.from + 1] = g.key end
    end
    return r
end

-- Profession of a craft spell
function Crafts.SpellProf(spell)
    local c = ns.CRAFT_SPELLS and ns.CRAFT_SPELLS[spell]
    if c then return c[1] end
    if ns.SMELT_SPELLS and ns.SMELT_SPELLS[spell] then return "ore" end
end

-- Ore vein of a smelted bar (through the bars it is made of: bronze -> copper bar -> copper ore)
function Crafts.SmeltOre(itemID, depth)
    local res = GatherResource(itemID)
    if res then return res end
    local m = MadeBy(itemID)
    if not (m and m.smelt) or (depth or 0) > 3 then return nil end
    for i = 1, #(m.reagents or {}), 2 do
        local ore = Crafts.SmeltOre(m.reagents[i], (depth or 0) + 1)
        if ore then return ore end
    end
end

-- Squared distance from the player to a zone point, nil when not comparable (other continent, no position)
local function Distance(mapID, x, y)
    if not (HBD and HBD.GetPlayerWorldPosition and HBD.GetWorldCoordinatesFromZone and mapID and x) then return nil end
    local px, py, pinst = HBD:GetPlayerWorldPosition()
    if not px then return nil end
    local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(x / 100, y / 100, mapID)
    if not wx or inst ~= pinst then return nil end
    return (wx - px) ^ 2 + (wy - py) ^ 2
end
Crafts.Distance = Distance

-- Trainers of a craft, nearest first ({ name, map, x, y, faction = "A"/"H"/"" }). When the trainer lists do not have
-- it (Forever additions), the trainers of the profession teaching crafts of at least that skill
local trainerTier
-- Reagent of a craft (vendor prices read for the levelling guide, e.g. the poison suppliers)
local reagentSet
function Crafts.IsReagent(itemID)
    if not reagentSet then
        reagentSet = {}
        for _, d in pairs(ns.CRAFT_SPELLS or {}) do
            for i = 1, #d[6], 2 do reagentSet[d[6][i]] = true end
        end
    end
    return reagentSet[itemID] or false
end

function Crafts:Trainers(r)
    -- Poisons: the rogue trainers
    if r.type == "poison" then
        local out = {}
        for _, t in ipairs(ns.GATHER_TRAINERS and ns.GATHER_TRAINERS.poison or {}) do
            out[#out + 1] = { name = ns.GatherTrainerName(t[1]), map = t[3], x = t[4], y = t[5], faction = t[2], d = Distance(t[3], t[4], t[5]) }
        end
        local mine = UnitFactionGroup("player") == "Horde" and "H" or "A"
        local function rank(t) return t.faction == mine and 0 or t.faction == "" and 1 or 2 end
        table.sort(out, function(a, b)
            local fa, fb = rank(a), rank(b)
            if fa ~= fb then return fa < fb end
            if (a.d ~= nil) ~= (b.d ~= nil) then return a.d ~= nil end
            if a.d and b.d and a.d ~= b.d then return a.d < b.d end
            return a.name < b.name
        end)
        return out
    end
    local ids = ns.CRAFT_TRAINERS and ns.CRAFT_TRAINERS[r.spell]
    if not ids then
        if not trainerTier then
            trainerTier = {}
            for sp, list in pairs(ns.CRAFT_TRAINERS or {}) do
                local e = trainerEntries[sp]
                if e then
                    trainerTier[e.type] = trainerTier[e.type] or {}
                    for _, id in ipairs(list) do
                        trainerTier[e.type][id] = math.max(trainerTier[e.type][id] or 0, e.req or 0)
                    end
                end
            end
        end
        ids = {}
        for id, top in pairs(trainerTier[r.type] or {}) do
            if top >= (r.req or 0) then ids[#ids + 1] = id end
        end
    end
    local out = {}
    for _, id in ipairs(ids) do
        local t = ns.CRAFT_TRAINER_NPCS and ns.CRAFT_TRAINER_NPCS[id]
        if t then
            local mapID, x, y = Point(t, 2)
            out[#out + 1] = { name = WName("n", id), map = mapID, x = x, y = y, faction = t[1], d = Distance(mapID, x, y) }
        end
    end
    local mine = UnitFactionGroup("player") == "Horde" and "H" or "A"
    -- Own faction first, then neutral ones (often behind a reputation, e.g. Timbermaw Hold), then the other faction
    local function rank(t) return t.faction == mine and 0 or t.faction == "" and 1 or 2 end
    table.sort(out, function(a, b)
        local fa, fb = rank(a), rank(b)
        if fa ~= fb then return fa < fb end
        if (a.d ~= nil) ~= (b.d ~= nil) then return a.d ~= nil end
        if a.d and b.d and a.d ~= b.d then return a.d < b.d end
        return a.name < b.name
    end)
    return out
end

-- Enchanting materials obtained by disenchanting items (dusts, essences, shards, nexus crystal)
local DISENCHANTED = {}
for _, id in ipairs({ 10940, 11083, 11137, 11176, 16204, 10938, 10939, 10998, 11082, 11134, 11135, 11174, 11175, 16202, 16203,
    10978, 11084, 11138, 11139, 11177, 11178, 14343, 14344, 20725 }) do DISENCHANTED[id] = true end
function Crafts.Disenchanted(itemID) return DISENCHANTED[itemID] end

-- Monsters dropping a reagent: count, level range and the best rates { chance, name, mapID, x, y, min, max }
function Crafts:ReagentDrops(itemID)
    local d = ns.CRAFT_REAGENT_DROPS and ns.CRAFT_REAGENT_DROPS[itemID]
    if not d then return nil end
    local top = {}
    for _, m in ipairs(d[4] or {}) do
        local mapID, x, y = Point(m, 5)
        top[#top + 1] = { m[1], WName("n", m[2]), mapID, x, y, m[3], m[4] }
    end
    return d[1], d[2], d[3], top
end

-- Nearest vendor (player's faction or neutral) selling a reagent: name, mapID, x, y, faction key
function Crafts:NearestVendor(itemID)
    local list = ns.CRAFT_REAGENT_VENDORS and ns.CRAFT_REAGENT_VENDORS[itemID]
    if not list then return nil end
    local mine = UnitFactionGroup("player") == "Horde" and "H" or "A"
    local px, py, pinst
    if HBD and HBD.GetPlayerWorldPosition then px, py, pinst = HBD:GetPlayerWorldPosition() end
    local best, bestD, fallback
    for _, v in ipairs(list) do
        if v[2] == "" or v[2] == mine then
            local mapID, x, y = Point(v, 3)
            fallback = fallback or { v[1], mapID, x, y, v[2] }
            local wx, wy, inst
            if px and HBD.GetWorldCoordinatesFromZone and mapID and x then
                wx, wy, inst = HBD:GetWorldCoordinatesFromZone(x / 100, y / 100, mapID)
            end
            if wx and inst == pinst then
                local d = (wx - px) ^ 2 + (wy - py) ^ 2
                if not bestD or d < bestD then best, bestD = { v[1], mapID, x, y, v[2] }, d end
            end
        end
    end
    local v = best or fallback
    if not v then return nil end
    return WName("n", v[1]), v[2], v[3], v[4], v[5], #list
end

---------------------------------------------------------------------------
-- Objects a craft needs nearby (anvil, forge, cooking fire, iron oven...)
---------------------------------------------------------------------------
-- Spell focus of a craft and its name in the client's language
function Crafts.Focus(spell)
    local f = spell and ns.CRAFT_FOCUS and ns.CRAFT_FOCUS[spell]
    if not f then return nil end
    return f, (ns.FOCUS_NAMES and ns.FOCUS_NAMES[f]) or ("#" .. f)
end

-- Nearest known object of a focus: mapID, x, y, count of known spots (bundled ones, then recorded ones)
function Crafts:NearestFocus(f)
    local spots = {}
    local list = ns.FOCUS_SPOTS and ns.FOCUS_SPOTS[f]
    for i = 1, #(list or {}), 6 do
        local p = { list[i], list[i + 1], list[i + 2], list[i + 3], list[i + 4], list[i + 5] }
        if p[4] < 0 then p[4], p[5], p[6] = nil, 0, 0 end
        spots[#spots + 1] = p
    end
    local seen = ns.db and ns.db.global.focus and ns.db.global.focus[f]
    for i = 1, #(seen or {}), 3 do
        spots[#spots + 1] = { seen[i], seen[i + 1], seen[i + 2], nil, 0, 0 }
    end
    if #spots == 0 then return nil end
    local best, bestD, fallback
    local zone = ns.CurrentZone and ns.CurrentZone()
    for _, p in ipairs(spots) do
        local mapID, x, y = Point(p, 1)
        local d = Distance(mapID, x, y)
        if d and (not bestD or d < bestD) then best, bestD = { mapID, x, y }, d end
        if not fallback or mapID == zone then fallback = { mapID, x, y } end
    end
    local p = best or fallback
    return p[1], p[2], p[3], #spots
end

-- Recipe entry of the item placing an object of a focus (Forever camp objects: iron oven, loom, anvil...)
function Crafts.FocusEntry(f)
    local item = f and ns.FOCUS_ITEM and ns.FOCUS_ITEM[f]
    local made = item and MadeBy(item)
    if not made then return nil end
    return made.recipe or Crafts.EntryForSpell(made.spell), item
end

-- Records where the player stands next to an object of a focus (same spot: within 1% of the map).
-- Objects players can place themselves are not recorded: their position means nothing to others.
function Crafts:RecordFocus(f)
    if not (f and ns.db) or (IsInInstance and IsInInstance()) then return end
    if ns.FOCUS_ITEM and ns.FOCUS_ITEM[f] then return end
    local mapID, x, y = ns.PlayerMapPosition()
    if not mapID then return end
    x, y = math.floor(x * 1000 + 0.5) / 10, math.floor(y * 1000 + 0.5) / 10
    local list = ns.FOCUS_SPOTS and ns.FOCUS_SPOTS[f]
    for i = 1, #(list or {}), 6 do
        if list[i] == mapID and math.abs(list[i + 1] - x) < 1 and math.abs(list[i + 2] - y) < 1 then return end
    end
    ns.db.global.focus = ns.db.global.focus or {}
    local seen = ns.db.global.focus[f] or {}
    for i = 1, #seen, 3 do
        if seen[i] == mapID and math.abs(seen[i + 1] - x) < 1 and math.abs(seen[i + 2] - y) < 1 then return end
    end
    seen[#seen + 1], seen[#seen + 2], seen[#seen + 3] = mapID, x, y
    ns.db.global.focus[f] = seen
end

-- Focus whose name is this text (world object tooltips)
local focusByName
function Crafts.FocusByName(text)
    if not focusByName then
        focusByName = {}
        local used = {}
        for _, f in pairs(ns.CRAFT_FOCUS or {}) do used[f] = true end
        for f in pairs(used) do
            local n = ns.FOCUS_NAMES and ns.FOCUS_NAMES[f]
            if n then focusByName[n] = f end
        end
    end
    return focusByName[text]
end

-- Recording: a craft made next to its object, or the object pointed at with the mouse
local focusFrame = CreateFrame("Frame")
focusFrame:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED")
focusFrame:SetScript("OnEvent", function(_, _, unit, _, spell)
    if unit ~= "player" or ns.IsSecret(spell) then return end
    local f = Crafts.Focus(spell)
    if f then Crafts:RecordFocus(f) end
end)
GameTooltip:HookScript("OnShow", function(tt)
    if tt:GetUnit() or not ns.db then return end
    local owner = tt:GetOwner()
    if ns.IsSecret(owner) or owner ~= UIParent then return end
    local first = _G[tt:GetName() .. "TextLeft1"]
    local text = first and first:GetText()
    if not text or ns.IsSecret(text) then return end
    local f = Crafts.FocusByName(text)
    if f then Crafts:RecordFocus(f) end
end)

function Crafts:Init()
    -- Recipe catalogue: every recipe item, its skill, its sources and the reagents of its craft
    for prof, list in pairs(ns.CRAFT_DATA or {}) do
        for _, c in ipairs(list) do
            local spell, skill, recipeItem, sources, result, reagents = c[1], c[2], c[4], c[5], c[6], c[7]
            -- Crafts the Forever profession windows do not offer are left out
            if ns.CRAFT_RETIRED and ns.CRAFT_RETIRED[spell] then reagents, sources, recipeItem = {}, "", 0 end
            for i = 1, #reagents, 2 do
                local id = reagents[i]
                usedStatic[id] = usedStatic[id] or {}
                usedStatic[id][prof] = usedStatic[id][prof] or {}
                usedStatic[id][prof][spell] = true
            end
            -- Taught by the trainers ("T") or with the profession itself ("A")
            if (c[3]:find("T", 1, true) or c[3]:find("A", 1, true)) and not (ns.CRAFT_RETIRED and ns.CRAFT_RETIRED[spell]) then
                trainerCrafts[prof] = trainerCrafts[prof] or {}
                table.insert(trainerCrafts[prof], { spell = spell, req = skill, product = result > 0 and result or nil, reagents = reagents })
            end
            if recipeItem > 0 and not (ns.CRAFT_ABSENT and ns.CRAFT_ABSENT[recipeItem]) then
                local r = Entry(recipeItem, prof)
                r.req, r.spell, r.sources, r.product, r.reagents = skill, spell, sources, result > 0 and result or nil, reagents
            end
        end
    end
    -- WoW Forever recipes read from the game's API: missing ones added, required skill from the game
    for itemID, v in pairs(ns.CRAFT_FOREVER or {}) do
        local r = Entry(itemID, v[1])
        if v[2] and v[2] > 0 then r.req = v[2] end
        if v[4] and v[4] > 0 then r.product = r.product or v[4] end
        if v[5] and #v[5] > 0 and not (r.reagents and #r.reagents > 0) then r.reagents = v[5] end
    end
    -- Every recipe of the professions from the game's API (trainer ones included): what it makes and needs
    local byProduct = {}
    for prof, list in pairs(ns.CRAFT_USES or {}) do
        for _, c in ipairs(list) do
            local crafted, reagents = c[2], c[3]
            local product = crafted > 0 and ("i" .. crafted) or c[4]
            if product then
                for i = 1, #reagents, 2 do
                    local id = reagents[i]
                    usedStatic[id] = usedStatic[id] or {}
                    usedStatic[id][prof] = usedStatic[id][prof] or {}
                    usedStatic[id][prof][product] = true
                end
            end
            if crafted > 0 then byProduct[crafted] = reagents end
        end
    end
    for _, r in pairs(entries) do
        if r.product and not (r.reagents and #r.reagents > 0) and byProduct[r.product] then r.reagents = byProduct[r.product] end
    end
    -- Cooking recipes of the fish (static vendors, drops and world objects)
    for _, fish in ipairs(ns.Data.Resources) do
        local rec = fish.type == "fish" and fish.recipe
        if rec and rec.isRecipe then
            local r = Entry(rec.item, "cook")
            r.vendors = rec.vendors or {}
            r.drop, r.object = rec.drop, rec.object
            if #r.vendors > 0 and not r.sources:find("V", 1, true) then r.sources = r.sources .. "V" end
            fish.recipeEntry = r
        end
    end
    -- Recipes recorded at vendors
    for itemID, rec in pairs(ns.db.global.recipes) do
        if rec.prof then
            local r = Entry(itemID, rec.prof)
            if (r.req or 0) == 0 and rec.req and rec.req > 0 then r.req = rec.req end
        end
    end
    -- Game data of the crafts (WoW Forever client): skill-up colours, what they make, their reagents
    local CS = ns.CRAFT_SPELLS or {}
    for spell, d in pairs(CS) do
        local prof, reagents = d[1], d[6]
        for i = 1, #reagents, 2 do
            local id = reagents[i]
            usedStatic[id] = usedStatic[id] or {}
            usedStatic[id][prof] = usedStatic[id][prof] or {}
            usedStatic[id][prof][spell] = true
        end
    end
    for itemID, r in pairs(entries) do
        r.spell = (ns.RECIPE_TEACHES and ns.RECIPE_TEACHES[itemID]) or r.spell
        local d = r.spell and CS[r.spell]
        if d then
            if #d[6] > 0 then r.reagents = d[6] end
            if d[5] > 0 then r.product = d[5] end
        end
    end
    -- Crafts of the game data taught by no recipe item and missing from the catalogue (Forever additions):
    -- learned at the trainers as well
    local taught, inCatalogue = {}, {}
    for _, sp in pairs(ns.RECIPE_TEACHES or {}) do taught[sp] = true end
    for _, list in pairs(ns.CRAFT_DATA or {}) do for _, c in ipairs(list) do inCatalogue[c[1]] = true end end
    for spell, d in pairs(CS) do
        if not taught[spell] and not inCatalogue[spell] and not (ns.CRAFT_RETIRED and ns.CRAFT_RETIRED[spell]) then
            trainerCrafts[d[1]] = trainerCrafts[d[1]] or {}
            table.insert(trainerCrafts[d[1]], { spell = spell, req = d[2] > 1 and d[2] or 0 })
        end
    end
    for prof, list in pairs(trainerCrafts) do
        local keep = {}
        for _, t in ipairs(list) do
            t.levels = Crafts.Levels(t.spell, t.req, true)
            -- Forever additions are only kept with known colours (some are quest or event crafts)
            if t.levels or inCatalogue[t.spell] then keep[#keep + 1] = t end
        end
        trainerCrafts[prof] = keep
    end
    -- Recipes taught by the trainers: list entries of their own ("At the profession trainer")
    for prof, list in pairs(trainerCrafts) do
        for _, t in ipairs(list) do
            local d = CS[t.spell]
            local product = (d and d[5] > 0 and d[5]) or t.product
            -- (enchantments make no item: named and shown from their spell)
            if not trainerEntries[t.spell] then
                local r = { key = "tr_" .. t.spell, type = prof, craft = true, trainer = true, spell = t.spell, req = t.req,
                    levels = t.levels, item = product, product = product, reagents = (d and #d[6] > 0 and d[6]) or t.reagents or {},
                    vendors = {}, from = {}, zones = {}, sources = "T", group = "rtrainer" }
                trainerEntries[t.spell] = r
                t.entry = r
                ns.Data.Resources[#ns.Data.Resources + 1] = r
                ns.Data.byKey[r.key] = r
            end
        end
    end
    -- Crafts seen in the game's profession windows that FieldGuide's data does not list
    for spell, prof in pairs(ns.SEEN_CRAFTS or {}) do self:SpellEntry(spell, prof) end
    for spell, prof in pairs(ns.db.global.seenCrafts or {}) do self:SpellEntry(spell, prof) end
    for _, r in pairs(trainerEntries) do
        local seen = {}
        r.from = {}
        for i = 1, #r.reagents, 2 do
            local g = GatherResource(r.reagents[i])
            if g and not seen[g.key] then seen[g.key] = true r.from[#r.from + 1] = g.key end
        end
        -- Zones of the trainers teaching it ("My zone" filter)
        local zs = {}
        for _, tr in ipairs(Crafts:Trainers(r)) do
            if tr.map and not zs[tr.map] then zs[tr.map] = true r.zones[#r.zones + 1] = tr.map end
        end
    end
    -- Ingredients to gather: the gathered resources among the reagents
    for _, r in pairs(entries) do
        -- Skill asked by the recipe, as other players read it at the vendors on Forever, when unknown
        local seenVendors = ns.RECIPE_VENDORS_SEEN and r.item and ns.RECIPE_VENDORS_SEEN[r.item]
        if seenVendors and seenVendors[1] > 1 and (r.req or 0) <= 1 then r.req = seenVendors[1] end
        r.levels = Crafts.Levels(r.spell, r.req, r.trainer)
        local seen = {}
        for i = 1, #(r.reagents or {}), 2 do
            local g = GatherResource(r.reagents[i])
            if g and not seen[g.key] then seen[g.key] = true r.from[#r.from + 1] = g.key end
        end
        if #r.from == 0 then
            for _, fish in ipairs(ns.Data.Resources) do
                if fish.recipeEntry == r then r.from[#r.from + 1] = fish.key end
            end
        end
        UpdateZones(r)
    end
    -- Quests offering a recipe, and recipes looted (monster or object)
    local qf = CreateFrame("Frame")
    for _, e in ipairs({ "QUEST_DETAIL", "QUEST_COMPLETE", "LOOT_OPENED" }) do pcall(qf.RegisterEvent, qf, e) end
    qf:SetScript("OnEvent", function(_, e)
        if e == "LOOT_OPENED" then Crafts:ScanLoot() else Crafts:ScanQuest() end
    end)
    -- Own event frame: the addon object already handles some of these events elsewhere
    local ev = CreateFrame("Frame")
    local delayed = {
        MERCHANT_SHOW = function() Crafts:ScanMerchant() end,
        TRADE_SKILL_SHOW = function() Crafts:ScanTradeSkill() end,
        CRAFT_SHOW = function() Crafts:ScanCraft() end,
        TRAINER_SHOW = function() Crafts:ScanTrainer() end,
    }
    for e in pairs(delayed) do pcall(ev.RegisterEvent, ev, e) end -- CRAFT_SHOW only exists on older clients
    -- A recipe was learned: its "known" state may have changed
    for _, e in ipairs({ "LEARNED_SPELL_IN_TAB", "NEW_RECIPE_LEARNED", "SKILL_LINES_CHANGED" }) do pcall(ev.RegisterEvent, ev, e) end
    ev:SetScript("OnEvent", function(_, e)
        if delayed[e] then C_Timer.After(0.3, delayed[e]) else wipe(knownCache) wipe(spellsWork) end
    end)
end

---------------------------------------------------------------------------
-- Legacy tree perk "Haggling" (2 ranks): lower gold prices at every vendor. The rank is read from the Legacy
-- tree; the value of one rank is read from the spell, in percent. Prices are kept without
-- the discount and shown with the current one.
---------------------------------------------------------------------------
local HAGGLE = 1225459

-- Ranks of the Legacy tree perks, read with C_Traits: the three Legacy trees (Professions, Adventure,
-- Resourcefulness) share one config. Cached by spell until the traits change; nil when the game does not tell.
local LEGACY_TREES = { 1187, 1188, 1189 }
local legacyRanks
local function ReadLegacyRanks()
    legacyRanks = {}
    if not (C_Traits and C_Traits.GetConfigIDByTreeID) then return end
    for _, tree in ipairs(LEGACY_TREES) do
        local ok, config = pcall(C_Traits.GetConfigIDByTreeID, tree)
        local nodes = ok and config and C_Traits.GetTreeNodes(tree)
        for _, node in ipairs(nodes or {}) do
            local info = C_Traits.GetNodeInfo(config, node)
            local entry = info and info.entryIDs and info.entryIDs[1] and C_Traits.GetEntryInfo(config, info.entryIDs[1])
            local def = entry and entry.definitionID and C_Traits.GetDefinitionInfo(entry.definitionID)
            if def and def.spellID and info.currentRank and not ns.IsSecret(info.currentRank) then
                legacyRanks[def.spellID] = info.currentRank
            end
        end
    end
end
function Crafts.LegacyRank(spellID)
    if not legacyRanks then pcall(ReadLegacyRanks) end
    return legacyRanks and legacyRanks[spellID]
end
local traitsFrame = CreateFrame("Frame")
for _, e in ipairs({ "TRAIT_CONFIG_UPDATED", "TRAIT_NODE_CHANGED", "TRAIT_TREE_CHANGED", "PLAYER_ENTERING_WORLD" }) do
    pcall(traitsFrame.RegisterEvent, traitsFrame, e)
end
traitsFrame:SetScript("OnEvent", function()
    legacyRanks = nil
    if ns.Guide then ns.Guide:Invalidate() end
    if ns.Window and ns.Window.frame and ns.Window.frame:IsShown() then ns.Window:Refresh(true) end
end)

-- Rank of a perk read from the Legacy tree (0 when not taken or not given by the game)
function Crafts.PerkRank(spellID)
    return Crafts.LegacyRank(spellID) or 0
end

function Crafts.Haggle()
    local rank = Crafts.PerkRank(HAGGLE)
    if rank <= 0 then return 1 end
    local per = 5
    local desc = (C_Spell and C_Spell.GetSpellDescription and C_Spell.GetSpellDescription(HAGGLE)) or (GetSpellDescription and GetSpellDescription(HAGGLE))
    if desc and not ns.IsSecret(desc) then
        local n = tonumber(((desc:match("(%d+[%.,]?%d*)%s*%%") or ""):gsub(",", ".")))
        if n and n > 0 and n <= 25 then per = n end
    end
    return math.max(0, 1 - rank * per / 100)
end
local function BasePrice(price)
    local f = Crafts.Haggle()
    return f > 0 and math.floor(price / f + 0.5) or price
end

---------------------------------------------------------------------------
-- Reputation a recipe asks for before its vendor sells it. Known recipes: RecipeReputation.lua (faction,
-- standing) against the character's standing. Others (Forever additions): the recipe's tooltip, where the game
-- writes the "Requires <faction> - <standing>" line in red while it is not reached.
-- Returns true when the character can buy it, false when not; nil when nothing is known.
---------------------------------------------------------------------------
local function Standing(factionID)
    if C_Reputation and C_Reputation.GetFactionDataByID then
        local d = C_Reputation.GetFactionDataByID(factionID)
        if d and not ns.IsSecret(d) then return d.reaction end
    end
    if GetFactionInfoByID then
        local name, _, standing = GetFactionInfoByID(factionID)
        if name and not ns.IsSecret(standing) then return standing end
    end
end

local repPattern
local function TooltipRep(item)
    if not (C_TooltipInfo and C_TooltipInfo.GetItemByID and ITEM_REQ_REPUTATION) then return nil end
    repPattern = repPattern or ("^" .. ITEM_REQ_REPUTATION:gsub("([%(%)%.%-%+%*%?%[%]%^%$])", "%%%1"):gsub("%%s", "(.+)") .. "$")
    local info = C_TooltipInfo.GetItemByID(item)
    if not info or ns.IsSecret(info) then return nil end
    for _, line in ipairs(info.lines or {}) do
        local text = line.leftText
        if text and not ns.IsSecret(text) and text:find(repPattern) then
            local c = line.leftColor
            -- Red: not reached yet
            if c and c.r and c.r > 0.9 and c.g < 0.3 and c.b < 0.3 then return false end
            return true
        end
    end
    return nil
end

function Crafts.ReputationOK(item)
    if not item then return nil end
    local need = ns.RECIPE_REPUTATION and ns.RECIPE_REPUTATION[item]
    if need then
        local standing = Standing(need[1])
        return (standing or 0) >= need[2]
    end
    return TooltipRep(item)
end

---------------------------------------------------------------------------
-- Trainer window: what each recipe costs to learn (levelling guide). The craft is found from what it makes.
---------------------------------------------------------------------------
function Crafts:ScanTrainer()
    if ns.Guide then ns.Guide:Invalidate() end
    if not (GetNumTrainerServices and GetTrainerServiceCost) then return end
    local costs = ns.db.global.trainerCosts or {}
    ns.db.global.trainerCosts = costs
    for i = 1, GetNumTrainerServices() do
        local cost = GetTrainerServiceCost(i)
        local link = GetTrainerServiceItemLink and GetTrainerServiceItemLink(i)
        local itemID = link and not ns.IsSecret(link) and tonumber(link:match("item:(%d+)"))
        local m = itemID and MadeBy(itemID)
        if m and m.spell and cost and not ns.IsSecret(cost) then costs[m.spell] = cost end
        -- Skill the trainer asks for this recipe (the start of its orange; the client tables leave it at 1)
        if m and m.spell and GetTrainerServiceSkillReq then
            local _, level = GetTrainerServiceSkillReq(i)
            if type(level) == "number" and not ns.IsSecret(level) and level > 0 then
                ns.db.global.trainerReqs = ns.db.global.trainerReqs or {}
                ns.db.global.trainerReqs[m.spell] = level
            end
        end
    end
end

---------------------------------------------------------------------------
-- Auction house: lowest unit buyout seen in searches (FieldGuide's own price source for the levelling guide)
---------------------------------------------------------------------------
local function KeepAH(itemID, unit)
    if not (itemID and unit and unit > 0) or ns.IsSecret(unit) then return end
    local t = ns.db.global.ahPrices or {}
    ns.db.global.ahPrices = t
    local old = t[itemID]
    -- A new search replaces readings older than a day; the same day keeps the lowest
    if not old or (time() - old[2]) > 86400 or unit < old[1] then
        t[itemID] = { math.floor(unit + 0.5), time() }
        if ns.Guide then ns.Guide:Invalidate() end
    end
end
local ahFrame = CreateFrame("Frame")
for _, e in ipairs({ "AUCTION_ITEM_LIST_UPDATE", "COMMODITY_SEARCH_RESULTS_UPDATED", "ITEM_SEARCH_RESULTS_UPDATED" }) do
    pcall(ahFrame.RegisterEvent, ahFrame, e)
end
ahFrame:SetScript("OnEvent", function(_, e, arg)
    if e == "AUCTION_ITEM_LIST_UPDATE" and GetNumAuctionItems and GetAuctionItemInfo then
        -- Classic auction house: one page of results
        for i = 1, GetNumAuctionItems("list") do
            local _, _, count, _, _, _, _, _, _, buyout, _, _, _, _, _, _, itemID = GetAuctionItemInfo("list", i)
            if buyout and buyout > 0 and count and count > 0 then KeepAH(itemID, buyout / count) end
        end
    elseif e == "COMMODITY_SEARCH_RESULTS_UPDATED" and C_AuctionHouse and arg then
        local r = C_AuctionHouse.GetCommoditySearchResultInfo(arg, 1)
        if r then KeepAH(arg, r.unitPrice) end
    elseif e == "ITEM_SEARCH_RESULTS_UPDATED" and C_AuctionHouse and arg then
        local r = C_AuctionHouse.GetItemSearchResultInfo(arg, 1)
        if r and r.buyoutAmount then KeepAH(arg.itemID, r.buyoutAmount) end
    end
end)

---------------------------------------------------------------------------
-- Known state: the recipe tooltip says "Already known"
---------------------------------------------------------------------------
local scanTip
local function TooltipLines(itemID)
    local out = {}
    if C_TooltipInfo and C_TooltipInfo.GetItemByID then
        local ok, data = pcall(C_TooltipInfo.GetItemByID, itemID)
        if ok and data and data.lines then
            for _, l in ipairs(data.lines) do out[#out + 1] = l.leftText end
            return out
        end
    end
    if not scanTip then
        scanTip = CreateFrame("GameTooltip", "FieldGuideScanTip", nil, "GameTooltipTemplate")
        scanTip:SetOwner(WorldFrame, "ANCHOR_NONE")
    end
    scanTip:ClearLines()
    scanTip:SetItemByID(itemID)
    for i = 1, scanTip:NumLines() do
        local fs = _G["FieldGuideScanTipTextLeft" .. i]
        local t = fs and fs:GetText()
        if t and not ns.IsSecret(t) then out[#out + 1] = t end
    end
    return out
end

-- true = known, false = not known, nil = not loaded yet
-- The client lists the recipes the character knows among its spells: IsPlayerSpell(craft spell).
-- Trusted for a profession once it answers yes for at least one of its crafts (checked again when
-- the skills change), else the profession window and the recipe tooltips are used.
function Crafts:SpellsWork(prof)
    if spellsWork[prof] ~= nil then return spellsWork[prof] end
    local ok = false
    if IsPlayerSpell and FG:Skill(prof) then
        for spell, d in pairs(ns.CRAFT_SPELLS or {}) do
            if d[1] == prof and IsPlayerSpell(spell) then ok = true break end
        end
    end
    spellsWork[prof] = ok
    return ok
end

-- Two crafts of a profession may bear the same name in the client's language: in French the Heavy (18630) and
-- the Dense Runecloth Bandage (470349) are both "Bandage épais en étoffe runique". A word tells them apart.
local NAME_MARKS = { frFR = { [470349] = "dense" } }
function Crafts.NameMark(spell)
    local marks = NAME_MARKS[GetLocale()]
    return marks and marks[spell]
end

-- Other craft of the same profession bearing the same name (its spell), or nil
local namesakes = {}    -- [prof] = { [name] = { spell, ... } }
function Crafts:Namesake(prof, spell)
    local name = spell and ns.GetSpellName(spell)
    if not name then return nil end
    local all = namesakes[prof]
    if not all then
        all = {}
        local whole = true
        for id, d in pairs(ns.CRAFT_SPELLS or {}) do
            if d[1] == prof and not (ns.CRAFT_RETIRED and ns.CRAFT_RETIRED[id]) then
                local n = ns.GetSpellName(id)
                if n then
                    all[n] = all[n] or {}
                    table.insert(all[n], id)
                else
                    whole = false
                end
            end
        end
        if whole then namesakes[prof] = all end
    end
    for _, id in ipairs(all[name] or {}) do if id ~= spell then return id end end
end

-- Note for a recipe not known whose namesake is known: "Not the ... you know: this one is made with ..."
function Crafts:NamesakeNote(r)
    if not (r and r.craft and r.spell) or self:IsKnown(r) then return nil end
    local other = self:Namesake(r.type, r.spell)
    if not other or not (IsPlayerSpell and IsPlayerSpell(other)) then return nil end
    local t = {}
    for i = 1, #(r.reagents or {}), 2 do
        t[#t + 1] = r.reagents[i + 1] .. " x " .. (ns.GetItemInfo(r.reagents[i]) or ("#" .. r.reagents[i]))
    end
    if #t == 0 then return nil end
    return ns.L["You know another recipe with the same name. This one is different, made with: %s"]:format(table.concat(t, ", "))
end

-- Known state of a craft spell: true / false, or nil when nothing can tell
function Crafts:SpellKnown(prof, spell)
    local name = ns.GetSpellName(spell)
    local set = ns.db.char.knownCrafts and ns.db.char.knownCrafts[prof]
    if (set and set["#" .. spell]) or (IsPlayerSpell and IsPlayerSpell(spell)) then return true end
    -- A name shared by two crafts does not tell which one is known: only used when the ids were not read
    if name and set and set[name] then
        local other = self:Namesake(prof, spell)
        if not other then return true end
        if not (set["#"] or self:SpellsWork(prof) or (IsPlayerSpell and IsPlayerSpell(other))) then return true end
    end
    if self:SpellsWork(prof) then return IsPlayerSpell(spell) and true or false end
    if set and next(set) then return false end
    return nil
end

-- Books raising a profession to the next rank (Expert): known once the skill cap is at least that rank's cap
local RANK_BOOKS = { [16072] = 225, [16083] = 225, [16084] = 225 }
local EXPERT_BOOKS = { cook = 16072, fa = 16084 }

function Crafts:IsKnown(r)
    if r.trainer then return self:SpellKnown(r.type, r.spell) end
    local v = knownCache[r.item]
    if v ~= nil then return v end
    -- Profession not learned: nothing is known
    local _, max = FG:Skill(r.type)
    if not max then return false end
    if RANK_BOOKS[r.item] then
        v = max >= RANK_BOOKS[r.item]
        knownCache[r.item] = v
        return v
    end
    -- The character's spells
    if r.spell and self:SpellsWork(r.type) then
        v = IsPlayerSpell(r.spell) and true or false
        knownCache[r.item] = v
        return v
    end
    -- Read in the profession window
    local name = r.spell and ns.GetSpellName(r.spell)
    local set = name and ns.db.char.knownCrafts and ns.db.char.knownCrafts[r.type]
    if set and (set["#" .. r.spell] or (set[name] and not self:Namesake(r.type, r.spell))) then knownCache[r.item] = true return true end
    -- Otherwise the recipe tooltip says "Already known"
    if not ns.GetItemInfo(r.item) then return nil end
    local lines = TooltipLines(r.item)
    if #lines == 0 then return nil end
    v = false
    for _, t in ipairs(lines) do
        if t and ITEM_SPELL_KNOWN and t:find(ITEM_SPELL_KNOWN, 1, true) then v = true break end
    end
    knownCache[r.item] = v
    return v
end

---------------------------------------------------------------------------
-- Vendors: static ones and the ones read in game, merged by name
---------------------------------------------------------------------------
-- Returns { name, map, faction, x, y, price, limited, seen, recorded } sorted: player's faction, neutral, other
-- Sellers of content not open yet on Forever: left out of the vendors (sheets, pins, levelling guide) until
-- the game shows them (a vendor window opened in game is always recorded).
-- Zul'Gurub: Rin'wosho the Trader, Zandalar Tribe recipes on Yojamba Isle (Stranglethorn Vale)
ns.CLOSED_NPCS = { [14921] = true }

function Crafts:Vendors(r, faction, guessOnly)
    local list, byName = {}, {}
    for _, v in ipairs(r.vendors or {}) do
        local e = { name = v[1], map = v[2], faction = v[3], x = v[4], y = v[5] }
        list[#list + 1] = e
        byName[v[1]] = e
    end
    -- World database: { npcID, faction, limited, point }
    local w = World(r)
    for _, v in ipairs(w and w.v or {}) do
        local name = WName("n", v[1])
        if not byName[name] and not ns.CLOSED_NPCS[v[1]] then
            local map, x, y = Point(v, 4, guessOnly)
            local e = { name = name, map = map, x = x, y = y, faction = FACTION_KEY[v[2]], limited = v[3] == 1, npc = v[1] }
            list[#list + 1] = e
            byName[name] = e
        end
    end
    -- Vendors read in game on Forever by other players (RecipeVendorsSeen.lua): new vendors, and the price
    local seenList = ns.RECIPE_VENDORS_SEEN and r.item and ns.RECIPE_VENDORS_SEEN[r.item]
    if seenList then
        local f = Crafts.Haggle()
        for i = 2, #seenList do
            local v = seenList[i]
            if not ns.CLOSED_NPCS[v[1]] then
                local e
                for _, o in ipairs(list) do if o.npc == v[1] then e = o break end end
                if not e then
                    local name = WName("n", v[1])
                    local names = ns.RECIPE_VENDOR_NAMES and ns.RECIPE_VENDOR_NAMES[v[1]]
                    if name:sub(1, 1) == "#" and names then name = (GetLocale() == "deDE" and names[2]) or names[1] end
                    e = byName[name]
                    if not e then
                        e = { name = name, map = v[3] > 0 and v[3] or nil, x = v[4], y = v[5], faction = FACTION_KEY[v[2]], npc = v[1] }
                        list[#list + 1] = e
                        byName[name] = e
                    end
                end
                if v[6] >= 0 and not e.price then e.price = math.floor(v[6] * f + 0.5) end
            end
        end
    end
    -- Read in game: same vendor by name, or at the same place (names differ between languages)
    local rec = ns.db.global.recipes[r.item]
    for name, v in pairs(rec and rec.vendors or {}) do
        local e = byName[name]
        if not e and v.map and v.x then
            for _, o in ipairs(list) do
                if o.map == v.map and o.x and math.abs(o.x - v.x) < 1 and math.abs(o.y - v.y) < 1 then e = o break end
            end
            if e then e.name = name end
        end
        if not e then
            e = { name = name }
            list[#list + 1] = e
            byName[name] = e
        end
        e.map = v.map or e.map
        e.x, e.y = v.x or e.x, v.y or e.y
        if v.faction ~= nil then e.faction = v.faction or nil end
        if v.price then e.price = math.floor(v.price * Crafts.Haggle() + 0.5) end
        e.limited, e.seen, e.recorded = v.limited, v.seen, true
    end
    local mine = UnitFactionGroup("player")
    local function rank(e) return (e.faction == mine and 0) or (not e.faction and 1) or 2 end
    -- Own faction, then neutral, then the other one; nearest first in each (unknown positions last)
    for _, e in ipairs(list) do e.d = Distance(e.map, e.x, e.y) end
    table.sort(list, function(a, b)
        if rank(a) ~= rank(b) then return rank(a) < rank(b) end
        if (a.d ~= nil) ~= (b.d ~= nil) then return a.d ~= nil end
        if a.d and b.d and a.d ~= b.d then return a.d < b.d end
        return a.name < b.name
    end)
    if faction and faction ~= "all" then
        local out = {}
        for _, e in ipairs(list) do if not e.faction or e.faction == faction then out[#out + 1] = e end end
        return out, #list - #out
    end
    return list, 0
end

-- Most recent reading at a vendor (price, stock, requirement)
function Crafts:LastReading(r)
    local rec = ns.db.global.recipes[r.item]
    local best, bestName
    for name, v in pairs(rec and rec.vendors or {}) do
        if not best or (v.seen or 0) > (best.seen or 0) then best, bestName = v, name end
    end
    return best, bestName, rec and rec.req
end

---------------------------------------------------------------------------
-- Merchant window: every recipe it sells, with the vendor's name, position, faction, price and stock
---------------------------------------------------------------------------
local MIN_SKILL_PATTERN
local function MinSkill(lines)
    if not MIN_SKILL_PATTERN and ITEM_MIN_SKILL then
        -- "Requires %s (%d)" -> "Requires (.+) %((%d+)%)"
        local p = ITEM_MIN_SKILL:gsub("([%(%)%.%-%+%[%]%^%$])", "%%%1")
        p = p:gsub("%%s", "(.+)"):gsub("%%d", "(%%d+)")
        MIN_SKILL_PATTERN = "^" .. p .. "$"
    end
    if not MIN_SKILL_PATTERN then return nil end
    for _, t in ipairs(lines) do
        local _, n = (t or ""):match(MIN_SKILL_PATTERN)
        if n then return tonumber(n) end
    end
end

local function MerchantLines(i)
    local out = {}
    if C_TooltipInfo and C_TooltipInfo.GetMerchantItem then
        local ok, data = pcall(C_TooltipInfo.GetMerchantItem, i)
        if ok and data and data.lines then
            for _, l in ipairs(data.lines) do out[#out + 1] = l.leftText end
            return out
        end
    end
    if not scanTip then TooltipLines(0) end
    scanTip:ClearLines()
    scanTip:SetMerchantItem(i)
    for n = 1, scanTip:NumLines() do
        local fs = _G["FieldGuideScanTipTextLeft" .. n]
        local t = fs and fs:GetText()
        if t and not ns.IsSecret(t) then out[#out + 1] = t end
    end
    return out
end

-- Profession of a recipe item, or nil
local function RecipeProf(itemID)
    if not itemID then return nil end
    local _, _, _, _, _, classID, subClassID = (C_Item and C_Item.GetItemInfoInstant or GetItemInfoInstant)(itemID)
    return classID == RECIPE_CLASS and SUBCLASS[subClassID] or nil
end

local function Rounded(v) return v and math.floor(v * 1000 + 0.5) / 10 end

-- Record one source of a recipe: kind "quests" or "drops", keyed by quest title or monster name
local function RecordSource(itemID, prof, kind, name, info)
    -- Names the game hides from addons (secret strings) cannot be table keys: nothing recorded then
    if not name or ns.IsSecret(name) then return end
    local rec = ns.db.global.recipes[itemID]
    if not rec then
        rec = { prof = prof, vendors = {} }
        ns.db.global.recipes[itemID] = rec
    end
    rec[kind] = rec[kind] or {}
    -- Position taken when the loot was seen (a record delayed until after combat keeps it)
    if not info.map then
        local mapID, x, y = ns.PlayerMapPosition()
        info.map, info.x, info.y = mapID, Rounded(x), Rounded(y)
    end
    info.seen = time()
    rec[kind][name] = info
    local r = Entry(itemID, prof)
    UpdateZones(r)
    if ns.Window.frame and ns.Window.frame:IsShown() then ns.Window:Refresh(true) end
end

-- Quest window: recipes among the rewards (given or to choose)
function Crafts:ScanQuest()
    if not GetQuestItemLink then return end
    local title = GetTitleText and GetTitleText()
    if not title or ns.IsSecret(title) or title == "" then return end
    local npc = UnitName("npc")
    if npc and ns.IsSecret(npc) then npc = nil end
    for _, kind in ipairs({ "reward", "choice" }) do
        local n = kind == "reward" and (GetNumQuestRewards and GetNumQuestRewards() or 0) or (GetNumQuestChoices and GetNumQuestChoices() or 0)
        for i = 1, n do
            local link = GetQuestItemLink(kind, i)
            local id = link and tonumber(link:match("item:(%d+)"))
            local prof = RecipeProf(id)
            if prof then
                local fac = UnitFactionGroup("npc")
                RecordSource(id, prof, "quests", title, { npc = npc, faction = (fac == "Alliance" or fac == "Horde") and fac or false })
            end
        end
    end
end

-- Monster name hidden by the game (secret string, in combat): its NPC ID from its GUID when readable, named
-- from the bundled data; else the record waits for the end of the fight, the corpse still targeted
local pendingLoot = {}
local function NpcFromGUID(unit)
    local guid = UnitGUID and UnitGUID(unit)
    if not guid or ns.IsSecret(guid) then return nil end
    local id = tonumber(select(6, strsplit("-", guid)) or "")
    local name = id and ns.WORLD_NAMES and ns.WORLD_NAMES.n and ns.WORLD_NAMES.n[id]
    return name, guid
end

local regen = CreateFrame("Frame")
regen:RegisterEvent("PLAYER_REGEN_ENABLED")
regen:SetScript("OnEvent", function()
    if #pendingLoot == 0 then return end
    local name = UnitExists("target") and UnitIsDead("target") and UnitName("target")
    local guid = UnitGUID and UnitGUID("target")
    for _, p in ipairs(pendingLoot) do
        -- Same corpse still targeted (GUID when readable), its name now readable
        local same = not p.guid or (guid and not ns.IsSecret(guid) and guid == p.guid)
        if name and not ns.IsSecret(name) and same then RecordSource(p.item, p.prof, "drops", name, p.info) end
    end
    wipe(pendingLoot)
end)

-- Loot window: recipes looted from a monster (its name) or an object (chest...)
function Crafts:ScanLoot()
    if not (GetNumLootItems and GetLootSlotLink) then return end
    for i = 1, GetNumLootItems() do
        local link = GetLootSlotLink(i)
        local id = link and tonumber(link:match("item:(%d+)"))
        local prof = RecipeProf(id)
        if prof then
            local mob = UnitExists("target") and UnitIsDead("target") and UnitName("target")
            if mob and ns.IsSecret(mob) then
                local known, guid = NpcFromGUID("target")
                if known then
                    mob = known
                else
                    local mapID, x, y = ns.PlayerMapPosition()
                    pendingLoot[#pendingLoot + 1] = { item = id, prof = prof, guid = guid,
                        info = { object = false, map = mapID, x = Rounded(x), y = Rounded(y) } }
                    mob = nil
                end
            end
            if mob ~= nil then RecordSource(id, prof, "drops", mob or L["Chest or object"], { object = not mob }) end
        end
    end
end

-- Kinds of source of a recipe: catalogue, plus what was recorded in game (vendors, quests, drops)
function Crafts:SourceKinds(r)
    local kinds = r.sources or ""
    local rec = ns.db.global.recipes[r.item]
    local function add(k) if not kinds:find(k, 1, true) then kinds = kinds .. k end end
    if #(r.vendors or {}) > 0 or (rec and next(rec.vendors or {})) then add("V") end
    if rec and next(rec.quests or {}) then add("Q") end
    if r.drop or (rec and next(rec.drops or {})) then add("D") end
    if r.object then add("C") end
    local seenList = ns.RECIPE_VENDORS_SEEN and r.item and ns.RECIPE_VENDORS_SEEN[r.item]
    for i = 2, #(seenList or {}) do
        if not ns.CLOSED_NPCS[seenList[i][1]] then add("V") break end
    end
    local w = World(r)
    if w then
        for _, v in ipairs(w.v or {}) do
            if not ns.CLOSED_NPCS[v[1]] then add("V") break end
        end
        if w.q then add("Q") end
        if w.dn then add("D") end
        if w.o then add("C") end
    end
    return kinds
end

-- Recorded quests or drops of a recipe: { { name, info }, ... }
-- Quests or drops of a recipe, world database and recorded in game: { { name, info }, ... }
-- info: npc, map, x, y, faction, minLevel (quests); chance, lo, hi, object (drops)
function Crafts:Recorded(r, kind)
    local out = {}
    local w = World(r)
    local function near(info)
        for _, o in ipairs(out) do
            local i = o[2]
            if i.map == info.map and i.x and info.x and math.abs(i.x - info.x) < 1 and math.abs(i.y - info.y) < 1 then return true end
        end
    end
    if kind == "quests" then
        -- { questID, min level, giver npcID, faction, point }
        for _, q in ipairs(w and w.q or {}) do
            local map, x, y = Point(q, 5)
            out[#out + 1] = { QuestTitle(q[1], WName("q", q[1])), { npc = q[3] > 0 and WName("n", q[3]) or nil, map = map > 0 and map or nil,
                x = map > 0 and x or nil, y = map > 0 and y or nil, faction = FACTION_KEY[q[4]] or false, minLevel = q[2] } }
        end
    else
        -- { chance, npcID, min level, max level, point }, chests { objectID, point }
        for _, d in ipairs(w and w.d or {}) do
            local map, x, y = Point(d, 5)
            out[#out + 1] = { WName("n", d[2]), { map = map, x = x, y = y, chance = d[1], lo = d[3], hi = d[4], dungeon = d[11] } }
        end
        for _, o in ipairs(w and w.o or {}) do
            local map, x, y = Point(o, 2)
            out[#out + 1] = { WName("o", o[1]), { map = map, x = x, y = y, object = true } }
        end
    end
    local rec = ns.db.global.recipes[r.item]
    local names = {}
    for _, o in ipairs(out) do names[o[1]] = true end
    for name, info in pairs(rec and rec[kind] or {}) do
        if not names[name] and not near(info) then out[#out + 1] = { name, info } end
    end
    return out
end

-- Price and stock of a merchant slot (GetMerchantItemInfo moved to C_MerchantFrame on recent clients)
local function MerchantPrice(i)
    if C_MerchantFrame and C_MerchantFrame.GetItemInfo then
        local info = C_MerchantFrame.GetItemInfo(i)
        if info then return info.price, info.numAvailable, info.stackCount end
    end
    if GetMerchantItemInfo then
        local _, _, price, quantity, numAvailable = GetMerchantItemInfo(i)
        return price, numAvailable, quantity
    end
end

function Crafts:ScanMerchant()
    if ns.Guide then ns.Guide:Invalidate() end
    if not (GetMerchantNumItems and GetMerchantItemLink) then return end
    local npc = UnitName("npc")
    if not npc or ns.IsSecret(npc) then return end
    local mapID, x, y = ns.PlayerMapPosition()
    local faction = UnitFactionGroup("npc")
    if faction ~= "Alliance" and faction ~= "Horde" then faction = false end
    local found, newOnes = 0, 0
    for i = 1, GetMerchantNumItems() do
        local link = GetMerchantItemLink(i)
        local itemID = link and tonumber(link:match("item:(%d+)"))
        if itemID then
            local _, _, _, _, _, classID, subClassID = (C_Item and C_Item.GetItemInfoInstant or GetItemInfoInstant)(itemID)
            local prof = classID == RECIPE_CLASS and SUBCLASS[subClassID]
            if prof then
                local price, numAvailable = MerchantPrice(i)
                local rec = ns.db.global.recipes[itemID]
                if not rec then
                    rec = { prof = prof, vendors = {} }
                    ns.db.global.recipes[itemID] = rec
                    newOnes = newOnes + 1
                end
                rec.prof = prof
                rec.req = MinSkill(MerchantLines(i)) or rec.req
                rec.vendors[npc] = {
                    map = mapID, x = x and math.floor(x * 1000 + 0.5) / 10, y = y and math.floor(y * 1000 + 0.5) / 10,
                    faction = faction, price = price and not ns.IsSecret(price) and BasePrice(price) or nil, limited = numAvailable and numAvailable >= 0 or false, seen = time(),
                }
                local r = Entry(itemID, prof)
                if rec.req then r.req = rec.req end
                UpdateZones(r)
                found = found + 1
            elseif (ns.CRAFT_REAGENT_VENDORS and ns.CRAFT_REAGENT_VENDORS[itemID]) or Crafts.IsReagent(itemID) then
                -- Reagent sold here: its unit price, for the levelling guide
                local price, _, quantity = MerchantPrice(i)
                if price and price > 0 and not ns.IsSecret(price) then
                    ns.db.global.vendorPrices = ns.db.global.vendorPrices or {}
                    ns.db.global.vendorPrices[itemID] = BasePrice(price) / math.max(1, quantity or 1)
                end
            end
        end
    end
    if found > 0 then
        if newOnes > 0 then FG:Print(L["%d recipes noted at %s."]:format(newOnes, npc)) end
        if ns.Window.frame and ns.Window.frame:IsShown() then ns.Window:Refresh(true) end
    end
end

---------------------------------------------------------------------------
-- Profession windows: which reagent goes into which product (herb, ore, leather, fish -> recipes)
---------------------------------------------------------------------------
local function ItemID(link) return link and tonumber(link:match("item:(%d+)")) end

local function Note(prof, product, reagentLink)
    local id = ItemID(reagentLink)
    if not (prof and product and id) then return end
    local all = ns.db.global.reagents
    all[id] = all[id] or {}
    all[id][prof] = all[id][prof] or {}
    all[id][prof][product] = true
end

-- Recipes the character knows, by name, read from the profession window
local function KnownSet(prof)
    local all = ns.db.char.knownCrafts
    if type(all) ~= "table" then all = {} ns.db.char.knownCrafts = all end
    all[prof] = all[prof] or {}
    return all[prof]
end

local function Known(prof, name)
    if prof and name then KnownSet(prof)[name] = true end
end

local function ProfFromName(name)
    return ns.NameToProf(name, ns.CRAFTS)
end

function Crafts:ScanTradeSkill()
    if ns.Guide then ns.Guide:Invalidate() end
    self:ScanTradeSkillLists()
    wipe(knownCache)
    if ns.Window.frame and ns.Window.frame:IsShown() then ns.Window:Refresh(true) end
end

-- Skill points one craft of a recipe gives while orange, as the profession window shows it
local function KeepSkillUps(spell, ups)
    if ns.IsSecret(ups) or ups < 1 then return end
    ns.db.global.skillUps = ns.db.global.skillUps or {}
    ns.db.global.skillUps[spell] = ups > 1 and ups or nil
end

function Crafts:ScanTradeSkillLists()
    -- Classic API
    if GetNumTradeSkills and GetTradeSkillLine then
        local prof = ProfFromName((GetTradeSkillLine()))
        if not prof then return end
        for i = 1, GetNumTradeSkills() do
            local name, kind, _, _, _, ups = GetTradeSkillInfo(i)
            if name and kind ~= "header" then
                Known(prof, name)
                -- Points one craft gives while orange (levelling guide)
                if kind == "optimal" and type(ups) == "number" and not ns.IsSecret(ups) and GetTradeSkillRecipeLink then
                    local link = GetTradeSkillRecipeLink(i)
                    local spell = link and not ns.IsSecret(link) and tonumber(link:match("enchant:(%d+)"))
                    if spell then KeepSkillUps(spell, ups) end
                end
                for j = 1, (GetTradeSkillNumReagents(i) or 0) do Note(prof, name, GetTradeSkillReagentItemLink(i, j)) end
            end
        end
        return
    end
    -- Modern API
    if C_TradeSkillUI and C_TradeSkillUI.GetAllRecipeIDs and C_TradeSkillUI.GetBaseProfessionInfo then
        local info = C_TradeSkillUI.GetBaseProfessionInfo()
        local prof = info and ProfFromName(info.professionName)
        if not prof then return end
        local added
        for _, id in ipairs(C_TradeSkillUI.GetAllRecipeIDs() or {}) do
            -- Recipes of the game's list missing from FieldGuide's: kept, and given an entry
            if ns.CRAFT_SPELLS and ns.CRAFT_SPELLS[id] and not Crafts.EntryForSpell(id) then
                ns.db.global.seenCrafts = ns.db.global.seenCrafts or {}
                ns.db.global.seenCrafts[id] = prof
                if self:SpellEntry(id, prof) then added = true end
            end
            local ri = C_TradeSkillUI.GetRecipeInfo(id)
            local schem = C_TradeSkillUI.GetRecipeSchematic and C_TradeSkillUI.GetRecipeSchematic(id, false)
            if ri and ri.learned then
                Known(prof, ri.name)
                Known(prof, "#")            -- ids read: they come before the names
                Known(prof, "#" .. id)
            end
            if ri and ri.relativeDifficulty == 0 and type(ri.numSkillUps) == "number" then KeepSkillUps(id, ri.numSkillUps) end
            if ri and ri.learned and schem then
                for _, slot in ipairs(schem.reagentSlotSchematics or {}) do
                    local rg = slot.reagents and slot.reagents[1]
                    if rg and rg.itemID then Note(prof, ri.name, "item:" .. rg.itemID) end
                end
            end
        end
    end
end

-- Enchanting uses the craft window on older clients
function Crafts:ScanCraft()
    if ns.Guide then ns.Guide:Invalidate() end
    if not (GetNumCrafts and GetCraftDisplaySkillLine) then return end
    wipe(knownCache)
    C_Timer.After(0, function() if ns.Window.frame and ns.Window.frame:IsShown() then ns.Window:Refresh(true) end end)
    local prof = ProfFromName((GetCraftDisplaySkillLine()))
    if not prof then return end
    for i = 1, GetNumCrafts() do
        local name, _, kind = GetCraftInfo(i)
        if name and kind ~= "header" then
            Known(prof, name)
            for j = 1, (GetCraftNumReagents(i) or 0) do Note(prof, name, GetCraftReagentItemLink(i, j)) end
        end
    end
end

-- Recipes of the player's crafting professions that use this item: { { prof, product, craft spell or nil }, ... }
-- (recipe catalogue, plus what was read from the profession windows)
function Crafts:UsedIn(itemID)
    local out, seen = {}, {}
    local function add(prof, product, spell)
        if not product or not FG:Skill(prof) then return end
        local k = prof .. "\001" .. product
        if seen[k] then
            if spell and not seen[k][3] then seen[k][3] = spell end
            return
        end
        seen[k] = { prof, product, spell }
        out[#out + 1] = seen[k]
    end
    -- Products: craft spell (catalogue), "i<itemID>" (crafted item) or { locale = name } (API)
    local locale = GetLocale()
    for prof, products in pairs(usedStatic[itemID] or {}) do
        for p in pairs(products) do
            local name, spell
            if type(p) == "number" then
                name, spell = ns.GetSpellName(p), p
            elseif type(p) == "string" then
                local id = tonumber(p:sub(2))
                local m = MadeBy(id)
                spell = m and m.spell
                name = ns.GetItemInfo(id)
                if not name and C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(id) end
            else
                name = p[locale] or p.enUS
            end
            add(prof, name, spell)
        end
    end
    for prof, products in pairs(ns.db.global.reagents[itemID] or {}) do
        for product in pairs(products) do add(prof, product) end
    end
    table.sort(out, function(a, b) if a[1] ~= b[1] then return a[1] < b[1] end return a[2] < b[2] end)
    return out
end

-- Skill-up colours of a craft: { orange, yellow, green, grey }, from the game data. The game leaves the
-- orange start at 1 on many crafts: the recipe's own requirement is used instead.
function Crafts.Levels(spell, req, trainer)
    local d = spell and ns.CRAFT_SPELLS and ns.CRAFT_SPELLS[spell]
    if not d then return nil end
    local orange, yellow, grey = d[2], d[3], d[4]
    -- Requirement read at a trainer comes first (the game's own value)
    local read = ns.db and ns.db.global.trainerReqs and ns.db.global.trainerReqs[spell]
    if orange <= 1 and read then orange = math.max(1, read) end
    if orange <= 1 and (req or 0) > 1 then orange = req end
    -- Then the skill where players first saw it orange in game (CraftsObserved.lua): never earlier than seen
    local seen = ns.CRAFT_OBSERVED and ns.CRAFT_OBSERVED[spell]
    if orange <= 1 and seen and seen[1] > 1 then orange = seen[1] end
    -- Orange start still unknown (left at 1 by the game): kept for an apprentice recipe of a trainer
    -- (requirement 1, yellow at 60 at most: Linen Bandage...); else only plausible at the very start
    local starter = ns.CRAFT_STARTERS and ns.CRAFT_STARTERS[spell]
    if orange <= 1 and yellow > 25 and not (read or starter or (trainer and req == 1 and yellow <= 60)) then return nil end
    if orange > yellow then orange = yellow end
    -- Green start: seen in game when known, else halfway between yellow and grey
    local green = math.floor((yellow + grey) / 2)
    if seen and seen[2] > yellow and seen[2] < grey then green = seen[2] end
    return { orange, yellow, green, grey }
end

-- Colour of a craft at a skill: red (cannot learn yet), orange (point every time), yellow, green, grey
function Crafts.Difficulty(levels, rank)
    if not levels or not rank then return nil end
    if rank < levels[1] then return "red" end
    if rank < levels[2] then return "orange" end
    if rank < levels[3] then return "yellow" end
    if rank < levels[4] then return "green" end
    return "grey"
end

-- Chance that one craft gives a skill point, following the colour the game shows: 1 while orange; through
-- yellow, from 1 down to 1/2 where green starts; through green, from 1/2 down to 0 at grey. With green halfway
-- between yellow and grey this is the usual players' estimate (grey - skill) / (grey - yellow); with a green
-- start seen in game, a green recipe never counts as more likely than 1/2. nil while it cannot be learned yet.
function Crafts.Chance(levels, rank)
    if not levels or not rank or rank < levels[1] then return nil end
    local yellow, grey = levels[2], levels[4]
    if rank < yellow then return 1 end
    if rank >= grey or grey <= yellow then return 0 end
    local green = math.max(yellow, math.min(grey, levels[3] or math.floor((yellow + grey) / 2)))
    if rank < green then return 1 - 0.5 * (rank - yellow) / (green - yellow) end
    return 0.5 * (grey - rank) / (grey - green)
end

-- Artisan rank (skill 225): where to train it. { name, mapID, x, y, kind } per faction, Neutral for both.
-- kind: "quest" (the rank is the reward of a quest), "inside" (the trainer is inside Uldaman)
local ARTISAN = {
    alch = { Horde = { "Rogvar", 1435, 48.5, 55.8 }, Alliance = { "Kylanna Windwhisper", 1444, 32.6, 43.7 },
             Neutral = { "Master Mycologist Shurome", 1448, 51.4, 82.0 } },
    tail = { Horde = { "Daryl Stack", 1424, 63.6, 20.8 }, Alliance = { "Timothy Worthington", 1445, 66.2, 51.6 } },
    lw = { Horde = { "Hahrana Ironhide", 1444, 74.4, 43.0 }, Alliance = { "Drakk Stonehand", 1425, 13.4, 43.4 } },
    bs = { Neutral = { "Brikk Keencraft", 1434, 29.0, 75.4 } },
    eng = { Neutral = { "Buzzek Bracketswing", 1446, 52.2, 27.6 } },
    ench = { Neutral = { "Annora", 1418, 66.0, 43.0, "inside" } },
    cook = { Neutral = { "Dirge Quikcleave", 1446, 52.6, 28.1, "quest" } },
    fa = { Horde = { "Doctor Gregory Victor", 1417, 73.4, 36.8, "quest" }, Alliance = { "Doctor Gustaf VanHowzen", 1445, 67.8, 49.0, "quest" } },
}

-- Specializations (Armorsmith, Weaponsmith and its masters, Goblin or Gnomish Engineer, Dragonscale, Elemental
-- or Tribal Leatherworking): the ones the player can take now. nil when none (skill too low, already chosen,
-- profession without specialization). { { spell, name, quest, npc, map, x, y, level, skill, d }, ... }, nearest first
local function KnowsSpell(spell)
    if IsPlayerSpell then return IsPlayerSpell(spell) end
    return IsSpellKnown and IsSpellKnown(spell) or false
end
function Crafts:Specializations(prof)
    local list = ns.CRAFT_SPECS and ns.CRAFT_SPECS[prof]
    local rank = FG:Skill(prof)
    if not (list and rank) then return nil end
    local faction = UnitFactionGroup("player")
    local fac = faction == "Alliance" and "A" or faction == "Horde" and "H" or ""
    local _, class = UnitClass("player")
    -- A specialization already learned closes its tier (the masters stay open to Weaponsmiths)
    local chosen = {}
    for _, t in ipairs(list) do
        if KnowsSpell(t[1]) then chosen[t[8]] = true end
    end
    local out, seen = {}, {}
    for _, t in ipairs(list) do
        local need = t[8]
        local open = not chosen[need] and (need == 0 or KnowsSpell(need))
        local classOK = t[7] == "" or (class and (("," .. t[7] .. ","):find("," .. class .. ",", 1, true)))
        if open and classOK and rank >= t[2] and (t[6] == "" or t[6] == fac) and not seen[t[1]] then
            seen[t[1]] = true
            local mapID, x, y = Point(t, 9)
            out[#out + 1] = { spell = t[1], name = ns.GetSpellName(t[1]) or ("#" .. t[1]), quest = WName("q", t[4]), questID = t[4],
                npc = WName("n", t[5]), map = mapID, x = x, y = y, level = t[3], skill = t[2], d = Distance(mapID, x, y) or math.huge }
        end
    end
    if #out == 0 then return nil end
    table.sort(out, function(a, b) return a.d < b.d end)
    return out
end

-- Next skill rank when the cap is (almost) reached: text and { name, mapID, x, y } for a map pin
-- (force: also further from the cap, when the next recipe is beyond it)
-- atCap: the rank ending at this cap instead of the current one (levelling guide, ranks further on the route)
function Crafts:TrainerStep(prof, force, atCap)
    if ns.CLASS_SKILL[prof] then return nil end
    local rank, max = FG:Skill(prof)
    if atCap then max, force = atCap, true end
    if not rank or max >= ns.MaxCap or (rank < max - 10 and not force) then return nil end
    if max == 225 then
        local t = ARTISAN[prof]
        local who = t and (t[UnitFactionGroup("player") or "Horde"] or t.Neutral)
        if who then
            local key = who[5] == "quest" and "ARTISAN_QUEST" or who[5] == "inside" and "ARTISAN_INSIDE" or "ARTISAN_TRAINER"
            return L[key]:format(who[1], ns.ZoneName(who[2])), { who[1], who[2], who[3], who[4] }
        end
    end
    -- Cooking and First Aid: Expert comes from a book (Forever), pin on its nearest vendor of the faction
    local book = max == 150 and EXPERT_BOOKS[prof]
    if book then
        local r = entries[book]
        local v = r and self:Vendors(r, UnitFactionGroup("player"))[1]
        local name = ns.GetItemInfo(book) or (r and r.name) or ("#" .. book)
        if v and v.map then
            return L["TRAINER_BOOK_150"]:format(name, v.name, ns.ZoneName(v.map)), { v.name, v.map, v.x, v.y }
        end
    end
    -- Trainer ranks: the nearest trainer of the faction teaching this profession at that level (map pin)
    local text = rawget(L, "TRAINER_" .. max)
    if text and (not EXPERT_BOOKS[prof] or max ~= 150) then
        local mine = UnitFactionGroup("player") == "Horde" and "H" or "A"
        -- Trainers teaching crafts above the current cap can train the next rank
        for _, t in ipairs(self:Trainers({ type = prof, req = max + 5 })) do
            if t.map and (t.faction == "" or t.faction == mine) then return text, { t.name, t.map, t.x, t.y } end
        end
    end
    return text
end

-- Next recipe to learn: one that is orange at the current skill (a point every time), the one staying
-- orange the longest; else a yellow one; else the next one that turns orange above the skill.
-- Trainer recipes and vendor recipes are compared. Returns a recipe entry, or
-- { trainer = true, spell, req, name, levels } for a trainer recipe.
function Crafts:NextRecipe(prof)
    self:Preload(prof)
    local rank, max = FG:Skill(prof)
    rank, max = rank or 0, max or 0
    local mine = UnitFactionGroup("player")
    local best, bestScore
    local function consider(cand, levels, req, extra)
        local score
        if levels then
            local diff = Crafts.Difficulty(levels, rank)
            if diff == "orange" then
                score = 100 - (levels[2] - rank)
            elseif diff == "yellow" then
                score = 300 + (rank - levels[2])
            elseif diff == "red" then
                -- Beyond the current cap: only when nothing else is left (the next rank comes first)
                score = (levels[1] <= max and 600 or 2000) + (levels[1] - rank)
            end
        else
            -- No game colours: the requirement closest to the skill (below it first), beyond the cap last
            score = req <= rank and (rank - req < 40 and 800 + rank - req) or (req > rank and (req <= max and 900 or 2000) + req - rank) or nil
        end
        if score then
            score = score + (extra or 0)
            if not bestScore or score < bestScore then best, bestScore = cand, score end
        end
    end
    -- Trainer recipes not known yet (character's spells, or the profession window once opened)
    for _, t in ipairs(trainerCrafts[prof] or {}) do
        local name = ns.GetSpellName(t.spell)
        if name and self:SpellKnown(prof, t.spell) == false then
            consider(t.entry or { trainer = true, spell = t.spell, req = t.req, name = name, type = prof, levels = t.levels }, t.levels, t.req, 0.1)
        end
    end
    -- Vendor recipes: a vendor of this faction (or one not recorded yet), not sold only to the other faction
    for _, r in pairs(entries) do
        if r.type == prof and r.group == "rvendor" and self:IsKnown(r) == false then
            local located = #self:Vendors(r, mine) > 0
            if located or #self:Vendors(r) == 0 then consider(r, r.levels, r.req or 0, located and 0 or 0.5) end
        end
    end
    if best then best.beyondCap = ((best.levels and best.levels[1]) or best.req or 0) > max or nil end
    return best
end

-- True once the profession window was read (known trainer recipes available)
function Crafts:WindowRead(prof)
    if self:SpellsWork(prof) then return true end
    local set = ns.db.char.knownCrafts and ns.db.char.knownCrafts[prof]
    return set and next(set) ~= nil
end

-- All the recipes of a profession FieldGuide lists (recipe items, trainer recipes, crafts seen in game) and
-- how many the character knows. One craft taught by several items counts once.
function Crafts:Count(prof)
    local n, known, seen = 0, 0, {}
    local function add(r)
        if r.type ~= prof then return end
        local k = r.spell or r.key
        if seen[k] then return end
        seen[k] = true
        n = n + 1
        if self:IsKnown(r) then known = known + 1 end
    end
    for _, r in pairs(entries) do add(r) end
    for _, r in pairs(trainerEntries) do add(r) end
    return n, known
end
