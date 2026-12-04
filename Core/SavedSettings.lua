local ADDON, ns = ...
local SavedSettings = {}
ns.SavedSettings = SavedSettings

-- Account-wide defaults for WASDBarsDB.
SavedSettings.DEFAULTS = {
  -- Edit Mode layout name -> { point, x, y, scale } (ActionBarCluster/ClusterPositions.lua)
  layouts = {},
  -- character GUID -> true once the first-time setup has been offered on that character
  setupOffered = {},
  -- character GUID -> { layout = name, bar2 = was action bar 2 on } from before setup, for /wasd restore
  restore = {},
  -- action bar 2's Hide Bar Art on the WASDBars layout (MainBarReplacement/MainBarReplacement.lua)
  bar2HideArt = false,
  -- options page (Options/OptionsPage.lua)
  showMovementKeys = true,
  largeHotkeys = true,
}

-- Fills keys missing from savedSettings with the defaults (a new empty table
-- for each table default) and never overwrites a saved value. Returns the
-- saved table, or a new one when savedSettings is nil.
function SavedSettings.fillMissingSettings(savedSettings)
  savedSettings = savedSettings or {}
  for key, defaultValue in pairs(SavedSettings.DEFAULTS) do
    if savedSettings[key] == nil then
      savedSettings[key] = type(defaultValue) == "table" and {} or defaultValue
    end
  end
  return savedSettings
end

-- Up to v1.2 setup saved keybinds and kept copies of the keys from before it
-- (keyCopy in v1.1.0, then keyCopies); the keys now follow the layout instead.
function SavedSettings.removeKeybindCopies(savedSettings)
  savedSettings.keyCopy = nil
  savedSettings.keyCopies = nil
end
