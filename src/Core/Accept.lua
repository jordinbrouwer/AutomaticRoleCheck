local ARC = AutomaticRoleCheck
local GetOptions = ARC.GetOptions

local pending = {}

local function IsRoleCheck(button) return button == LFDRoleCheckPopupAcceptButton end
local function IsRolePoll(button) return button == RolePollPopupAcceptButton end
local function IsInvite(button) return button == LFGInvitePopupAcceptButton end
-- The game only sends a sign-up during the player's own click, so it is never delayed or held for after combat.
local function IsSignUp(button) return LFGListApplicationDialog and button == LFGListApplicationDialog.SignUpButton end

local function PopupKind(button)
  if IsRoleCheck(button) then return "RoleCheck" end
  if IsRolePoll(button) then return "RolePoll" end
  if IsInvite(button) then return "Invite" end
  return "SignUp"
end

ARC.IsWaiting = function() return next(pending) ~= nil end

local function Still(button)
  return button and button:IsVisible() and (not button.IsEnabled or button:IsEnabled())
end

local hidden = {}

local function Restore(popup)
  local state = popup and hidden[popup]
  if not state then return end
  for f, was in pairs(state.mouse) do pcall(f.EnableMouse, f, was) end
  popup:SetAlpha(1)
  hidden[popup] = nil
end

local function HidePopup(button)
  local popup = button and button:GetParent()
  if not popup or hidden[popup] then return end
  if not popup.arcRestoreHooked then
    popup:HookScript("OnHide", function(self) Restore(self) end)
    popup.arcRestoreHooked = true
  end
  if popup.IsProtected and popup:IsProtected() and InCombatLockdown() then return end
  local state = { mouse = {} }
  local function DisableMouse(f)
    if f.IsProtected and f:IsProtected() and InCombatLockdown() then return end
    if f.IsMouseEnabled and f.EnableMouse then
      state.mouse[f] = f:IsMouseEnabled()
      pcall(f.EnableMouse, f, false)
    end
    for _, child in ipairs({ f:GetChildren() }) do DisableMouse(child) end
  end
  DisableMouse(popup)
  popup:SetAlpha(0)
  hidden[popup] = state
end

local function ShowPopup(button)
  Restore(button and button:GetParent())
end

local function Wait(button)
  if pending[button] then return end
  pending[button] = true
  local options = GetOptions() or {}
  if options.PlaySoundInCombat ~= false then
    ARC.PlayOwnSound(tonumber(options.Sound) or (SOUNDKIT and SOUNDKIT.RAID_WARNING) or 8959)
  end
  if options.HideInCombat ~= false then HidePopup(button) end
  ARC.RefreshMinimapState()
end

local function Click(button)
  button:Click()
  local options = GetOptions()
  if options and options.EnableOnce then ARC.SetEnableOnce(false) end
end

local function Unwait(button)
  if not pending[button] then return end
  pending[button] = nil
  ARC.RefreshMinimapState()
end

ARC.On("PLAYER_REGEN_ENABLED", function()
  local any = false
  for button in pairs(pending) do
    any = true
    pending[button] = nil
    ShowPopup(button)
    if Still(button) then Click(button) end
  end
  if any then ARC.RefreshMinimapState() end
end)

local function RoleAllowed(options)
  local tank, healer, damage = ARC.GetRoles()
  if not (tank or healer or damage) then
    local role = ARC.GetRoleName()
    if not role then return true end
    tank, healer, damage = role == "TANK", role == "HEALER", role == "DAMAGER"
  end
  return (tank and options.AcceptTank ~= false) or (healer and options.AcceptHealer ~= false)
    or (damage and options.AcceptDamage ~= false) or false
end

local function ShouldAccept(button, options)
  if not options.Enabled and not options.EnableOnce then return false end
  if options.DisableWhilstAFK and UnitIsAFK("player") then return false end
  if options["Accept" .. PopupKind(button)] == false then return false end
  if not RoleAllowed(options) then return false end
  if options.Scope == "group" and not (IsInGroup() or IsInInstance()) then return false end
  if options.Scope == "instance" and not IsInInstance() then return false end
  if options.AcceptOutOfCombat == false and not InCombatLockdown() then return false end
  if options.Enabled and IsShiftKeyDown() then return false end
  if options.Enabled and options.DisableOnce then
    ARC.SetDisableOnce(false)
    return false
  end
  return true
