local ADDON, ns = ...
local SetupWindow = {}
ns.SetupWindow = SetupWindow

-- The window listing every change setup will make, and the "Reload to finish"
-- window after it. Set up runs the changes; Not now,
-- the close button and Escape do nothing.
local WINDOW_WIDTH, PADDING, INDENT = 660, 18, 16
local GOLD, ORANGE, WHITE = { 1, 0.82, 0 }, { 1, 0.5, 0.25 }, { 1, 1, 1 }
-- Media/KeyPicture.png, drawn from docs/images/key-picture.svg; shown at half its size
local KEY_PICTURE_PATH = "Interface\\AddOns\\WASDBars\\Media\\KeyPicture.png"
local KEY_PICTURE_WIDTH, KEY_PICTURE_HEIGHT = 560, 280
-- the lost keys' table: the key column's width
local LOST_KEY_COLUMN_WIDTH = 80

local setupWindow
-- runs when Set up is clicked
local onSetUpClicked

local function runSetUp()
  local runSetUpNow = onSetUpClicked
  setupWindow:Hide()
  runSetUpNow()
end

local function hideSetupWindow()
  setupWindow:Hide()
end

local function createButton(parent, text, onClick)
  local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
  button:SetSize(120, 24)
  button:SetText(text)
  button:SetScript("OnClick", onClick)
  return button
end

local function createSetupWindow()
  local window = CreateFrame("Frame", "WASDBarsSetupWindow", UIParent, "BasicFrameTemplateWithInset")
  window:SetSize(WINDOW_WIDTH, 200)
  window:SetPoint("TOP", 0, -135)
  window:SetFrameStrata("DIALOG")
  window:SetToplevel(true)
  window:EnableMouse(true)
  window:SetMovable(true)
  window:SetClampedToScreen(true)
  window:RegisterForDrag("LeftButton")
  window:SetScript("OnDragStart", window.StartMoving)
  window:SetScript("OnDragStop", window.StopMovingOrSizing)
  window:Hide()
  -- Escape closes it, like the game's own windows
  table.insert(UISpecialFrames, window:GetName())
  window.TitleText:SetText("Set up WASDBars")
  window.fontStrings = {}
  window.keyPicture = window:CreateTexture(nil, "ARTWORK")
  window.keyPicture:SetTexture(KEY_PICTURE_PATH)
  window.keyPicture:SetSize(KEY_PICTURE_WIDTH, KEY_PICTURE_HEIGHT)
  createButton(window, "Set up", runSetUp):SetPoint("BOTTOMRIGHT", window, "BOTTOM", -6, 14)
  createButton(window, "Not now", hideSetupWindow):SetPoint("BOTTOMLEFT", window, "BOTTOM", 6, 14)
  return window
end

-- the next line's number and how far down the window it goes, while the window is filled
local lineCount, nextLineY

-- Places text at the next line's height, reusing the window's font strings.
-- indent: from the window's left padding.
local function placeText(fontName, text, indent, width, color)
  lineCount = lineCount + 1
  local fontString = setupWindow.fontStrings[lineCount] or setupWindow:CreateFontString(nil, "OVERLAY")
  setupWindow.fontStrings[lineCount] = fontString
  fontString:SetFontObject(fontName)
  fontString:SetJustifyH("LEFT")
  fontString:SetWidth(width)
  fontString:ClearAllPoints()
  fontString:SetPoint("TOPLEFT", PADDING + indent, -nextLineY)
  fontString:SetText(text)
  fontString:SetTextColor(unpack(color or WHITE))
  fontString:Show()
  return fontString
end

-- Places a line below the last one.
local function addText(fontName, text, indent, spaceAfter, color)
  local fontString = placeText(fontName, text, indent, WINDOW_WIDTH - 2 * PADDING - indent, color)
  nextLineY = nextLineY + fontString:GetStringHeight() + spaceAfter
end

local function addLine(fontName, text, spaceAfter, color)
  addText(fontName, text, INDENT, spaceAfter, color)
end

-- color: GOLD unless given.
local function addHeading(text, color)
  addText("GameFontNormalLarge", text, 0, 6, color or GOLD)
end

-- For a first setup, before the changes: what WASDBars is and what's safe.
local function addIntroduction()
  addHeading("Your action bar, shaped like your keyboard.")
  addText(
    "GameFontHighlight",
    "WASDBars moves your main action bar around W, A, S and D, so your main abilities are at your fingertips, in every form or stance.",
    0,
    6
  )
  addText(
    "GameFontHighlight",
    "It all lives in a new Edit Mode layout, and you opt in per character. Its key bindings are temporary, "
      .. "so you can go back any time you want with /wasd restore.",
    0,
    12
  )
end

-- changeTexts: one line per change.
local function addChangeLines(changeTexts)
  addHeading("What changes")
  for i, changeText in ipairs(changeTexts) do
    local spaceAfter = i == #changeTexts and 14 or 4
    addLine("GameFontHighlight", "- " .. changeText, spaceAfter)
  end
end

-- A first setup also binds the character sheet, which isn't a layout step.
local function listFirstSetupChanges(neededLayoutStepTexts)
  local changeTexts = {}
  for i, stepText in ipairs(neededLayoutStepTexts) do
    changeTexts[i] = stepText
  end
  table.insert(changeTexts, "Bind your character sheet to Shift-C")
  return changeTexts
end

