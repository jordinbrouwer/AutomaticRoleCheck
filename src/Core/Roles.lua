-- Your roles: which specialization you play, the roles you queue as, and keeping them in step.
local ARC = AutomaticRoleCheck
local GetOptions = ARC.GetOptions

-- Newer clients moved the specialization API into C_SpecializationInfo and
-- removed the old globals; fall back to the globals on older clients.
local GetSpec = (C_SpecializationInfo and C_SpecializationInfo.GetSpecialization) or GetSpecialization
local GetSpecInfo = (C_SpecializationInfo and C_SpecializationInfo.GetSpecializationInfo) or GetSpecializationInfo

-- Classic clients have no real specialization: their spec functions answer one stand-in spec named after
-- the class (always "DAMAGER"). There the talent tree with the most points counts. Roles of the trees in the
-- game's order; nil where a tree is played as more than one role. Classes not listed only deal damage.
local TREE_ROLES = {
  PALADIN = { "HEALER", "TANK", "DAMAGER" },
  WARRIOR = { "DAMAGER", "DAMAGER", "TANK" },
  DRUID = { "DAMAGER", nil, "HEALER" },
  PRIEST = { "HEALER", "HEALER", "DAMAGER" },
  SHAMAN = { "DAMAGER", "DAMAGER", "HEALER" },
  DEATHKNIGHT = {},
}
local GetTalent = C_SpecializationInfo and C_SpecializationInfo.GetTalentInfo

-- Real specializations (retail, Mists) have a second spec; the classic stand-in has only one.
local function HasRealSpecs()
  return GetSpec ~= nil and GetSpecInfo ~= nil and GetSpecInfo(2) ~= nil
end

-- Points spent in one talent tree.
local function TreePoints(tree)
  if GetTalentTabInfo then
    -- Classic Era gives (name, icon, points); later classic clients (id, name, text, icon, points).
    local a, _, c, _, e = GetTalentTabInfo(tree)
    return tonumber(type(a) == "number" and e or c) or 0
  end
  if not GetTalent then return 0 end
  local points = 0
  for i = 1, 100 do -- a tree has about 30 talents; the cap only guards against a client that never says "no more"
    local info = GetTalent({ specializationIndex = tree, talentIndex = i })
    if not info then break end
    points = points + (tonumber(info.rank) or 0)
  end
  return points
end

-- The role of the tree with the most points; nil with no points or a tie.
local function TreeRole()
  local best, bestPoints, tie = nil, 0, false
  for tree = 1, GetNumTalentTabs and GetNumTalentTabs() or 3 do
    local points = TreePoints(tree)
    if points > bestPoints then
      best, bestPoints, tie = tree, points, false
    elseif points > 0 and points == bestPoints then
      tie = true
    end
  end
  if not best or tie then return end
  local roles = TREE_ROLES[select(2, UnitClass("player"))]
  if not roles then return "DAMAGER" end
  return roles[best]
end

-- "TANK", "HEALER" or "DAMAGER" for the current specialization (nil when it is not clear).
ARC.GetRoleName = function()
  if not HasRealSpecs() then return TreeRole() end
  local spec = GetSpec()
  if spec == nil then return end
  return (select(5, GetSpecInfo(spec)))
end

-- The Group Finder roles (tank, healer, damage) that a role check gives you; the options window shows
-- them as three icons. Setting them is not possible in combat.
ARC.GetRoles = function()
  if not GetLFGRoles then return false, false, false end
  local _, tank, healer, damage = GetLFGRoles()
  return tank and true or false, healer and true or false, damage and true or false
end

ARC.SetRoles = function(tank, healer, damage)
  if not SetLFGRoles then return false end
  if InCombatLockdown() then return false end
  local leader = GetLFGRoles and select(1, GetLFGRoles()) or false
  pcall(SetLFGRoles, leader and true or false, tank and true or false, healer and true or false, damage and true or false)
  if IsInGroup() then
    local role = ARC.GroupRole(tank, healer, damage)
    if role and UnitSetRole then pcall(UnitSetRole, "player", role) end
  end
  return true
end

-- The one role to have in a group, from the roles you queue as: the one of your spec when it is among
-- them, otherwise the first of tank, healer, damage.
ARC.GroupRole = function(tank, healer, damage)
  local spec = ARC.GetRoleName()
  if ({ TANK = tank, HEALER = healer, DAMAGER = damage })[spec] then return spec end
  return tank and "TANK" or healer and "HEALER" or damage and "DAMAGER" or nil
end

-- The roles follow the current specialization (when "Follow spec" is on).
ARC.ApplySpecRole = function()
  local options = GetOptions()
  if not options or not options.FollowSpec then return end
  local role = ARC.GetRoleName()
  if not role then return end
  ARC.SetRoles(role == "TANK", role == "HEALER", role == "DAMAGER")
end

-- Runs fn when your specialization may have changed: a spec switch, or on classic spent talent points.
ARC.OnSpecChange = function(fn)
  ARC.On("PLAYER_SPECIALIZATION_CHANGED", function(unit) if unit == "player" then fn() end end)
  -- On classic, spending talent points (or swapping dual spec) can change the tree with the most points.
  if HasRealSpecs() then return end
  for _, event in ipairs({ "CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE", "ACTIVE_TALENT_GROUP_CHANGED" }) do
    if not (C_EventUtils and C_EventUtils.IsEventValid) or C_EventUtils.IsEventValid(event) then ARC.On(event, fn) end
  end
end

ARC.OnSpecChange(function()
  local options = GetOptions()
  if not options then return end
  if options.FollowSpec then C_Timer.After(1, ARC.ApplySpecRole) end
  if not options.DisableOnceOnRoleChange then return end

  local roleName = ARC.GetRoleName()
  if roleName == options.LastRole then return end
  ARC.SetDisableOnce(true)
  options.LastRole = roleName
end)

-- Joined a group: set the role there too, from the roles you queue as.
ARC.On("GROUP_JOINED", function()
  C_Timer.After(1, function() ARC.SetRoles(ARC.GetRoles()) end)
end)
