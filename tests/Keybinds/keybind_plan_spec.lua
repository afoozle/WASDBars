local load_addon_file = require("helpers.load_addon_file")

describe("KeybindPlan", function()
  local KeybindPlan
  local wasdGroup = {
    name = "WASD keys",
    keybinds = {
      { key = "Q", action = "ACTIONBUTTON1" },
      { key = "E", action = "ACTIONBUTTON2" },
      { key = "BUTTON5", action = "ACTIONBUTTON11", keyLabel = "Mouse front" },
    },
  }
  local numberGroup = {
    name = "number row",
    keybinds = { { key = "1", action = "MULTIACTIONBAR1BUTTON1" }, { key = "2", action = "MULTIACTIONBAR1BUTTON2" } },
  }

  -- { [action] = keys } for every action in currentActions, as GetBindingKey reads them.
  local function readKeysOfEachAction(currentActions)
    local keysOfEachAction = {}
    for key, action in pairs(currentActions) do
      keysOfEachAction[action] = keysOfEachAction[action] or {}
      table.insert(keysOfEachAction[action], key)
    end
    for _, keys in pairs(keysOfEachAction) do
      table.sort(keys)
    end
    return keysOfEachAction
  end

  local function findActionsLosingTheirKey(keybindGroups, currentActions)
    return KeybindPlan.findActionsLosingTheirKey(KeybindPlan.findGroupsToChange(keybindGroups, currentActions), readKeysOfEachAction(currentActions))
  end

  before_each(function()
    local ns = load_addon_file("ActionBarCluster/HotkeyText.lua")
    KeybindPlan = load_addon_file("Keybinds/KeybindPlan.lua", ns).KeybindPlan
  end)

  describe("findGroupsToChange", function()
    local function findWasdChanges(currentActions)
      return KeybindPlan.findGroupsToChange({ wasdGroup }, currentActions)[1]
    end

    it("lists every key with its saved and WASDBars action on a new player's keys", function()
      local groupChanges = findWasdChanges({ Q = "STRAFELEFT", E = "STRAFERIGHT", BUTTON5 = "SHAPESHIFTBUTTON1" })
      assert.same({
        { key = "Q", wantedAction = "ACTIONBUTTON1", currentAction = "STRAFELEFT" },
        { key = "E", wantedAction = "ACTIONBUTTON2", currentAction = "STRAFERIGHT" },
        {
          key = "BUTTON5",
          keyLabel = "Mouse front",
          wantedAction = "ACTIONBUTTON11",
          currentAction = "SHAPESHIFTBUTTON1",
        },
      }, groupChanges.keybindChanges)
    end)

    it("leaves out keys already right", function()
      local groupChanges = findWasdChanges({ Q = "ACTIONBUTTON1", E = "ACTIONBUTTON7" })
      assert.same({ "E", "BUTTON5" }, { groupChanges.keybindChanges[1].key, groupChanges.keybindChanges[2].key })
    end)

    it("shows no current action for unbound keys", function()
      assert.is_nil(findWasdChanges({}).keybindChanges[1].currentAction)
    end)

    it("leaves out groups whose saved keys already match", function()
      local groupsToChange = KeybindPlan.findGroupsToChange(
        { wasdGroup, numberGroup },
        { Q = "ACTIONBUTTON1", E = "ACTIONBUTTON2", BUTTON5 = "ACTIONBUTTON11" }
      )
      assert.equal(1, #groupsToChange)
      assert.equal(numberGroup, groupsToChange[1].group)
    end)
  end)

  describe("findActionsLosingTheirKey", function()
    it("lists actions left with no key, with the keys that did them", function()
      assert.same({
        { action = "REPLY", keyLabels = { "Q" } },
        { action = "TOGGLEAUTORUN", keyLabels = { "Mouse front" } },
      }, findActionsLosingTheirKey({ wasdGroup }, { Q = "REPLY", BUTTON5 = "TOGGLEAUTORUN" }))
    end)

    it("leaves out actions another key still does", function()
      assert.same({}, findActionsLosingTheirKey({ wasdGroup }, { Q = "TURNLEFT", A = "TURNLEFT" }))
    end)

    it("leaves out actions the WASDBars layout puts on another key", function()
      assert.same({}, findActionsLosingTheirKey({ wasdGroup }, { Q = "ACTIONBUTTON2" }))
    end)

    it("groups keys that did the same action", function()
      assert.same({ { action = "JUMP", keyLabels = { "Q", "E" } } }, findActionsLosingTheirKey({ wasdGroup }, { Q = "JUMP", E = "JUMP" }))
    end)

    -- A new player's 1 fires action bar 1's first button, which setup moves to Q.
    it("counts keys across both groups", function()
      assert.same({}, findActionsLosingTheirKey({ wasdGroup, numberGroup }, { ["1"] = "ACTIONBUTTON1", ["2"] = "ACTIONBUTTON2" }))
      assert.same(
        { { action = "EXTRAACTIONBUTTON1", keyLabels = { "2" } } },
        findActionsLosingTheirKey({ wasdGroup, numberGroup }, { ["2"] = "EXTRAACTIONBUTTON1" })
      )
    end)

    it("keeps an action that a key outside both groups still does", function()
      assert.same({}, findActionsLosingTheirKey({ wasdGroup, numberGroup }, { ["1"] = "REPLY", Q = "REPLY", F12 = "REPLY" }))
    end)
  end)

  describe("mapButtonNamesToKeys", function()
    it("names the action bar button each key fires", function()
      assert.same(
        { ActionButton1 = "Q", ActionButton2 = "E", ActionButton11 = "BUTTON5", MultiBarBottomLeftButton1 = "1", MultiBarBottomLeftButton2 = "2" },
        KeybindPlan.mapButtonNamesToKeys({ wasdGroup, numberGroup })
      )
    end)

    it("leaves out keys that fire no action bar button", function()
      local characterSheetGroup = { name = "character sheet", keybinds = { { key = "SHIFT-C", action = "TOGGLECHARACTER0" } } }
      assert.same({}, KeybindPlan.mapButtonNamesToKeys({ characterSheetGroup }))
    end)
  end)

  describe("with action bar 1's keys", function()
    local characterSheetGroup = { name = "character sheet", keybinds = { { key = "SHIFT-C", action = "TOGGLECHARACTER0" } } }
    local fixedGroups = { wasdGroup, characterSheetGroup }
    local defaultKeys = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "=" }

    -- { [button number] = { key } }, one key per button
    local function oneKeyEach(keys)
      local keysOfActionBar1Buttons = {}
      for buttonNumber, key in ipairs(keys) do
        keysOfActionBar1Buttons[buttonNumber] = { key }
      end
      return keysOfActionBar1Buttons
    end

    local function listNumberRow(keybindGroups)
      local keybinds = {}
      for _, keybind in ipairs(keybindGroups[2].keybinds) do
        table.insert(keybinds, keybind.key .. "=" .. keybind.action)
      end
      return keybinds
    end

    describe("buildKeybindGroups", function()
      it("puts the number row between the WASD keys and the character sheet", function()
        local keybindGroups = KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(defaultKeys))
        assert.equal(wasdGroup, keybindGroups[1])
        assert.equal("number row", keybindGroups[2].name)
        assert.equal(characterSheetGroup, keybindGroups[3])
      end)

      it("gives action bar 2 the default number row when action bar 1 has it", function()
        local numberRow = listNumberRow(KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(defaultKeys)))
        assert.equal(12, #numberRow)
        assert.equal("1=MULTIACTIONBAR1BUTTON1", numberRow[1])
        assert.equal("==MULTIACTIONBAR1BUTTON12", numberRow[12])
      end)

      it("gives action bar 2 action bar 1's own keys", function()
        local keys = { "`", "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-" }
        local numberRow = listNumberRow(KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(keys)))
        assert.equal("`=MULTIACTIONBAR1BUTTON1", numberRow[1])
        assert.equal("-=MULTIACTIONBAR1BUTTON12", numberRow[12])
      end)

      it("gives both keys of a button with two", function()
        local numberRow = listNumberRow(KeybindPlan.buildKeybindGroups(fixedGroups, { { "1", "F1" } }))
        assert.same({ "1=MULTIACTIONBAR1BUTTON1", "F1=MULTIACTIONBAR1BUTTON1" }, numberRow)
      end)

      it("gives no key for an unbound button", function()
        local numberRow = listNumberRow(KeybindPlan.buildKeybindGroups(fixedGroups, { {}, { "2" } }))
        assert.same({ "2=MULTIACTIONBAR1BUTTON2" }, numberRow)
      end)

      it("leaves the WASD keys and Shift-C to their own groups", function()
        local numberRow = listNumberRow(KeybindPlan.buildKeybindGroups(fixedGroups, { { "Q", "H" }, { "SHIFT-C" } }))
        assert.same({ "H=MULTIACTIONBAR1BUTTON1" }, numberRow)
      end)
    end)

    describe("findClashes", function()
      it("finds none on the default keys", function()
        assert.same({}, KeybindPlan.findClashes(fixedGroups, oneKeyEach(defaultKeys)))
      end)

      it("lists action bar 1's keys that the fixed groups use, by button", function()
        assert.same(
          { { key = "Q", buttonNumber = 1 }, { key = "SHIFT-C", buttonNumber = 3 } },
          KeybindPlan.findClashes(fixedGroups, { { "Q", "H" }, { "2" }, { "SHIFT-C" } })
        )
      end)
    end)

    describe("describeClashes", function()
      it("says nothing without clashes", function()
        assert.is_nil(KeybindPlan.describeClashes({}))
      end)

      it("names one clash", function()
        assert.equal(
          "Q is on action bar 1 and is a WASDBars key, so on the WASDBars layout action bar 2's button 1 doesn't get it. "
            .. "Give it another key in Key Bindings.",
          KeybindPlan.describeClashes({ { key = "Q", buttonNumber = 1 } })
        )
      end)

      it("names several clashes in one line, each button once", function()
        assert.equal(
          "Q, E and Shift-C are on action bar 1 and are WASDBars keys, so on the WASDBars layout action bar 2's buttons 1 and 3 "
            .. "don't get them. Give them other keys in Key Bindings.",
          KeybindPlan.describeClashes({
            { key = "Q", buttonNumber = 1 },
            { key = "E", buttonNumber = 1 },
            { key = "SHIFT-C", buttonNumber = 3 },
          })
        )
      end)
    end)

    describe("areSameKeybinds", function()
      it("matches the same keys and actions", function()
        local keybindGroups = KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(defaultKeys))
        assert.is_true(KeybindPlan.areSameKeybinds(keybindGroups, KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(defaultKeys))))
      end)

      it("tells a changed key apart", function()
        local keys = { "`", "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-" }
        local keybindGroups = KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(defaultKeys))
        assert.is_false(KeybindPlan.areSameKeybinds(keybindGroups, KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(keys))))
      end)

      it("tells a missing list apart", function()
        assert.is_false(KeybindPlan.areSameKeybinds(nil, KeybindPlan.buildKeybindGroups(fixedGroups, {})))
      end)
    end)

    describe("findUnusualNumberRowKeys", function()
      it("says nothing for the default number row", function()
        assert.is_nil(KeybindPlan.findUnusualNumberRowKeys(KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(defaultKeys))))
      end)

      it("lists action bar 2's keys when they differ", function()
        local keys = { "`", "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-" }
        local numberRowKeys = KeybindPlan.findUnusualNumberRowKeys(KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(keys)))
        assert.same(keys, numberRowKeys)
      end)

      it("lists them when a button has no key", function()
        local keys = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-" }
        assert.same(keys, KeybindPlan.findUnusualNumberRowKeys(KeybindPlan.buildKeybindGroups(fixedGroups, oneKeyEach(keys))))
      end)
    end)
  end)

  describe("nameAction", function()
    local function nameAction(action, formName)
      return KeybindPlan.nameAction(action, formName, "game:" .. action)
    end

    it("names action bar buttons briefly", function()
      assert.equal("Action bar 1 button 7", nameAction("ACTIONBUTTON7"))
      assert.equal("Action bar 2 button 12", nameAction("MULTIACTIONBAR1BUTTON12"))
    end)

    it("names stance bar buttons after their form", function()
      assert.equal(3, KeybindPlan.findStanceButtonNumber("SHAPESHIFTBUTTON3"))
      assert.equal("Cat Form", nameAction("SHAPESHIFTBUTTON3", "Cat Form"))
      assert.equal("Stance bar button 2", nameAction("SHAPESHIFTBUTTON2", nil))
    end)

    it("uses the game's name for anything else", function()
      assert.is_nil(KeybindPlan.findStanceButtonNumber("STRAFELEFT"))
      assert.equal("game:STRAFELEFT", nameAction("STRAFELEFT"))
    end)
  end)
end)