end

local function LeaveToYou(button)
  if IsRoleCheck(button) or IsRolePoll(button) then ARC.PlayGameSound() end
end

local function AcceptNow(button)
  local options = GetOptions() or {}
  local combat = InCombatLockdown()
  if combat and not IsSignUp(button) then
    if options.AcceptInCombat ~= false then Wait(button) else LeaveToYou(button) end
    return
  end
  local accept, hide, sound, kit
  if combat then
    accept, hide = options.AcceptInCombat ~= false, options.HideInCombat ~= false
    sound, kit = options.PlaySoundInCombat ~= false, options.Sound
  else
    accept, hide = options.AcceptOutOfCombat ~= false, options.HideOutOfCombat ~= false
    sound, kit = options.PlaySoundOutOfCombat == true, options.SoundOutOfCombat
  end
  if not accept or not Still(button) then return end
  if hide then HidePopup(button) end
  Click(button)
  C_Timer.After(0.3, function() ShowPopup(button) end)
  if sound then ARC.PlayOwnSound(tonumber(kit) or 8960) end
end

local ENUM_ROLE = { TANK = "Tank", HEALER = "Healer", DAMAGER = "Damage" }
local function PickPollRole()
  if not (RolePollPopup and RolePollPopup_UpdateChecked and Enum and Enum.LFGRole) then return end
  local role = ARC.GroupRole(ARC.GetRoles())
  if not role then return end
  local canTank, canHeal, canDamage = true, true, true
  if UnitGetAvailableRoles then canTank, canHeal, canDamage = UnitGetAvailableRoles("player") end
  if not ({ TANK = canTank, HEALER = canHeal, DAMAGER = canDamage })[role] then return end
  RolePollPopup.role = Enum.LFGRole[ENUM_ROLE[role]]
  RolePollPopup_UpdateChecked(RolePollPopup)
end

ARC.Accept = function(button)
  local options = GetOptions()
  if not options then return end
  if IsRolePoll(button) and (options.Enabled or options.EnableOnce) then PickPollRole() end
  if not ShouldAccept(button, options) then
    Unwait(button)
    return LeaveToYou(button)
  end
  local delay = tonumber(options.AcceptDelay) or 0
  if delay > 0 and not IsSignUp(button) then
    C_Timer.After(delay, function() if Still(button) then AcceptNow(button) end end)
  else
    AcceptNow(button)
  end
end

local hooked = {}
local function Hook(name, getButton)
  if hooked[name] then return end
  local button = getButton()
  if button and button.HookScript then
    button:HookScript("OnShow", ARC.Accept)
    button:HookScript("OnHide", Unwait)
    hooked[name] = true
  end
end

local function HookAll()
  Hook("signUp", function() return LFGListApplicationDialog and LFGListApplicationDialog.SignUpButton end)
  Hook("invite", function() return LFGInvitePopupAcceptButton end)
  Hook("roleCheck", function() return LFDRoleCheckPopupAcceptButton end)
  Hook("rolePoll", function() return RolePollPopupAcceptButton end)
end

ARC.On("ADDON_LOADED", HookAll)

ARC.On("PLAYER_ENTERING_WORLD", function(isLogin, isReload)
  if not (isLogin or isReload) then return end
  local options = GetOptions()
  if not options then return end
  if not options.LastRole then options.LastRole = ARC.GetRoleName() end
  HookAll()
  local account = AutomaticRoleCheck_Account
  if not account.SeenSignUpNotice and (tonumber(options.AcceptDelay) or 0) > 0 and options.AcceptSignUp ~= false then
    account.SeenSignUpNotice = true
    ARC.ShowToast(ARC.Loc("notice_signup"), "info", { sticky = true, width = 350 })
  end
end)
