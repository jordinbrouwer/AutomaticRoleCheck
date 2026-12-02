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
local TALENT_EVENTS = { "CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE", "ACTIVE_TALENT_GROUP_CHANGED", "TRAIT_CONFIG_UPDATED" }

local function HasRealSpecs()
  return (select(2, Spec.GetSpecializationInfo(2))) ~= nil
end

-- Forever keeps the three trees as groups of one trait tree; a talent counts for each group it is in.
local function TraitPoints()
  local config = C_ClassTalents and C_ClassTalents.GetActiveConfigID()
  local info = config and C_Traits.GetConfigInfo(config)
  local tree = info and info.treeIDs and info.treeIDs[1]
  if not tree then return end
  local treeOf = {}
  for _, group in ipairs(C_Traits.GetGroupDisplayInfoByTreeID(tree) or {}) do
    treeOf[group.groupID] = group.orderIndex + 1
  end
  local points = { 0, 0, 0 }
  for _, nodeID in ipairs(C_Traits.GetTreeNodes(tree) or {}) do
    local node = C_Traits.GetNodeInfo(config, nodeID)
    for _, group in ipairs(node and node.groupIDs or {}) do
      local t = treeOf[group]
      if t then points[t] = (points[t] or 0) + (node.activeRank or 0) end
    end
  end
  return points
end

-- Classic Era gives (name, icon, points); later classic clients (id, name, text, icon, points).
local function TabPoints()
  local points = { 0, 0, 0 }
  if not GetTalentTabInfo then return points end
  for tree = 1, 3 do
    local a, _, c, _, e = GetTalentTabInfo(tree)
    points[tree] = tonumber(type(a) == "number" and e or c) or 0
  end
  return points
end

local function TreeRole()
  local points = TraitPoints() or TabPoints()
  local best, bestPoints, tie = nil, 0, false
  for tree = 1, 3 do
    if points[tree] > bestPoints then
      best, bestPoints, tie = tree, points[tree], false
    elseif points[tree] > 0 and points[tree] == bestPoints then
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
