local ADDON, ns = ...
local HotkeyText = ns.HotkeyText
local KeybindPlan = {}
ns.KeybindPlan = KeybindPlan

-- "Action" is what a key does (the game calls it a command).
-- currentActions: { [key] = action } for every setup key with a saved keybind (Keybinds.lua).
-- fixedGroups: KeybindGroups, the keys WASDBars always sets.
-- keysOfActionBar1Buttons: { [button number 1-12] = { every key saved for that button } }.

local ACTION_BAR_BUTTON_COUNT = 12
-- action bar 1's keys out of the box
local DEFAULT_NUMBER_ROW_KEYS = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "=" }

-- { group, keybindChanges = { { key, keyLabel, wantedAction, currentAction } } }.
-- Keys already right are left out; currentAction is nil for an unbound key.
local function findGroupChanges(group, currentActions)
  local groupChanges = { group = group, keybindChanges = {} }
  for _, keybind in ipairs(group.keybinds) do
    local currentAction = currentActions[keybind.key]
    if currentAction ~= keybind.action then
      table.insert(groupChanges.keybindChanges, {
        key = keybind.key,
        keyLabel = keybind.keyLabel,
        wantedAction = keybind.action,
        currentAction = currentAction,
      })
    end
  end
  return groupChanges
end

-- The groups with keys whose saved keybind differs from what they do on the
-- WASDBars layout, with those keys' changes.
function KeybindPlan.findGroupsToChange(keybindGroups, currentActions)
  local groupsToChange = {}
  for _, group in ipairs(keybindGroups) do
    local groupChanges = findGroupChanges(group, currentActions)
    if #groupChanges.keybindChanges > 0 then
      table.insert(groupsToChange, groupChanges)
    end
  end
  return groupsToChange
end

local function doesActionKeepAKey(action, keysOfEachAction, keysSetupWillChange)
  for _, key in ipairs(keysOfEachAction[action] or {}) do
    if not keysSetupWillChange[key] then
      return true
    end
  end
  return false
end

-- Actions with no key at all while on the WASDBars layout, with the
-- keys that did them, e.g. { { action = "REPLY", keyLabels = { "R" } } }, in
-- change order. keysOfEachAction: { [action] = every key bound to it now }.
function KeybindPlan.findActionsLosingTheirKey(groupsToChange, keysOfEachAction)
  local keybindChanges, keysSetupWillChange, actionsSetupWillBind = {}, {}, {}
  for _, groupChanges in ipairs(groupsToChange) do
    for _, keybindChange in ipairs(groupChanges.keybindChanges) do
      table.insert(keybindChanges, keybindChange)
      keysSetupWillChange[keybindChange.key] = true
      actionsSetupWillBind[keybindChange.wantedAction] = true
    end
  end
  local actionsLosingTheirKey, entriesByAction = {}, {}
  for _, keybindChange in ipairs(keybindChanges) do
    local action = keybindChange.currentAction
    if action and not actionsSetupWillBind[action] and not doesActionKeepAKey(action, keysOfEachAction, keysSetupWillChange) then
      if not entriesByAction[action] then
        entriesByAction[action] = { action = action, keyLabels = {} }
        table.insert(actionsLosingTheirKey, entriesByAction[action])
      end
      table.insert(entriesByAction[action].keyLabels, keybindChange.keyLabel or keybindChange.key)
    end
  end
  return actionsLosingTheirKey
end

-- The action bar button an action fires, by frame name, or nil.
local function findButtonName(action)
  local buttonNumber = action:match("^ACTIONBUTTON(%d+)$")
  if buttonNumber then
    return "ActionButton" .. buttonNumber
  end
  buttonNumber = action:match("^MULTIACTIONBAR1BUTTON(%d+)$")
  return buttonNumber and "MultiBarBottomLeftButton" .. buttonNumber
end

-- { [button name] = key } for every setup key that fires an action bar button,
-- for labelling the buttons with the key that fires them.
function KeybindPlan.mapButtonNamesToKeys(keybindGroups)
  local keysOfButtonNames = {}
  for _, group in ipairs(keybindGroups) do
    for _, keybind in ipairs(group.keybinds) do
      local buttonName = findButtonName(keybind.action)
      if buttonName then
        keysOfButtonNames[buttonName] = keybind.key
      end
    end
  end
  return keysOfButtonNames
end

-- { [key] = true } for every key of the fixed groups.
local function findFixedKeys(fixedGroups)
  local fixedKeys = {}
  for _, group in ipairs(fixedGroups) do
    for _, keybind in ipairs(group.keybinds) do
      fixedKeys[keybind.key] = true
    end
  end
  return fixedKeys
end

-- Action bar 2's button n with every key of action bar 1's button n, except the fixed groups' keys.
local function buildNumberRow(fixedKeys, keysOfActionBar1Buttons)
  local numberRow = { name = "number row", keybinds = {} }
  for buttonNumber = 1, ACTION_BAR_BUTTON_COUNT do
    for _, key in ipairs(keysOfActionBar1Buttons[buttonNumber] or {}) do
      if not fixedKeys[key] then
        table.insert(numberRow.keybinds, { key = key, action = "MULTIACTIONBAR1BUTTON" .. buttonNumber })
      end
    end
  end
  return numberRow
