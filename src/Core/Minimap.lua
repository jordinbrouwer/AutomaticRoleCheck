local ARC = AutomaticRoleCheck
local L = ARC.Loc
local GetOptions = ARC.GetOptions
local abs, cos, sin, rad, deg, sqrt, max, min = math.abs, math.cos, math.sin, math.rad, math.deg, math.sqrt, math.max, math.min

local BUTTON_SIZE = 31
local RADIUS_OFFSET = 5
local DRAG_UPDATE_INTERVAL = 0.02
local DRAG_START_THRESHOLD = 6
local ON_COLOR = { 0.25, 0.95, 0.35 }
local OFF_COLOR = { 1, 0.28, 0.28 }
local WAITING_COLOR = { 1, 0.78, 0.15 }
local NEUTRAL_COLOR = { 1, 0.55, 0.12 }

local ROUND_QUADRANTS = {
  ["ROUND"] = { true, true, true, true },
  ["SQUARE"] = { false, false, false, false },
  ["CORNER-TOPLEFT"] = { false, false, false, true },
  ["CORNER-TOPRIGHT"] = { false, false, true, false },
  ["CORNER-BOTTOMLEFT"] = { false, true, false, false },
  ["CORNER-BOTTOMRIGHT"] = { true, false, false, false },
  ["SIDE-LEFT"] = { false, true, false, true },
  ["SIDE-RIGHT"] = { true, false, true, false },
  ["SIDE-TOP"] = { false, false, true, true },
  ["SIDE-BOTTOM"] = { true, true, false, false },
  ["TRICORNER-TOPLEFT"] = { false, true, true, true },
  ["TRICORNER-TOPRIGHT"] = { true, false, true, true },
  ["TRICORNER-BOTTOMLEFT"] = { true, true, false, true },
  ["TRICORNER-BOTTOMRIGHT"] = { true, true, true, false },
}
local MOUSE_BUTTONS = { LeftButton = "Left", RightButton = "Right", MiddleButton = "Middle" }

local button, stateGlow
local ownedX, ownedY
local dragElapsed, dragStartX, dragStartY = 0, 0, 0

