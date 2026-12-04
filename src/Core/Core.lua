AutomaticRoleCheck = AutomaticRoleCheck or {}
local ARC = AutomaticRoleCheck
ARC.AddonName = ...

local MEDIA_DIR = "Interface\\AddOns\\" .. ARC.AddonName .. "\\Media\\"
ARC.Media = {
  Logo = "Interface\\AddOns\\" .. ARC.AddonName .. "\\" .. ARC.AddonName,
  LogoBase = MEDIA_DIR .. "Logo_Base",
  LogoCheck = MEDIA_DIR .. "Logo_Check",
  Linked = MEDIA_DIR .. "Linked",
  Unlinked = MEDIA_DIR .. "Unlinked",
  Reset = MEDIA_DIR .. "Reset",
  Grip = MEDIA_DIR .. "Grip",
}

ARC.ORANGE = "|cfff26626"

ARC.Print = function(message, kind)
  if ARC.ShowToast then ARC.ShowToast(message, kind) end
end
ARC.PrintInfo = function(message) ARC.Print(message, "info") end
ARC.PrintError = function(message) ARC.Print(message, "error") end

ARC.GetOptions = function()
  return AutomaticRoleCheck_Options
end

ARC.RefreshMinimapState = function()
  if ARC.Minimap_OnOptionsChanged then
    ARC.Minimap_OnOptionsChanged()
  end
end

local handlers = {}
local eventFrame = CreateFrame("Frame")
eventFrame:SetScript("OnEvent", function(_, event, ...)
  for _, handler in ipairs(handlers[event]) do handler(...) end
end)

ARC.On = function(event, handler)
  if C_EventUtils and C_EventUtils.IsEventValid and not C_EventUtils.IsEventValid(event) then return end
  if not handlers[event] then
    handlers[event] = {}
    eventFrame:RegisterEvent(event)
  end
  table.insert(handlers[event], handler)
end