end

-- Every keybind WASDBars sets on its layout: the fixed groups, with the number
-- row second (after the WASD keys).
function KeybindPlan.buildKeybindGroups(fixedGroups, keysOfActionBar1Buttons)
  local keybindGroups = { unpack(fixedGroups) }
  table.insert(keybindGroups, 2, buildNumberRow(findFixedKeys(fixedGroups), keysOfActionBar1Buttons))
  return keybindGroups
end

-- { { key, buttonNumber } } for each of action bar 1's keys that a fixed group
-- uses, so action bar 2 doesn't get it; in button order.
function KeybindPlan.findClashes(fixedGroups, keysOfActionBar1Buttons)
  local fixedKeys, clashes = findFixedKeys(fixedGroups), {}
  for buttonNumber = 1, ACTION_BAR_BUTTON_COUNT do
    for _, key in ipairs(keysOfActionBar1Buttons[buttonNumber] or {}) do
      if fixedKeys[key] then
        table.insert(clashes, { key = key, buttonNumber = buttonNumber })
      end
    end
  end
  return clashes
end

-- "Q", "Q and E", "Q, E and R"
local function joinWithAnd(words)
  if #words == 1 then
    return words[1]
  end
  return table.concat(words, ", ", 1, #words - 1) .. " and " .. words[#words]
end

local ONE_CLASH = "%s is on action bar 1 and is a WASDBars key, so on the WASDBars layout action bar 2's button %s doesn't get it. "
  .. "Give it another key in Key Bindings."
local SEVERAL_CLASHES = "%s are on action bar 1 and are WASDBars keys, so on the WASDBars layout action bar 2's %s%s don't get them. "
  .. "Give them other keys in Key Bindings."

-- The chat line for the clashes, or nil without any.
function KeybindPlan.describeClashes(clashes)
  local keyLabels, buttonNumbers, isButtonNamed = {}, {}, {}
  for _, clash in ipairs(clashes) do
    table.insert(keyLabels, HotkeyText.labelKey(clash.key))
    if not isButtonNamed[clash.buttonNumber] then
      isButtonNamed[clash.buttonNumber] = true
      table.insert(buttonNumbers, tostring(clash.buttonNumber))
    end
  end
  if #clashes == 0 then
    return nil
  elseif #clashes == 1 then
    return ONE_CLASH:format(keyLabels[1], buttonNumbers[1])
  end
  local buttonWords = #buttonNumbers == 1 and "button " or "buttons "
  return SEVERAL_CLASHES:format(joinWithAnd(keyLabels), buttonWords, joinWithAnd(buttonNumbers))
end

-- "Q=ACTIONBUTTON1;E=ACTIONBUTTON2;…", in group order.
local function listKeybinds(keybindGroups)
  local keybinds = {}
  for _, group in ipairs(keybindGroups) do
    for _, keybind in ipairs(group.keybinds) do
      table.insert(keybinds, keybind.key .. "=" .. keybind.action)
    end
  end
  return table.concat(keybinds, ";")
end

-- Whether two built lists set the same keys to the same actions; false if either is nil.
function KeybindPlan.areSameKeybinds(keybindGroups, otherKeybindGroups)
  return keybindGroups ~= nil and otherKeybindGroups ~= nil and listKeybinds(keybindGroups) == listKeybinds(otherKeybindGroups)
end

-- Action bar 2's keys from a built list, in button order, unless they are
-- exactly 1-9, 0, - and =; then nil.
function KeybindPlan.findUnusualNumberRowKeys(keybindGroups)
  local numberRowKeys, isDefault = {}, true
  for i, keybind in ipairs(keybindGroups[2].keybinds) do
    numberRowKeys[i] = keybind.key
    isDefault = isDefault and keybind.key == DEFAULT_NUMBER_ROW_KEYS[i] and keybind.action == "MULTIACTIONBAR1BUTTON" .. i
  end
  if isDefault and #numberRowKeys == #DEFAULT_NUMBER_ROW_KEYS then
    return nil
  end
  return numberRowKeys
end

-- The stance bar button an action fires, or nil.
function KeybindPlan.findStanceButtonNumber(action)
  return tonumber(action:match("^SHAPESHIFTBUTTON(%d+)$"))
end

-- A short, plain name for an action, for the setup window.
-- formName: the stance button's form, or nil if unknown (for example the
-- account-wide stance keys on a class without those forms).
-- gameActionName: the game's own name for it (GetBindingName).
function KeybindPlan.nameAction(action, formName, gameActionName)
  local actionButtonNumber = action:match("^ACTIONBUTTON(%d+)$")
  if actionButtonNumber then
    return "Action bar 1 button " .. actionButtonNumber
  end
  actionButtonNumber = action:match("^MULTIACTIONBAR1BUTTON(%d+)$")
  if actionButtonNumber then
    return "Action bar 2 button " .. actionButtonNumber
  end
  local stanceButtonNumber = KeybindPlan.findStanceButtonNumber(action)
  if stanceButtonNumber then
    return formName or ("Stance bar button " .. stanceButtonNumber)
  end
  return gameActionName
end