local function ColorCode(c)
  return string.format("|cff%02x%02x%02x", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
end

local function MovedByOthers()
  if ownedX == nil then return false end
  if button:GetParent() ~= Minimap then return true end
  local point, relativeTo, relativePoint, x, y = button:GetPoint(1)
  if point ~= "CENTER" or relativeTo ~= Minimap or relativePoint ~= "CENTER" then return true end
  return abs((x or 0) - ownedX) > 0.5 or abs((y or 0) - ownedY) > 0.5
end

local function UpdatePosition()
  local options = GetOptions()
  if not button or not options or MovedByOthers() then return end
  local angle = rad(options.MinimapButtonAngle or ARC.Defaults.MinimapButtonAngle)
  local x, y = cos(angle), sin(angle)
  local quadrant = 1 + (x < 0 and 1 or 0) + (y > 0 and 2 or 0)
  local shape = GetMinimapShape and GetMinimapShape() or "ROUND"
  local w = Minimap:GetWidth() / 2 + RADIUS_OFFSET
  local h = Minimap:GetHeight() / 2 + RADIUS_OFFSET
  if (ROUND_QUADRANTS[shape] or ROUND_QUADRANTS.ROUND)[quadrant] then
    x, y = x * w, y * h
  else
    x = max(-w, min(x * (sqrt(2 * w ^ 2) - 10), w))
    y = max(-h, min(y * (sqrt(2 * h ^ 2) - 10), h))
  end
  button:ClearAllPoints()
  button:SetPoint("CENTER", Minimap, "CENTER", x, y)
  ownedX, ownedY = x, y
end

local function UpdateVisibility()
  local options = GetOptions()
  if not button or not options then return end
  button:SetShown(options.ShowMinimapButton ~= false)
  if not button:IsShown() then ARC.UI.Tip.Hide(button) end
end

local function StatusLines(options)
  local lines = {}
  if not options then
    lines[1] = ColorCode(WAITING_COLOR) .. L("minimap_status_loading") .. "|r"
  elseif options.Enabled then
    lines[1] = ColorCode(ON_COLOR) .. L("minimap_status_enabled") .. "|r"
  else
    lines[1] = ColorCode(OFF_COLOR) .. L("minimap_status_disabled") .. "|r"
  end
  if ARC.IsWaiting and ARC.IsWaiting() then
    lines[#lines + 1] = ColorCode(WAITING_COLOR) .. L("minimap_status_waiting") .. "|r"
  end
  return lines
end

local function ActionText(options, action)
  if action == "once" then
    return L(options and options.Enabled and "minimap_act_once_off" or "minimap_act_once_on")
  end
  return L("minimap_act_" .. action)
end

local function UpdateTooltip()
  local Tip = ARC.UI.Tip
  if not button or not Tip.IsOwned(button) then return end
  local options = GetOptions()
  local lines = StatusLines(options)
  lines[#lines + 1] = " "
  for _, mod in ipairs({ "", "Shift", "Ctrl", "Alt" }) do
    for _, name in ipairs({ "Left", "Right", "Middle" }) do
      local key = "Minimap" .. mod .. name .. "Click"
      local action = options and options[key] or ARC.Defaults[key]
      if action and action ~= "none" then
        local label = (mod ~= "" and (mod .. " + ") or "") .. name .. "-click"
        lines[#lines + 1] = ARC.ORANGE .. label .. ":|r " .. ActionText(options, action) .. "."
      end
    end
  end
  Tip.Show(button, "LEFT", L("minimap_tooltip_title"), unpack(lines))
end

local function UpdateStateGlow()
  local options = GetOptions()
  if not stateGlow then return end
  local c = NEUTRAL_COLOR
  if options and options.MinimapGlow ~= false then
    if ARC.IsWaiting and ARC.IsWaiting() then
      c = WAITING_COLOR
    else
      c = options.Enabled and ON_COLOR or OFF_COLOR
    end
  end
  stateGlow:SetVertexColor(c[1], c[2], c[3], 1)
end

local function Refresh()
  UpdateVisibility()
  UpdateStateGlow()
  UpdateTooltip()
  UpdatePosition()
end

local ACTIONS = {
  toggle = function(options) ARC.SetEnabled(not options.Enabled) end,
  options = function() ARC.OpenOptions() end,
  once = function(options)
    if options.Enabled then
      ARC.SetDisableOnce(true)
      ARC.PrintInfo(L("cmd_disabled_once"))
    else
      ARC.SetEnableOnce(true)
      ARC.PrintInfo(L("cmd_enabled_once"))
    end
  end,
  hide = function()
    ARC.SetShowMinimapButton(false)
    ARC.PrintInfo(L("minimap_hidden_print"))
  end,
}

local function OnClick(self, mouseButton)
  local options = GetOptions()
  if not options then return ARC.PrintError(L("options_not_loaded")) end
  if mouseButton == "LeftButton" and self.arcSuppressClick then
    self.arcSuppressClick = false
    return
  end
  local name = MOUSE_BUTTONS[mouseButton]
  if not name then return end
  local mod = IsShiftKeyDown() and "Shift" or IsControlKeyDown() and "Ctrl" or IsAltKeyDown() and "Alt" or ""
  local key = "Minimap" .. mod .. name .. "Click"
  local run = ACTIONS[options[key] or ARC.Defaults[key]]
  if run then run(options) end
  UpdateStateGlow()
  UpdateTooltip()
end

local function OnDragUpdate(self, elapsed)
  dragElapsed = dragElapsed + elapsed
  if dragElapsed < DRAG_UPDATE_INTERVAL then return end
  dragElapsed = 0
  local px, py = GetCursorPosition()
  if not self.arcDragging then
    if abs(px - dragStartX) + abs(py - dragStartY) < DRAG_START_THRESHOLD then return end
    self.arcDragging = true
  end
  local mx, my = Minimap:GetCenter()
  if not mx then return end
  local scale = Minimap:GetEffectiveScale()
  ARC.SetOption("MinimapButtonAngle", deg(math.atan2(py / scale - my, px / scale - mx)) % 360, false)
  UpdatePosition()
end

local function OnDragStart(self)
  local options = GetOptions()
  if not options or options.MinimapLocked then return end
  dragElapsed = 0
  dragStartX, dragStartY = GetCursorPosition()
  self.arcDragging = false
  self:SetScript("OnUpdate", OnDragUpdate)
end

local function OnDragStop(self)
  self:SetScript("OnUpdate", nil)
  if self.arcDragging then
    self.arcSuppressClick = true
    C_Timer.After(0, function() self.arcSuppressClick = false end)
  end
  self.arcDragging = false
end

local function FitInside(texture)
  texture:ClearAllPoints()
  texture:SetPoint("TOPLEFT", button, "TOPLEFT", 2, -2)
  texture:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -2, 2)
end

local function CreateButton()
  button = CreateFrame("Button", "AutomaticRoleCheckMinimapButton", Minimap)
  button:SetSize(BUTTON_SIZE, BUTTON_SIZE)
  button:SetFrameStrata("MEDIUM")
  button:SetFrameLevel(Minimap:GetFrameLevel() + 5)
  button:RegisterForClicks("AnyUp")
  button:RegisterForDrag("LeftButton")

  local base = button:CreateTexture(nil, "ARTWORK")
  base:SetTexture(ARC.Media.LogoBase)
  stateGlow = button:CreateTexture(nil, "ARTWORK", nil, 1)
  stateGlow:SetTexture(ARC.Media.LogoCheck)
  stateGlow:SetAllPoints(base)
  button.icon = base
  hooksecurefunc(base, "SetTexCoord", function(_, ...) stateGlow:SetTexCoord(...) end)

  local function ApplyLook()
    FitInside(base)
    base:SetTexCoord(0, 1, 0, 1)
    base:SetAlpha(1)
    base:Show()
    stateGlow:SetAlpha(1)
    stateGlow:Show()
  end
  ApplyLook()
  button:HookScript("OnShow", ApplyLook)
  button:SetScript("OnClick", OnClick)
  button:HookScript("OnClick", function()
    C_Timer.After(0, ApplyLook)
    C_Timer.After(0.3, ApplyLook)
  end)

  button:SetHighlightTexture(ARC.Media.LogoBase, "ADD")
  local highlight = button:GetHighlightTexture()
  FitInside(highlight)
  highlight:SetVertexColor(1, 1, 1, 0.25)

  button:SetScript("OnEnter", function(self)
    ARC.UI.Tip.Show(self, "LEFT", "")
    UpdateTooltip()
  end)
  button:SetScript("OnLeave", function() ARC.UI.Tip.Hide() end)
  button:SetScript("OnDragStart", OnDragStart)
  button:SetScript("OnDragStop", OnDragStop)

  ARC.Minimap_OnOptionsChanged = Refresh
  Refresh()
end

ARC.On("ADDON_LOADED", function(name)
  if name == ARC.AddonName and not button then CreateButton() end
end)

ARC.On("PLAYER_ENTERING_WORLD", function(isLogin, isReload)
  if button and (isLogin or isReload) then Refresh() end
end)
