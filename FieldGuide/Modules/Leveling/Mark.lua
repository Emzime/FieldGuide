-- Marker on the creature of the current step (the one who gives or takes the quest). SetRaidTarget is protected for
-- addons, so the raid icon is drawn by FieldGuide itself: above the creature's name plate, and in its tooltip.
-- Nothing is sent to the game or to the group. The option allowing.
local ns = select(2, ...).Leveling.module
local L = ns.L

local Mark = {}
ns.Mark = Mark

local ICON = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_%d"
local marks = {}            -- name plate frame -> icon texture drawn on it

-- Creature id of a unit ("Creature-0-xxxx-xxxx-xxxx-<id>-xxxx"), nil for players and pets
local function NpcId(unit)
    local guid = unit and UnitGUID(unit)
    if not guid or (ns.core.IsSecret and ns.core.IsSecret(guid)) then return nil end
    local kind, _, _, _, _, id = strsplit("-", guid)
    if kind ~= "Creature" then return nil end
    return tonumber(id)
end

-- Creature of the current step: who gives the quest, or who takes it back
function Mark.Wanted()
    local G = ns.Guide
    if not G or not G.plan or ns.Opt().markNpc == false then return nil end
    local s = G.Step()
    if not s or (s.kind ~= "accept" and s.kind ~= "turnin") then return nil end
    local p = s.place
    if not p or p.kind == "o" then return nil end
    return p.id
end

local function Texture() return ICON:format(ns.Opt().markIcon or 1) end

-- Name plate of a unit, when the game lets addons touch it (not the forbidden ones)
local function Plate(unit)
    if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return nil end
    local ok, plate = pcall(C_NamePlate.GetNamePlateForUnit, unit)
    if ok and plate and not (plate.IsForbidden and plate:IsForbidden()) then return plate end
    return nil
end

local function Clear(plate)
    local t = plate and marks[plate]
    if t then t:Hide() end
end

-- Icon above a name plate when its creature is the one of the step, otherwise none
function Mark.Check(unit)
    local plate = Plate(unit)
    if not plate then return end
    local want = Mark.Wanted()
    if not want or UnitIsPlayer(unit) or NpcId(unit) ~= want then Clear(plate) return end
    local t = marks[plate]
    if not t then
        t = plate:CreateTexture(nil, "OVERLAY")
        t:SetSize(26, 26)
        t:SetPoint("BOTTOM", plate, "TOP", 0, 2)
        marks[plate] = t
    end
    t:SetTexture(Texture())
    t:Show()
end

-- A new step, or an option changed: look again at the plates shown
function Mark.Refresh()
    for plate in pairs(marks) do Clear(plate) end
    if not Mark.Wanted() or not (C_NamePlate and C_NamePlate.GetNamePlates) then return end
    for _, plate in ipairs(C_NamePlate.GetNamePlates() or {}) do
        if plate.namePlateUnitToken then Mark.Check(plate.namePlateUnitToken) end
    end
end

-- Line in the tooltip of the creature of the step
local function OnUnitTip(tip)
    if tip ~= GameTooltip then return end
    local want = Mark.Wanted()
    if not want then return end
    local _, unit = tip:GetUnit()
    if not unit and UnitExists("mouseover") then unit = "mouseover" end
    if unit and NpcId(unit) == want then
        tip:AddLine("|T" .. Texture() .. ":14|t " .. L["Step of the guide"], 1, 0.82, 0)
        tip:Show()
    end
end
if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, OnUnitTip)
elseif GameTooltip and GameTooltip.HookScript then
    pcall(GameTooltip.HookScript, GameTooltip, "OnTooltipSetUnit", OnUnitTip)
end

local f = CreateFrame("Frame")
f:RegisterEvent("NAME_PLATE_UNIT_ADDED")
f:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
f:SetScript("OnEvent", function(_, event, unit)
    if event == "NAME_PLATE_UNIT_REMOVED" then Clear(Plate(unit)) else Mark.Check(unit) end
end)
