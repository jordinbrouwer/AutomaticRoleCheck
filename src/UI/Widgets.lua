local ARC = AutomaticRoleCheck
local UI = ARC.UI
local THEME = UI.THEME

function UI.StyleWindow(frame)
  local background = frame:CreateTexture(nil, "BACKGROUND")
  background:SetAllPoints(frame)
  background:SetColorTexture(unpack(THEME.WINDOW))
  UI.AddBorder(frame, THEME.BORDER)
  local accent = frame:CreateTexture(nil, "ARTWORK")
  accent:SetPoint("TOPLEFT", frame, "TOPLEFT", 1, -1)
  accent:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -1, -1)
  accent:SetHeight(2)
  accent:SetColorTexture(unpack(THEME.ACCENT))
end

function UI.CreateHeaderBand(parent, height)
  local bar = CreateFrame("Frame", nil, parent)
  bar:SetPoint("TOPLEFT", parent, "TOPLEFT", 1, -3)
  bar:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -1, -3)
  bar:SetHeight(height)
  local background = bar:CreateTexture(nil, "BACKGROUND")
  background:SetAllPoints(bar)
  background:SetColorTexture(unpack(THEME.HEADER))
  return bar
end

function UI.CreateCloseButton(parent, onClick)
  local close = CreateFrame("Button", nil, parent)
  close:SetSize(24, 22)
  local bars = {}
  for _, angle in ipairs({ 45, -45 }) do
    local bar = close:CreateTexture(nil, "ARTWORK")
    bar:SetSize(11, 1.5)
    bar:SetPoint("CENTER", close, "CENTER", 0, 0)
    bar:SetRotation(math.rad(angle))
    bars[#bars + 1] = bar
  end
  local function Paint(color)
    for _, bar in ipairs(bars) do bar:SetColorTexture(color[1], color[2], color[3], 1) end
  end
  close:SetScript("OnEnter", function() Paint(THEME.BRIGHT) end)
  close:SetScript("OnLeave", function() Paint(THEME.MUTED) end)
  close:SetScript("OnClick", onClick)
  Paint(THEME.MUTED)
  return close
end

function UI.Circle(parent, size, layer)
  local t = parent:CreateTexture(nil, layer or "ARTWORK")
  t:SetSize(size, size)
  local m = parent:CreateMaskTexture()
  m:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
  m:SetAllPoints(t)
  t:AddMaskTexture(m)
  t:SetColorTexture(1, 1, 1, 1)
  return t
end

function UI.FlatSwitch(parent, onChange)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(26, 14)
  b.track = b:CreateTexture(nil, "BACKGROUND")
  b.track:SetAllPoints()
  b.knob = b:CreateTexture(nil, "ARTWORK")
  b.knob:SetSize(10, 10)
  b.on, b.disabled = false, false
  function b:Paint(hover)
    local c = self.on and THEME.ACCENT or THEME.TRACK
    local lift = hover and not self.disabled and 0.08 or 0
    self.track:SetColorTexture(math.min(1, c[1] + lift), math.min(1, c[2] + lift), math.min(1, c[3] + lift), 1)
    self.knob:ClearAllPoints()
    self.knob:SetPoint(self.on and "RIGHT" or "LEFT", self, self.on and "RIGHT" or "LEFT", self.on and -2 or 2, 0)
    if self.on then self.knob:SetColorTexture(0.08, 0.08, 0.1, 1) else self.knob:SetColorTexture(0.72, 0.74, 0.8, 1) end
    self:SetAlpha(self.disabled and 0.4 or 1)
  end
  function b:SetChecked(v) self.on = v and true or false self:Paint() end
  function b:GetChecked() return self.on end
  function b:Enable() self.disabled = false self:Paint() end
  function b:Disable() self.disabled = true self:Paint() end
  b:SetScript("OnClick", function(self)
    if self.disabled then return end
    self.on = not self.on
    self:Paint(true)
    if onChange then onChange(self.on) end
  end)
  b:SetScript("OnEnter", function(self)
    self:Paint(true)
    if self.tooltipFn then
      self.tooltipFn(self)
    elseif self.tooltip then
      UI.Tip.Show(self.tooltipOwner or self, "RIGHT", self.tooltipTitle, self.tooltip)
    end
  end)
  b:SetScript("OnLeave", function(self)
    self:Paint(false)
    UI.Tip.Hide(self.tooltipOwner or self)
  end)
  b:Paint()
  return b
end

function UI.FlatChip(parent, label, width, height)
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(width, height)
  b.bg = b:CreateTexture(nil, "BACKGROUND")
  b.bg:SetAllPoints()
  b.bg:SetColorTexture(THEME.BUTTON[1], THEME.BUTTON[2], THEME.BUTTON[3], 1)
  local border = UI.AddBorder(b, THEME.BORDER)
  b.label = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  b.label:SetPoint("CENTER")
  if label then b.label:SetText(label) end
  b.disabled = false
  function b:SetText(text) self.label:SetText(text) end
  function b:Enable() self.disabled = false self:SetAlpha(1) end
  function b:Disable() self.disabled = true self:SetAlpha(0.4) end
  function b:AddArrow()
    for _, dx in ipairs({ -1.8, 1.8 }) do
      local t = self:CreateTexture(nil, "OVERLAY")
      t:SetSize(5, 1.5)
      t:SetPoint("RIGHT", self, "RIGHT", -8 - (dx > 0 and 0 or 3.6), 0)
      t:SetRotation(math.rad(dx > 0 and 45 or -45))
      t:SetColorTexture(THEME.MUTED[1], THEME.MUTED[2], THEME.MUTED[3], 1)
    end
    self.label:ClearAllPoints()
    self.label:SetPoint("LEFT", self, "LEFT", 6, 0)
    self.label:SetPoint("RIGHT", self, "RIGHT", -20, 0)
    self.label:SetJustifyH("CENTER")
    self.label:SetWordWrap(false)
  end
  b:SetScript("OnEnter", function(self)
    if not self.disabled then UI.SetBorderColor(border, THEME.ACCENT) end
  end)
  b:SetScript("OnLeave", function() UI.SetBorderColor(border, THEME.BORDER) end)
  return b
end
