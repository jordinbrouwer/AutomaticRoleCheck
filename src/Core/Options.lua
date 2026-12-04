local ARC = AutomaticRoleCheck
local GetOptions = ARC.GetOptions

ARC.Defaults = {
  Enabled = true,
  ShowMinimapButton = true,
  DisableWhilstAFK = false,
  DisableOnce = false,
  EnableOnce = false,
  DisableOnceOnLogin = false,
  DisableOnceOnRoleChange = false,
  AcceptInCombat = true,
  HideInCombat = true,
  PlaySoundInCombat = true,
  Sound = 8960,
  AcceptRoleCheck = true,
  AcceptRolePoll = true,
  AcceptInvite = true,
  AcceptSignUp = true,
  AcceptTank = true,
  AcceptHealer = true,
  AcceptDamage = true,
  Scope = "everywhere",
  AcceptDelay = 0,
  LinkCombat = true,
  FollowSpec = false,
  AcceptOutOfCombat = true,
  HideOutOfCombat = true,
  PlaySoundOutOfCombat = true,
  SoundOutOfCombat = 8960,
  MinimapButtonAngle = 225,
  MinimapGlow = true,
  MinimapLocked = false,
  MinimapLeftClick = "toggle",
  MinimapRightClick = "options",
  MinimapMiddleClick = "none",
  MinimapShiftLeftClick = "hide",
  MinimapShiftRightClick = "none",
  MinimapShiftMiddleClick = "none",
  MinimapCtrlLeftClick = "none",
  MinimapCtrlRightClick = "none",
  MinimapCtrlMiddleClick = "none",
  MinimapAltLeftClick = "none",
  MinimapAltRightClick = "none",
  MinimapAltMiddleClick = "none",
}

local IN_TO_OUT = {
  AcceptInCombat = "AcceptOutOfCombat",
  HideInCombat = "HideOutOfCombat",
  PlaySoundInCombat = "PlaySoundOutOfCombat",
  Sound = "SoundOutOfCombat",
}
ARC.LinkedKeys = IN_TO_OUT

local observers = {}
ARC.OnOptionChanged = function(key, handler)
  observers[key] = observers[key] or {}
  table.insert(observers[key], handler)
end

ARC.SetOption = function(key, value, refreshMinimap)
  local options = GetOptions()
  if not options then return false end
  if options[key] == value then return false end
  options[key] = value
  if key == "LinkCombat" and value then
    for inKey, outKey in pairs(IN_TO_OUT) do options[outKey] = options[inKey] end
  elseif options.LinkCombat and IN_TO_OUT[key] then
    options[IN_TO_OUT[key]] = value
  end
  if ARC.RefreshWindow then ARC.RefreshWindow(key) end
  for _, handler in ipairs(observers[key] or {}) do handler(value) end
  if refreshMinimap then ARC.RefreshMinimapState() end
  return true
end

ARC.SetEnabled = function(enabled)
  ARC.SetOption("Enabled", enabled, true)
end

ARC.SetDisableOnce = function(value)
  return ARC.SetOption("DisableOnce", value, false)
end

ARC.SetEnableOnce = function(value)
  return ARC.SetOption("EnableOnce", value, false)
end

ARC.SetShowMinimapButton = function(value)
  return ARC.SetOption("ShowMinimapButton", value, true)
end

local DB_VERSION = 3
local OBSOLETE_KEYS = {
  "ShowNotice", "ShowNoticeOutOfCombat", "NoticeSeconds", "NoticeSecondsOutOfCombat", "MinimapSize", "SetGroupRole",
}

local function Migrate(options)
  if (options.DbVersion or 0) >= DB_VERSION then return end
  for _, key in ipairs(OBSOLETE_KEYS) do options[key] = nil end
  options.DbVersion = DB_VERSION
end

ARC.On("ADDON_LOADED", function(addonName)
  if addonName ~= ARC.AddonName then return end
  AutomaticRoleCheck_Options = AutomaticRoleCheck_Options or {}
  AutomaticRoleCheck_Account = AutomaticRoleCheck_Account or {}
  local options = AutomaticRoleCheck_Options
  Migrate(options)
  for key, value in pairs(ARC.Defaults) do
    if options[key] == nil then options[key] = value end
  end
  if not options.LastRole then options.LastRole = ARC.GetRoleName() end
end)

ARC.On("PLAYER_ENTERING_WORLD", function(isLogin)
  local options = GetOptions()
  if isLogin and options and options.DisableOnceOnLogin and options.Enabled then ARC.SetDisableOnce(true) end
end)
