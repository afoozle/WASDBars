local ADDON, ns = ...
local KeybindGroups = ns.KeybindGroups
local KeybindPlan = ns.KeybindPlan
local Keybinds = {}
ns.Keybinds = Keybinds

-- The setup keys as temporary keybinds (SetOverrideBinding) while on the
-- WASDBars layout: never saved, so the game's own keybinds are never changed,
-- and gone on any other layout. The game labels buttons with their saved keys
-- only (GetBindingKey ignores temporary keybinds), so while they are set,
-- WASDBars labels each button with the key that fires it.
local keybindOwner = CreateFrame("Frame", "WASDBarsKeybindOwner")
local keysOfButtonNames = KeybindPlan.mapButtonNamesToKeys(KeybindGroups)
local areTemporaryKeybindsSet = false

-- { [key] = action } for every setup key that has one.
local function readCurrentActions()
  local currentActions = {}
  for _, group in ipairs(KeybindGroups) do
    for _, keybind in ipairs(group.keybinds) do
      local action = GetBindingAction(keybind.key)
      if action ~= "" then
        currentActions[keybind.key] = action
      end
    end
  end
  return currentActions
end

-- { [action] = every key saved for it }, for the actions whose key the WASDBars layout takes.
local function readKeysOfEachAction(groupsToChange)
  local keysOfEachAction = {}
  for _, groupChanges in ipairs(groupsToChange) do
    for _, keybindChange in ipairs(groupChanges.keybindChanges) do
      local action = keybindChange.currentAction
      if action and not keysOfEachAction[action] then
        keysOfEachAction[action] = { GetBindingKey(action) }
      end
    end
  end
  return keysOfEachAction
end

-- The form's spell ID is the fourth return.
local function findFormName(stanceButtonNumber)
  if not stanceButtonNumber then
    return nil
  end
  local spellId = select(4, GetShapeshiftFormInfo(stanceButtonNumber))
  return spellId and C_Spell.GetSpellName(spellId)
end

-- KeybindPlan.findActionsLosingTheirKey, from the saved keybinds, with each
-- action's name for the setup window.
function Keybinds.findActionsLosingTheirKey()
  local groupsToChange = KeybindPlan.findGroupsToChange(KeybindGroups, readCurrentActions())
  local actionsLosingTheirKey = KeybindPlan.findActionsLosingTheirKey(groupsToChange, readKeysOfEachAction(groupsToChange))
  for _, actionLosingItsKey in ipairs(actionsLosingTheirKey) do
    actionLosingItsKey.actionName = Keybinds.nameAction(actionLosingItsKey.action)
  end
  return actionsLosingTheirKey
end

-- After the game's UpdateHotkeys.
local function labelButtonWithItsKey(button)
  if areTemporaryKeybindsSet then
    button.HotKey:SetText(GetBindingText(keysOfButtonNames[button:GetName()], 1))
    button.HotKey:Show()
  end
end

-- The game's UPDATE_BINDINGS alone leaves the saved keys showing.
local function refreshButtonLabels()
  for buttonName in pairs(keysOfButtonNames) do
    local button = _G[buttonName]
    button:UpdateHotkeys(button.buttonType)
  end
end

local function setTemporaryKeybinds()
  areTemporaryKeybindsSet = true
  ClearOverrideBindings(keybindOwner)
  for _, group in ipairs(KeybindGroups) do
    for _, keybind in ipairs(group.keybinds) do
      SetOverrideBinding(keybindOwner, false, keybind.key, keybind.action)
    end
  end
  refreshButtonLabels()
end

local function clearTemporaryKeybinds()
  areTemporaryKeybindsSet = false
  ClearOverrideBindings(keybindOwner)
  refreshButtonLabels()
end

-- At login, before the cluster hooks the same buttons: hooks run in the order
-- they're added, so the cluster then restyles the label and shortens
-- "Mouse Button 5" to M5.
function Keybinds.labelButtonsWithTheirKeys()
  for buttonName in pairs(keysOfButtonNames) do
    hooksecurefunc(_G[buttonName], "UpdateHotkeys", labelButtonWithItsKey)
  end
end

-- Both directions share one combat queue job name, so only the last one asked for runs.
function Keybinds.setKeybindsForWasdLayout()
  ns.CombatQueue.runOutOfCombat("keybinds", setTemporaryKeybinds)
end

function Keybinds.clearKeybindsForWasdLayout()
  ns.CombatQueue.runOutOfCombat("keybinds", clearTemporaryKeybinds)
end

function Keybinds.nameAction(action)
  local formName = findFormName(KeybindPlan.findStanceButtonNumber(action))
  return KeybindPlan.nameAction(action, formName, GetBindingName(action))
end
