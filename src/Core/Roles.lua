local ARC = AutomaticRoleCheck
local GetOptions = ARC.GetOptions

ARC.GetRoles = function()
  if not GetLFGRoles then return false, false, false end
  local _, tank, healer, damage = GetLFGRoles()
  return tank and true or false, healer and true or false, damage and true or false
end

ARC.SetRoles = function(tank, healer, damage)
  if not SetLFGRoles then return false end
  if InCombatLockdown() then return false end
  tank, healer, damage = tank and true or false, healer and true or false, damage and true or false
  local t, h, d = ARC.GetRoles()
  if t ~= tank or h ~= healer or d ~= damage then
    local leader = GetLFGRoles and select(1, GetLFGRoles()) or false
    pcall(SetLFGRoles, leader and true or false, tank, healer, damage)
  end
  if IsInGroup() then
    local role = ARC.GroupRole(tank, healer, damage)
    if role and UnitSetRole and not (UnitGroupRolesAssigned and UnitGroupRolesAssigned("player") == role) then pcall(UnitSetRole, "player", role) end
  end
  return true
end

ARC.GroupRole = function(tank, healer, damage)
  local spec = ARC.GetRoleName()
  if ({ TANK = tank, HEALER = healer, DAMAGER = damage })[spec] then return spec end
  return tank and "TANK" or healer and "HEALER" or damage and "DAMAGER" or nil
end

ARC.ApplySpecRole = function()
  local options = GetOptions()
  if not options or not options.FollowSpec then return end
  local role = ARC.GetRoleName()
  if not role then return end
  ARC.SetRoles(role == "TANK", role == "HEALER", role == "DAMAGER")
end

ARC.OnOptionChanged("FollowSpec", ARC.ApplySpecRole)

ARC.OnSpecChange(function()
  local options = GetOptions()
  if not options then return end
  if options.FollowSpec and options.Enabled then C_Timer.After(1, ARC.ApplySpecRole) end
  local roleName = ARC.GetRoleName()
  if roleName == options.LastRole then return end
  options.LastRole = roleName
  if options.DisableOnceOnRoleChange and options.Enabled then ARC.SetDisableOnce(true) end
end)

ARC.On("GROUP_JOINED", function()
  local options = GetOptions()
  if not (options and options.Enabled) then return end
  C_Timer.After(1, function() ARC.SetRoles(ARC.GetRoles()) end)
end)
