local ADDON, ns = ...

-- The only keybinds the addon ever sets, as temporary keybinds while on the
-- WASDBars layout. `keyLabel` replaces the game's key name in the setup window.
ns.KeybindGroups = {
  {
    name = "WASD keys",
    keybinds = {
      { key = "Q", action = "ACTIONBUTTON1" },
      { key = "E", action = "ACTIONBUTTON2" },
      { key = "R", action = "ACTIONBUTTON3" },
      { key = "T", action = "ACTIONBUTTON4" },
      { key = "F", action = "ACTIONBUTTON5" },
      { key = "G", action = "ACTIONBUTTON6" },
      { key = "Z", action = "ACTIONBUTTON7" },
      { key = "X", action = "ACTIONBUTTON8" },
      { key = "C", action = "ACTIONBUTTON9" },
      { key = "V", action = "ACTIONBUTTON10" },
      { key = "BUTTON5", action = "ACTIONBUTTON11", keyLabel = "Mouse front" },
      { key = "BUTTON4", action = "ACTIONBUTTON12", keyLabel = "Mouse back" },
    },
  },
  {
    name = "number row",
    keybinds = {},
  },
  {
    name = "character sheet",
    keybinds = { { key = "SHIFT-C", action = "TOGGLECHARACTER0", keyLabel = "Shift-C" } },
  },
}

-- 1-9, 0, - and = fire action bar 2's buttons 1-12
for i, key in ipairs({ "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "=" }) do
  table.insert(ns.KeybindGroups[2].keybinds, { key = key, action = "MULTIACTIONBAR1BUTTON" .. i })
end
