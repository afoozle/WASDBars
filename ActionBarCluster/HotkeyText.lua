local ADDON, ns = ...
local HotkeyText = {}
ns.HotkeyText = HotkeyText

-- This client spells mouse buttons out in hotkey text ("Mouse Button 5");
-- shortens them to "M5", keeping any modifier prefix ("s-Mouse Button 4" -> "s-M4").
function HotkeyText.shortenMouseButtonNames(hotkeyText)
  if type(hotkeyText) ~= "string" then
    return hotkeyText
  end
  return (hotkeyText:gsub("Mouse Button (%d+)", "M%1"):gsub("Middle Mouse", "M3"))
end

local MODIFIER_LABELS = { SHIFT = "Shift", CTRL = "Ctrl", ALT = "Alt", META = "Cmd" }

local function labelModifier(modifier)
  return (MODIFIER_LABELS[modifier] or modifier) .. "-"
end

-- A key as setup and chat name it: "SHIFT-1" -> "Shift-1", "BUTTON4" -> "Mouse Button 4".
function HotkeyText.labelKey(key)
  local label = key:gsub("BUTTON(%d+)$", "Mouse Button %1")
  return (label:gsub("(%u%u+)%-", labelModifier))
end