-- One lost hotkey at the next line's height: the key, then what it did.
-- Returns how tall it is.
local function placeLostKey(actionLosingItsKey, indent, width)
  local keyText = placeText("GameFontNormal", table.concat(actionLosingItsKey.keyLabels, ", "), indent, LOST_KEY_COLUMN_WIDTH, GOLD)
  local actionIndent = indent + LOST_KEY_COLUMN_WIDTH + 8
  local actionText = placeText("GameFontHighlight", actionLosingItsKey.actionName, actionIndent, width - LOST_KEY_COLUMN_WIDTH - 8)
  return math.max(keyText:GetStringHeight(), actionText:GetStringHeight())
end

-- Two side-by-side lists, read down the left one first.
local function addLostKeyTable(actionsLosingTheirKey)
  local rowCount = math.ceil(#actionsLosingTheirKey / 2)
  local columnWidth = (WINDOW_WIDTH - 2 * PADDING - INDENT) / 2
  for row = 1, rowCount do
    local height = placeLostKey(actionsLosingTheirKey[row], INDENT, columnWidth - 12)
    local rightActionLosingItsKey = actionsLosingTheirKey[row + rowCount]
    if rightActionLosingItsKey then
      height = math.max(height, placeLostKey(rightActionLosingItsKey, INDENT + columnWidth, columnWidth - 12))
    end
    nextLineY = nextLineY + height + 3
  end
end

local function addKeyPicture()
  setupWindow.keyPicture:ClearAllPoints()
  setupWindow.keyPicture:SetPoint("TOP", 0, -nextLineY)
  setupWindow.keyPicture:Show()
  nextLineY = nextLineY + KEY_PICTURE_HEIGHT + 14
end

local function addKeybindLines(actionsLosingTheirKey)
  addHeading("Your new hotkeys will look like this:")
  addKeyPicture()
  -- the picture shows 1 to = on action bar 2, which is right only for action bar 1's default keys
  local numberRowKeyLabels = ns.Keybinds.findUnusualNumberRowKeyLabels()
  if numberRowKeyLabels then
    addText("GameFontHighlight", "Action bar 2 uses your action bar 1 keys: " .. table.concat(numberRowKeyLabels, ", "), 0, 14)
  end
  if #actionsLosingTheirKey > 0 then
    addHeading("You will lose the following hotkey binds:", ORANGE)
    addLostKeyTable(actionsLosingTheirKey)
    nextLineY = nextLineY + 4
    addText("GameFontDisableSmall", "Give them another key in Key Bindings if you use them.", 0, 8)
  end
end

-- neededLayoutStepTexts: SetupSteps.describeLayoutStep for each step;
-- actionsLosingTheirKey: Keybinds.findActionsLosingTheirKey, or nil to leave
-- out the Keys heading. Shown again, it is filled with the new changes.
function SetupWindow.showSetupChanges(neededLayoutStepTexts, actionsLosingTheirKey, runSetup)
  setupWindow = setupWindow or createSetupWindow()
  lineCount, nextLineY = 0, 34
  setupWindow.keyPicture:Hide()
  -- the keys are listed only for a first setup, which is when the introduction is needed too
  if actionsLosingTheirKey then
    addIntroduction()
    addChangeLines(listFirstSetupChanges(neededLayoutStepTexts))
  elseif #neededLayoutStepTexts > 0 then
    addChangeLines(neededLayoutStepTexts)
  end
  if actionsLosingTheirKey then
    addKeybindLines(actionsLosingTheirKey)
  end
  for i = lineCount + 1, #setupWindow.fontStrings do
    setupWindow.fontStrings[i]:Hide()
  end
  setupWindow:SetHeight(nextLineY + 48)
  onSetUpClicked = runSetup
  setupWindow:Show()
end

-- After setup or restore has switched or changed the layout: applying it from
-- addon code taints the game's bar code (the stance bar is blocked in combat)
-- until a reload.
-- Addons can't reload the UI themselves on this client (ReloadUI is
-- protected), but a secure button running the /reload macro can, when the
-- player clicks it. It holds a protected button, so this frame is its own
-- (not the setup window, which Escape and dragging would have to move in
-- combat), is only shown out of combat, and has no close button.
local reloadFrame

-- Drawn like the game's own popups, which have no close button corner.
local function createReloadFrame()
  local frame = CreateFrame("Frame", "WASDBarsReloadFrame", UIParent)
  CreateFrame("Frame", nil, frame, "DialogBorderTemplate")
  frame:SetSize(320, 84)
  frame:SetPoint("TOP", 0, -135)
  frame:SetFrameStrata("DIALOG")
  frame:SetToplevel(true)
  frame:EnableMouse(true)
  frame:Hide()
  frame.text = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  frame.text:SetPoint("TOP", 0, -20)

  local reloadButton = CreateFrame("Button", "WASDBarsReloadButton", frame, "SecureActionButtonTemplate, UIPanelButtonTemplate")
  reloadButton:SetSize(160, 24)
  reloadButton:SetPoint("BOTTOM", 0, 14)
  reloadButton:SetText("Reload to finish")
  reloadButton:SetAttribute("type", "macro")
  reloadButton:SetAttribute("macrotext", "/reload")
  reloadButton:RegisterForClicks("AnyUp", "AnyDown")
  return frame
end

local function showReloadFrame(whatWasDone)
  reloadFrame = reloadFrame or createReloadFrame()
  reloadFrame.text:SetText("WASDBars: " .. whatWasDone .. ". Reload the UI to finish.")
  reloadFrame:Show()
end

-- whatWasDone: "Set up" or "Restored".
function SetupWindow.askForReload(whatWasDone)
  ns.CombatQueue.runOutOfCombat("reload-prompt", function()
    showReloadFrame(whatWasDone)
  end)
end
