local ARC = AutomaticRoleCheck
local Spec = C_SpecializationInfo

local TREE_ROLES = {
  PALADIN = { "HEALER", "TANK", "DAMAGER" },
  WARRIOR = { "DAMAGER", "DAMAGER", "TANK" },
  DRUID = { "DAMAGER", nil, "HEALER" },
  PRIEST = { "HEALER", "HEALER", "DAMAGER" },
  SHAMAN = { "DAMAGER", "DAMAGER", "HEALER" },
  DEATHKNIGHT = {},
}
local TALENT_EVENTS = { "CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE", "ACTIVE_TALENT_GROUP_CHANGED" }

local function HasRealSpecs()
  return Spec.GetSpecializationInfo(2) ~= nil
end

local function TreePoints(tree)
  local points = 0
  for i = 1, 100 do
    local info = Spec.GetTalentInfo({ specializationIndex = tree, talentIndex = i })
    if not info then break end
    points = points + (tonumber(info.rank) or 0)
  end
  return points
end

local function TreeRole()
  local best, bestPoints, tie = nil, 0, false
  for tree = 1, 3 do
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

ARC.GetRoleName = function()
  if not HasRealSpecs() then return TreeRole() end
  local spec = Spec.GetSpecialization()
  if spec then return (select(5, Spec.GetSpecializationInfo(spec))) end
end

ARC.OnSpecChange = function(fn)
  ARC.On("PLAYER_SPECIALIZATION_CHANGED", function(unit) if unit == "player" then fn() end end)
  if HasRealSpecs() then return end
  for _, event in ipairs(TALENT_EVENTS) do
    if C_EventUtils.IsEventValid(event) then ARC.On(event, fn) end
  end
end
