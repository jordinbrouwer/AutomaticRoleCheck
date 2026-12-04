local ARC = AutomaticRoleCheck
local GetOptions = ARC.GetOptions

local READY_SOUND_FILES = { 567478, 567409 }
local READY_CHECK_KIT = 8960
local gameSoundMuted = false

local function SetGameSoundMuted(mute)
  if not (MuteSoundFile and UnmuteSoundFile) then return end
  for _, file in ipairs(READY_SOUND_FILES) do
    if mute then MuteSoundFile(file) else UnmuteSoundFile(file) end
  end
  gameSoundMuted = mute
end

local function WantMuted()
  local options = GetOptions()
  return options ~= nil and options.Enabled == true
end

local function SyncGameSound()
  if WantMuted() ~= gameSoundMuted then SetGameSoundMuted(WantMuted()) end
end

ARC.PlayOwnSound = function(id)
  if gameSoundMuted and id == READY_CHECK_KIT then
    SetGameSoundMuted(false)
    PlaySound(id, "Master")
    C_Timer.After(0.5, SyncGameSound)
  else
    PlaySound(id, "Master")
  end
end

ARC.PlayGameSound = function()
  if gameSoundMuted then ARC.PlayOwnSound(READY_CHECK_KIT) end
end

for _, event in ipairs({ "READY_CHECK", "LFG_PROPOSAL_SHOW", "LFG_READY_CHECK_SHOW" }) do
  ARC.On(event, ARC.PlayGameSound)
end

ARC.OnOptionChanged("Enabled", SyncGameSound)
ARC.On("PLAYER_ENTERING_WORLD", function(isLogin, isReload)
  if not (isLogin or isReload) then return end
  -- Muted files can outlive a character switch, so set them both ways on login.
  SetGameSoundMuted(WantMuted())
  AutomaticRoleCheck_Account = AutomaticRoleCheck_Account or {}
  if not AutomaticRoleCheck_Account.SeenSoundNotice then
    AutomaticRoleCheck_Account.SeenSoundNotice = true
    ARC.ShowToast(ARC.Loc("notice_sound"), "info", { sticky = true, width = 350 })
  end
  if LFGListInviteDialog_Show then hooksecurefunc("LFGListInviteDialog_Show", ARC.PlayGameSound) end
end)
