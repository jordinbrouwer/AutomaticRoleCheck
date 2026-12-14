std = "lua51"
max_line_length = false
exclude_files = { ".git/**" }

globals = { "AutomaticRoleCheck", "AutomaticRoleCheck_Options", "AutomaticRoleCheck_Account", "SLASH_AUTOMATICROLECHECK1", "SLASH_AUTOMATICROLECHECK2", "SlashCmdList", "RolePollPopup" }

read_globals = {
  "CreateFrame", "C_SpecializationInfo", "UnitClass", "GetTalentTabInfo", "C_ClassTalents", "C_Traits", "C_EventUtils",
  "IsShiftKeyDown", "UnitIsAFK", "LFGListApplicationDialog", "LFGInvitePopupAcceptButton", "LFDRoleCheckPopupAcceptButton",
  "RolePollPopupAcceptButton", "RolePollPopup_UpdateChecked", "LFGListInviteDialog_Show", "Enum", "Settings", "C_AddOns",
  "strtrim", "strlower", "C_Timer", "Minimap", "GetMinimapShape", "GetCursorPosition", "GetLocale", "C_Texture",
  "GetLFGRoles", "SetLFGRoles", "GetTime", "HideUIPanel", "InCombatLockdown", "IsAltKeyDown", "IsControlKeyDown",
  "IsInGroup", "IsInInstance", "MuteSoundFile", "UnmuteSoundFile", "PixelUtil", "PlaySound", "SOUNDKIT", "UIParent",
  "UISpecialFrames", "UnitGetAvailableRoles", "UnitSetRole", "UnitGroupRolesAssigned", "hooksecurefunc", "tinsert",
}
