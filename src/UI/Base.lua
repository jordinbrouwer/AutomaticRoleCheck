AutomaticRoleCheck = AutomaticRoleCheck or {}
local UI = {}
AutomaticRoleCheck.UI = UI

UI.state = {}

UI.checkboxFrames = {}
UI.choiceButtons = {}
UI.roleButtons = {}
UI.tableCells = {}
UI.groups = {}

UI.THEME = {
  ACCENT = { 0.0, 0.67, 0.94, 1 },
  AMBER = { 0.95, 0.4, 0.15, 1 },
  WINDOW = { 0.07, 0.07, 0.08, 0.97 },
  HEADER = { 0.043, 0.141, 0.2, 1 },
  BORDER = { 0.28, 0.3, 0.36, 1 },
  BOX_BG = { 0.1, 0.1, 0.1, 0.6 },
  BOX_BORDER = { 0.4, 0.4, 0.4, 0.8 },
  BUTTON = { 0.09, 0.1, 0.13, 1 },
  TRACK = { 0.2, 0.21, 0.26, 1 },
  MUTED = { 0.62, 0.64, 0.7, 1 },
  BRIGHT = { 0.95, 0.96, 0.98, 1 },
  GREY = { 0.5, 0.52, 0.58, 1 },
  THUMB = { 0.55, 0.57, 0.63, 1 },
  THUMB_HOVER = { 0.75, 0.77, 0.83, 1 },
  TIP_BG = { 0.06, 0.065, 0.08, 1 },
  DISC = { 0.07, 0.075, 0.09, 1 },
}

UI.LAYOUT = {
  OUTER = 10,
  TOP = 10,
  BOX_INDENT = 8,
  ROW_H = 20,
  BOX_BOTTOM = 4,
  BOX_HEADER = 16,
  BOX_HEADER_OFFSET = 2,
  BOX_GAP = 4,
  FOOTER = 24,
}

UI.WINDOW = {
  WIDTH = 780,
  MIN_W = 440,
  MAX_W = 780,
  MIN_H = 220,
  MAX_H = 700,
}

function UI.OnePixel(line, horizontal)
  line:SetTexelSnappingBias(0)
  line:SetSnapToPixelGrid(false)
  if PixelUtil then
    if horizontal then PixelUtil.SetHeight(line, 1, 1) else PixelUtil.SetWidth(line, 1, 1) end
  else
    if horizontal then line:SetHeight(1) else line:SetWidth(1) end
  end
end

function UI.AddBorder(frame, color, alpha)
  local top, bottom, left, right = frame:CreateTexture(nil, "BORDER"), frame:CreateTexture(nil, "BORDER"),
    frame:CreateTexture(nil, "BORDER"), frame:CreateTexture(nil, "BORDER")
  top:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0);              top:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
  bottom:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0);     bottom:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
  left:SetPoint("TOPLEFT", top, "BOTTOMLEFT", 0, 0);            left:SetPoint("BOTTOMLEFT", bottom, "TOPLEFT", 0, 0)
  right:SetPoint("TOPRIGHT", top, "BOTTOMRIGHT", 0, 0);         right:SetPoint("BOTTOMRIGHT", bottom, "TOPRIGHT", 0, 0)
  UI.OnePixel(top, true); UI.OnePixel(bottom, true); UI.OnePixel(left, false); UI.OnePixel(right, false)
  local lines = { top, bottom, left, right }
  UI.SetBorderColor(lines, color, alpha)
  return lines
end

function UI.SetBorderColor(lines, color, alpha)
  for _, line in ipairs(lines) do line:SetColorTexture(color[1], color[2], color[3], alpha or color[4] or 1) end
end

function UI.ApplyOutline(frame)
  for _, region in ipairs({ frame:GetRegions() }) do
    if region.GetObjectType and region:GetObjectType() == "FontString" then
      local path, size = region:GetFont()
      if path then region:SetFont(path, size, "OUTLINE") end
    end
  end
  for _, child in ipairs({ frame:GetChildren() }) do UI.ApplyOutline(child) end
end
