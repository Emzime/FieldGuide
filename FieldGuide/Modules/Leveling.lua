-- FieldGuide - character levelling 1-60: switch of the guide (files in Modules/Leveling) and its page in the window.
-- The game reads every file of an addon at login, before the settings are known. With the guide switched off, its code and data
-- are let go right after, and the memory is given back; switching it on again then takes a reload of the interface.
local _, ns = ...
local L = ns.L

local Leveling = {}
ns.Leveling = Leveling

function Leveling:Wanted() return ns.db.profile.leveling.enabled end

-- As soon as the settings are read: nothing else keeps a hold on the module, so the game frees it
function Leveling:Prepare()
    if not self:Wanted() then self.module = nil end
end

function Leveling:On() return self.module and self.module.Guide.on or false end

function Leveling:Start()
    if not self:Wanted() then self:Enable(true) end
    ns.db.char.leveling.on = true          -- also when a reload is needed first: it starts by itself afterwards
    if self.module then self.module.Guide.Start() end
end
function Leveling:Stop()
    if self.module then self.module.Guide.Stop() end
    ns.db.char.leveling.on = nil
end
function Leveling:Toggle()
    if self:On() then self:Stop() else self:Start() end
end

StaticPopupDialogs["FIELDGUIDE_LEVELING_RELOAD"] = {
    text = "%s", button1 = YES, button2 = NO, timeout = 0, whileDead = 1, hideOnEscape = 1, preferredIndex = 3,
    OnAccept = function() ReloadUI() end,
}
-- The switch itself. on: data missing until the reload; off: the guide stops now, its memory is given back at the reload
function Leveling:Enable(on)
    ns.db.profile.leveling.enabled = on and true or false
    if not on then self:Stop() end
    if on and not self.module then
        StaticPopup_Show("FIELDGUIDE_LEVELING_RELOAD", L["The levelling guide needs a reload of the interface to load its data. Reload now?"])
    elseif not on and self.module then
        StaticPopup_Show("FIELDGUIDE_LEVELING_RELOAD", L["The memory of the levelling guide is given back at the next reload of the interface. Reload now?"])
    end
end

function Leveling:Init()
    -- Goes on where it was left at the last logout, or every time when the option says so
    if self.module and (ns.db.profile.leveling.auto or ns.db.char.leveling.on) then
        C_Timer.After(3, function() if self:Wanted() then self:Start() end end)
    end
end

-- An option or the theme changed
function Leveling:Changed()
    if self.module then self.module.Fire("options") end
end

-- Page of the window: the guide's own, or the switch while it is off
function Leveling:Fill(parent)
    local on = self.module and self:Wanted()
    if parent.off then parent.off:SetShown(not on) end
    if on then self.module.Page.Show(parent) return end
    if self.module then self.module.Page.Release() end
    if parent.off then return end
    local UI, P, AD = ns.UI, ns.PAL, ns.ACCENT_DARK
    local f = CreateFrame("Frame", nil, parent)
    f:SetAllPoints()
    parent.off = f
    local title = UI.Text(f, 16)
    title:SetPoint("TOPLEFT", 20, -20)
    title:SetText(L["The levelling guide is switched off"])
    local text = UI.Text(f, 13, P.muted)
    text:SetPoint("TOPLEFT", 20, -48)
    text:SetPoint("RIGHT", -20, 0)
    text:SetWordWrap(true)
    text:SetSpacing(4)
    text:SetText(L["OPT_leveling_enabled"])
    local b = UI.Box(f, "input", "Button")
    b:SetHeight(30)
    b:SetPoint("TOPLEFT", text, "BOTTOMLEFT", 0, -16)
    b:SetBackdropColor(AD[1], AD[2], AD[3], 1)
    b.text = UI.Text(b, 14, P.text, "CENTER")
    b.text:SetPoint("CENTER")
    b.text:SetText(L["Switch on the levelling guide"])
    b:SetWidth(math.ceil(b.text:GetStringWidth()) + 40)
    UI.HoverBorder(b)
    ns.GameButton(b)
    b:SetScript("OnClick", function()
        self:Enable(true)
        if self.module then self:Fill(parent) end
    end)
end

function Leveling:Release()
    if not self.module then return end
    self.module.Page.Release()
    self.module.Panel.Release()
    self.module.DungeonMap.Release()
    self.module.Compass.Refresh()
end
