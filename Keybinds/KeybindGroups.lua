local ADDON, ns = ...

-- The keybinds the addon always sets, as temporary keybinds while on the
-- WASDBars layout; KeybindPlan.buildKeybindGroups adds the number row, from
-- action bar 1's keys. `keyLabel` replaces the game's key name in the setup window.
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
    name = "character sheet",
    keybinds = { { key = "SHIFT-C", action = "TOGGLECHARACTER0", keyLabel = "Shift-C" } },
  },
}
