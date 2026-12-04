local ADDON, ns = ...
local RestoreSteps = ns.RestoreSteps
local Restore = {}
ns.Restore = Restore

-- /wasd restore: back to the character's layout and action bar 2 from before
-- setup. Leaving the WASDBars layout puts the keys back too.
local RESTORE_POPUP = "WASDBARS_RESTORE"

-- Restore always switches the layout, so it asks for a reload like setup.
local function finishRestore()
  ns.ChatMessages.printMessage("Restored. You can delete the WASDBars layout in Edit Mode whenever you like. " .. "Type /wasd setup to set it up again.")
  ns.SetupWindow.askForReload("Restored")
end

-- restoreChoice: { layout, bar2 }, from askToRestore.
local function restoreLayout(_, restoreChoice)
  if ns.SetupGuards.refuseLayoutChange("restore", "restore") then
    return
  end
  ns.EditModeLayouts.switchToLayout(restoreChoice.layout)
  if restoreChoice.bar2 then
    ns.MainBarReplacement.turnOnActionBar2()
  else
    ns.MainBarReplacement.turnOffActionBar2()
  end
  ns.db.restore[UnitGUID("player")] = nil
  finishRestore()
end

StaticPopupDialogs[RESTORE_POPUP] = {
  text = "Restore this character's old action bars?\n\n%s\n\nYour other characters keep WASDBars.\nType /wasd setup any time to bring it back.",
  button1 = "Restore",
  button2 = "Keep WASDBars",
  OnAccept = restoreLayout,
  timeout = 0,
  whileDead = true,
  hideOnEscape = true,
}

-- /wasd restore and the Restore button.
function Restore.askToRestore()
  if ns.SetupGuards.refuseLayoutChange("restore", "restore") then
    return
  end
  local restorePoint = ns.db.restore[UnitGUID("player")]
  if not restorePoint then
    ns.ChatMessages.printMessage("Nothing to restore on this character.")
    return
  end
  local layoutToRestore, isSavedLayoutMissing =
    RestoreSteps.findLayoutToRestore(ns.EditModeLayouts.loadAllLayouts(), restorePoint, Enum.EditModeLayoutType.Preset)
  local restoreLines = RestoreSteps.describeRestore(layoutToRestore, isSavedLayoutMissing, restorePoint)
  StaticPopup_Show(RESTORE_POPUP, table.concat(restoreLines, "\n\n"), nil, { layout = layoutToRestore, bar2 = restorePoint.bar2 })
end
