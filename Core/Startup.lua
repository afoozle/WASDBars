local ADDON, ns = ...
local SavedSettings = ns.SavedSettings

-- Loaded last, so it can hand the features' functions straight to the game:
-- connects game events to them and runs the login steps.
local LibEditMode = LibStub("LibEditMode")

local eventFrame = CreateFrame("Frame")
-- event name -> its handler
local eventHandlers = {}

local function listenFor(eventName, handler)
  eventHandlers[eventName] = handler
  eventFrame:RegisterEvent(eventName)
end

local function runEventHandler(_, eventName, ...)
  eventHandlers[eventName](...)
end

-- Saved settings exist from here.
local function loadSavedSettings(addonName)
  if addonName ~= ADDON then
    return
  end
  WASDBarsDB = SavedSettings.fillMissingSettings(WASDBarsDB)
  SavedSettings.removeKeybindCopies(WASDBarsDB)
  ns.db = WASDBarsDB
end

local function buildAddon()
  ns.Keybinds.labelButtonsWithTheirKeys()
  ns.ActionBarCluster.buildActionBarCluster()
  ns.MovementKeys.drawMovementKeys()
  ns.ClusterEditModeElement.addClusterToEditMode()
  ns.MainBarReplacement.keepActionBar2ArtUpToDate()
  ns.MainBarReplacement.addHideBarArtCheckbox()
  ns.OptionsPage.addOptionsPage()
  -- fires when the active layout changes, including at login
  LibEditMode:RegisterCallback("layout", ns.WasdLayoutMode.followActiveLayout)
  ns.WasdLayoutMode.followActiveLayout(ns.EditModeLayouts.findActiveLayoutName())
end

-- Setting WASDBars' temporary keybinds fires this too.
local function followKeybindChanges()
  ns.Keybinds.followSavedKeybinds()
  ns.ActionBarCluster.refreshHotkeys()
  ns.ActionBarCluster.updatePageLabel()
end

local function finishCombat()
  ns.CombatQueue.runWaitingJobs()
  ns.MainBarReplacement.redrawActionBar2ArtIfWaiting()
end

eventFrame:SetScript("OnEvent", runEventHandler)
listenFor("ADDON_LOADED", loadSavedSettings)
listenFor("PLAYER_LOGIN", buildAddon)
listenFor("PLAYER_REGEN_ENABLED", finishCombat)
listenFor("UPDATE_BINDINGS", followKeybindChanges)
listenFor("ACTIONBAR_PAGE_CHANGED", ns.ActionBarCluster.updatePageLabel)
listenFor("EDIT_MODE_LAYOUTS_UPDATED", ns.Setup.offerSetupOrRemindOncePerLogin)

SLASH_WASDBARS1 = "/wasd"
SlashCmdList.WASDBARS = ns.SlashCommands.runSlashCommand
