-- FieldGuide - links from the game's profession window (Blizzard_Professions) to FieldGuide entries.
-- A plain left click on the crafted item icon opens the recipe; on a reagent icon, where the reagent comes from.
-- The game only uses modified clicks on these buttons (Shift: chat link), so plain clicks are free.
local _, ns = ...
local L = ns.L

local hooked = {} -- [button] = true for the buttons whose tooltip gets the hint

local function CurrentProf()
    if not (C_TradeSkillUI and C_TradeSkillUI.GetBaseProfessionInfo) then return nil end
    local info = C_TradeSkillUI.GetBaseProfessionInfo()
    return info and ns.NameToProf(info.professionName, ns.CRAFTS)
end

-- Plain left click only, once per click (hooks may pile up on pooled buttons the game did not reset)
local lastClick
local function Plain(buttonName)
    if buttonName and buttonName ~= "LeftButton" then return false end
    if IsShiftKeyDown() or IsControlKeyDown() or IsAltKeyDown() then return false end
    local now = GetTime()
    if lastClick == now then return false end
    lastClick = now
    return true
end

-- The recipe of a craft spell; else its profession tab
local function OpenRecipe(recipeID)
    local C = ns.Crafts
    local r = C.EntryForSpell(recipeID)
    if r then return ns.Window:ShowEntry(r) end
    ns.Window:ShowEntry(nil, C.SpellProf(recipeID) or CurrentProf())
end

-- Where a reagent comes from: gathered, smelted, crafted; else the recipe that uses it (vendors, drops)
local function OpenReagent(itemID, recipeID)
    local C = ns.Crafts
    local r = C.GatherResource(itemID)
    if not r then
        local made = C.MadeBy(itemID)
        if made and made.smelt then
            r = C.SmeltOre(itemID)
        elseif made then
            r = made.recipe or C.EntryForSpell(made.spell)
            if not r then return ns.Window:ShowEntry(nil, made.prof) end
        end
    end
    if r then return ns.Window:ShowEntry(r) end
    OpenRecipe(recipeID)
end

local function ReagentItem(slot)
    local schematic = slot and slot.GetReagentSlotSchematic and slot:GetReagentSlotSchematic()
    local reagent = schematic and schematic.reagents and schematic.reagents[1]
    return reagent and reagent.itemID
end

local function RecipeID(form)
    local info = form.GetRecipeInfo and form:GetRecipeInfo()
    return info and info.recipeID
end

local function Say(text)
    if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(ns.BHEX.accent .. "FieldGuide|r  " .. text) end
end

-- Object the recipe must be made next to: map pin on the nearest known one, else the recipe of the item placing it
local function OpenFocus(recipeID)
    local C = ns.Crafts
    local f, name = C.Focus(recipeID)
    if not f then return end
    local mapID, x, y = C:NearestFocus(f)
    if mapID then
        local placed = ns.PlacePin(mapID, x, y, name, L["Required object"])
        local where = name .. " - " .. ns.ZoneName(mapID) .. (" (%.1f, %.1f)"):format(x, y)
        Say(placed and L["Map pin placed: %s. Open the map to see it."]:format(where) or where)
        return
    end
    local entry = C.FocusEntry(f)
    if entry then return ns.Window:ShowEntry(entry) end
    Say(name .. ns.COLON .. L["No known place yet."])
end

-- Clickable band over the "Requires: ..." line of the game's form
local focusButton
local function FocusButton(form)
    if focusButton or not form.RequiredTools then return focusButton end
    local b = CreateFrame("Button", nil, form)
    b:SetAllPoints(form.RequiredTools)
    b:SetFrameLevel(form:GetFrameLevel() + 10)
    b:RegisterForClicks("LeftButtonUp")
    b:SetScript("OnClick", function(_, buttonName)
        if Plain(buttonName) and b.recipeID then OpenFocus(b.recipeID) end
    end)
    b:SetScript("OnEnter", function()
        local f, name = ns.Crafts.Focus(b.recipeID)
        if not f then return end
        GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
        GameTooltip:AddLine(name, 1, 1, 1)
        local mapID, x, y, n = ns.Crafts:NearestFocus(f)
        if mapID then
            GameTooltip:AddLine(ns.ZoneName(mapID) .. (" (%.1f, %.1f)"):format(x, y), 0.7, 0.7, 0.7)
            if n > 1 then GameTooltip:AddLine(L["%d known places"]:format(n), 0.7, 0.7, 0.7) end
            GameTooltip:AddLine(L["Click to place a map pin."], ns.BACCENT[1], ns.BACCENT[2], ns.BACCENT[3])
        elseif ns.Crafts.FocusEntry(f) then
            GameTooltip:AddLine(L["Object you can place yourself"], 0.7, 0.7, 0.7)
            GameTooltip:AddLine(L["Click: open in FieldGuide"], ns.BACCENT[1], ns.BACCENT[2], ns.BACCENT[3])
        else
            GameTooltip:AddLine(L["No known place yet."], 0.7, 0.7, 0.7)
        end
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    focusButton = b
    return b
end

-- The game sets the click scripts again on every recipe shown: hook them each time
local function OnInit(form)
    local fb = FocusButton(form)
    if fb then
        local id = RecipeID(form)
        fb.recipeID = id
        fb:SetShown(id and ns.Crafts.Focus(id) and form.RequiredTools:IsShown() and true or false)
    end
    local icon = form.OutputIcon
    if icon then
        hooked[icon] = true
        icon:HookScript("OnClick", function(_, buttonName)
            if not Plain(buttonName) then return end
            local id = RecipeID(form)
            if id then OpenRecipe(id) end
        end)
    end
    local basic = Enum and Enum.CraftingReagentType and Enum.CraftingReagentType.Basic or 1
    local slots = form.GetSlotsByReagentType and form:GetSlotsByReagentType(basic)
    for _, slot in ipairs(slots or {}) do
        local button = slot.Button
        if button then
            hooked[button] = true
            button:HookScript("OnClick", function(_, buttonName)
                if not Plain(buttonName) then return end
                local item = ReagentItem(slot)
                if item then OpenReagent(item, RecipeID(form)) end
            end)
        end
    end
end

-- Hint line in the tooltips of these buttons
local function AddHint(tip)
    local owner = tip:GetOwner()
    if not (owner and hooked[owner] and owner:IsVisible()) then return end
    tip:AddLine(L["Click: open in FieldGuide"], ns.BACCENT[1], ns.BACCENT[2], ns.BACCENT[3])
    tip:Show()
end

local done
local function Hook()
    local frame = ProfessionsFrame
    local form = frame and frame.CraftingPage and frame.CraftingPage.SchematicForm
    if done or not (form and form.Init) then return end
    done = true
    hooksecurefunc(form, "Init", OnInit)
    for _, method in ipairs({ "SetRecipeResultItem", "SetRecipeReagentItem" }) do
        if GameTooltip[method] then hooksecurefunc(GameTooltip, method, AddHint) end
    end
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function(_, event, name)
    if event == "PLAYER_LOGIN" or name == "Blizzard_Professions" then Hook() end
    if done then f:UnregisterAllEvents() end
end)
