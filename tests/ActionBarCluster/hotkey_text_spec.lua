local load_addon_file = require("helpers.load_addon_file")

describe("HotkeyText.shortenMouseButtonNames", function()
  local shortenMouseButtonNames

  before_each(function()
    shortenMouseButtonNames = load_addon_file("ActionBarCluster/HotkeyText.lua").HotkeyText.shortenMouseButtonNames
  end)

  it("shortens mouse buttons", function()
    assert.equal("M5", shortenMouseButtonNames("Mouse Button 5"))
    assert.equal("M4", shortenMouseButtonNames("Mouse Button 4"))
    assert.equal("M3", shortenMouseButtonNames("Middle Mouse"))
  end)

  it("keeps modifiers", function()
    assert.equal("s-M4", shortenMouseButtonNames("s-Mouse Button 4"))
  end)

  it("leaves other keys and missing text alone", function()
    assert.equal("Q", shortenMouseButtonNames("Q"))
    assert.is_nil(shortenMouseButtonNames(nil))
  end)
end)

describe("HotkeyText.labelKey", function()
  local labelKey

  before_each(function()
    labelKey = load_addon_file("ActionBarCluster/HotkeyText.lua").HotkeyText.labelKey
  end)

  it("leaves plain keys alone", function()
    assert.equal("Q", labelKey("Q"))
    assert.equal("`", labelKey("`"))
    assert.equal("-", labelKey("-"))
  end)

  it("writes modifiers in words", function()
    assert.equal("Shift-1", labelKey("SHIFT-1"))
    assert.equal("Ctrl-Alt--", labelKey("CTRL-ALT--"))
  end)

  it("names mouse buttons", function()
    assert.equal("Mouse Button 4", labelKey("BUTTON4"))
    assert.equal("Shift-Mouse Button 5", labelKey("SHIFT-BUTTON5"))
  end)
end)
