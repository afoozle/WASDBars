local load_addon_file = require("helpers.load_addon_file")

describe("PageText.describePage", function()
  local describePage

  before_each(function()
    local ns = load_addon_file("ActionBarCluster/HotkeyText.lua")
    describePage = load_addon_file("ActionBarCluster/PageText.lua", ns).PageText.describePage
  end)

  it("says nothing on page 1", function()
    assert.is_nil(describePage(1, "SHIFT-1"))
  end)

  it("names the page and the key back to page 1", function()
    assert.equal("Page 4 · Shift-1 for page 1", describePage(4, "SHIFT-1"))
  end)

  it("explains the page when no key goes back to page 1", function()
    assert.equal("Page 4: stances won't change these buttons", describePage(4, nil))
  end)
end)
