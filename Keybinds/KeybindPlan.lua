local ADDON, ns = ...
local KeybindPlan = {}
ns.KeybindPlan = KeybindPlan

-- "Action" is what a key does (the game calls it a command).
-- currentActions: { [key] = action } for every setup key with a saved keybind (Keybinds.lua).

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
