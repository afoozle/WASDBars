local ADDON, ns = ...
local KeybindGroups = ns.KeybindGroups
local KeybindPlan = ns.KeybindPlan
local HotkeyText = ns.HotkeyText
local Keybinds = {}
ns.Keybinds = Keybinds

-- The setup keys as temporary keybinds (SetOverrideBinding) while on the
-- WASDBars layout: never saved, so the game's own keybinds are never changed,
-- and gone on any other layout. Action bar 2 gets action bar 1's saved keys,
-- read again whenever the saved keybinds change. The game labels buttons with
-- their saved keys only (GetBindingKey ignores temporary keybinds), so while
-- they are set, WASDBars labels each button with the key that fires it.
local keybindOwner = CreateFrame("Frame", "WASDBarsKeybindOwner")
-- the built list that's set (KeybindPlan.buildKeybindGroups), or nil
local setKeybindGroups
-- { [button name] = key } from setKeybindGroups
local keysOfButtonNames = {}
-- the clash chat line shown last this session, so it isn't repeated
local lastClashMessage

-- KeybindPlan's keysOfActionBar1Buttons, from the saved keybinds.
local function readKeysOfActionBar1Buttons()
  local keysOfActionBar1Buttons = {}
  for buttonNumber = 1, 12 do
    keysOfActionBar1Buttons[buttonNumber] = { GetBindingKey("ACTIONBUTTON" .. buttonNumber) }
  end
  return keysOfActionBar1Buttons
end

local function buildKeybindGroups()
  return KeybindPlan.buildKeybindGroups(KeybindGroups, readKeysOfActionBar1Buttons())
end

-- { [key] = action } for every setup key that has one.
local function readCurrentActions(keybindGroups)
  local currentActions = {}
  for _, group in ipairs(keybindGroups) do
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
  local keybindGroups = buildKeybindGroups()
  local groupsToChange = KeybindPlan.findGroupsToChange(keybindGroups, readCurrentActions(keybindGroups))
  local actionsLosingTheirKey = KeybindPlan.findActionsLosingTheirKey(groupsToChange, readKeysOfEachAction(groupsToChange))
  for _, actionLosingItsKey in ipairs(actionsLosingTheirKey) do
    actionLosingItsKey.actionName = Keybinds.nameAction(actionLosingItsKey.action)
  end
  return actionsLosingTheirKey
end

-- Action bar 2's keys for the setup window when they aren't 1-9, 0, - and =, or nil.
function Keybinds.findUnusualNumberRowKeyLabels()
  local numberRowKeys = KeybindPlan.findUnusualNumberRowKeys(buildKeybindGroups())
  if not numberRowKeys then
    return nil
  end
  local keyLabels = {}
  for i, key in ipairs(numberRowKeys) do
    keyLabels[i] = HotkeyText.labelKey(key)
  end
  return keyLabels
end

-- After the game's UpdateHotkeys. A button WASDBars sets no key for keeps the game's label.
local function labelButtonWithItsKey(button)
  local key = keysOfButtonNames[button:GetName()]
  if key then
    button.HotKey:SetText(GetBindingText(key, 1))
    button.HotKey:Show()
  end
end

-- Action bar 1's and action bar 2's buttons, which WASDBars labels.
local function listLabelledButtons()
  local buttons = {}
  for buttonNumber = 1, 12 do
    table.insert(buttons, _G["ActionButton" .. buttonNumber])
    table.insert(buttons, _G["MultiBarBottomLeftButton" .. buttonNumber])
  end
  return buttons
end

-- The game's UPDATE_BINDINGS alone leaves the saved keys showing.
local function refreshButtonLabels()
  for _, button in ipairs(listLabelledButtons()) do
    button:UpdateHotkeys(button.buttonType)
  end
end

local function sayClashesOncePerSession()
  local clashMessage = KeybindPlan.describeClashes(KeybindPlan.findClashes(KeybindGroups, readKeysOfActionBar1Buttons()))
  if clashMessage and clashMessage ~= lastClashMessage then
    ns.ChatMessages.printMessage(clashMessage)
  end
  lastClashMessage = clashMessage
end

local function setTemporaryKeybinds()
  -- before the comparison: a clashing key leaves the built list unchanged
  sayClashesOncePerSession()
  local keybindGroups = buildKeybindGroups()
  if KeybindPlan.areSameKeybinds(setKeybindGroups, keybindGroups) then
    return
  end
  setKeybindGroups = keybindGroups
  keysOfButtonNames = KeybindPlan.mapButtonNamesToKeys(keybindGroups)
  ClearOverrideBindings(keybindOwner)
  for _, group in ipairs(keybindGroups) do
    for _, keybind in ipairs(group.keybinds) do
      SetOverrideBinding(keybindOwner, false, keybind.key, keybind.action)
    end
  end
  refreshButtonLabels()
end

local function clearTemporaryKeybinds()
  setKeybindGroups = nil
  keysOfButtonNames = {}
  ClearOverrideBindings(keybindOwner)
  refreshButtonLabels()
end

-- At login, before the cluster hooks the same buttons: hooks run in the order
-- they're added, so the cluster then restyles the label and shortens
-- "Mouse Button 5" to M5.
function Keybinds.labelButtonsWithTheirKeys()
  for _, button in ipairs(listLabelledButtons()) do
    hooksecurefunc(button, "UpdateHotkeys", labelButtonWithItsKey)
  end
end

-- Both directions share one combat queue job name, so only the last one asked for runs.
function Keybinds.setKeybindsForWasdLayout()
  ns.CombatQueue.runOutOfCombat("keybinds", setTemporaryKeybinds)
end

function Keybinds.clearKeybindsForWasdLayout()
  ns.CombatQueue.runOutOfCombat("keybinds", clearTemporaryKeybinds)
end

-- On UPDATE_BINDINGS, which setting the temporary keybinds fires too:
-- setTemporaryKeybinds sets them only if action bar 1's keys changed them.
function Keybinds.followSavedKeybinds()
  if setKeybindGroups then
    Keybinds.setKeybindsForWasdLayout()
  end
end

function Keybinds.nameAction(action)
  local formName = findFormName(KeybindPlan.findStanceButtonNumber(action))
  return KeybindPlan.nameAction(action, formName, GetBindingName(action))
end
