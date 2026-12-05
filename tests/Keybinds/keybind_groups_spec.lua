local load_addon_file = require("helpers.load_addon_file")

describe("KeybindGroups", function()
  local keybindGroups

  local function listField(group, fieldName)
    local values = {}
    for _, keybind in ipairs(group.keybinds) do
      table.insert(values, keybind[fieldName])
    end
    return values
  end

  local function numbered(prefix, count)
    local names = {}
    for i = 1, count do
      names[i] = prefix .. i
    end
    return names
  end

  before_each(function()
    keybindGroups = load_addon_file("Keybinds/KeybindGroups.lua").KeybindGroups
  end)

  it("never uses a key twice across the groups", function()
    local seen = {}
    for _, group in ipairs(keybindGroups) do
      for _, keybind in ipairs(group.keybinds) do
        assert.is_nil(seen[keybind.key], keybind.key .. " used twice")
        seen[keybind.key] = true
      end
    end
  end)

  it("binds Q E R T F G Z X C V and the mouse side buttons to action buttons 1-12", function()
    assert.equal("WASD keys", keybindGroups[1].name)
    assert.same(numbered("ACTIONBUTTON", 12), listField(keybindGroups[1], "action"))
  end)

  -- C goes to action bar 1's ninth button
  it("binds Shift-C to the character sheet", function()
    assert.equal("character sheet", keybindGroups[2].name)
    assert.same({ { key = "SHIFT-C", action = "TOGGLECHARACTER0", keyLabel = "Shift-C" } }, keybindGroups[2].keybinds)
  end)

  -- the number row is built from action bar 1's keys (KeybindPlan.buildKeybindGroups)
  it("has no number row of its own", function()
    assert.equal(2, #keybindGroups)
  end)
end)
