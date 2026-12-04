## REMOVED Requirements

### Requirement: Layout positions
**Reason:** Action Bar 2 is placed once, when the layout is made; a later check fought the player's own moves and characters whose action bar 1 sits a little differently.
**Migration:** "Layout positions on a new layout".

### Requirement: One setup window
**Reason:** Keys are no longer a separate step; they come with the layout.
**Migration:** "Setup window".

### Requirement: First-time offer
**Reason:** The offer no longer looks at keys.
**Migration:** "First-time offer for the layout".

### Requirement: Restore
**Reason:** There are no saved keys to put back.
**Migration:** "Restore the layout"; players from v1.2 restore their keys before updating (changelog).

### Requirement: Reload after setup and restore
**Reason:** Setup no longer has a keys-only case.
**Migration:** "Reload to finish".

## ADDED Requirements

### Requirement: Layout positions on a new layout
When setup creates "WASDBars" it SHALL put Action Bar 2 exactly on Action Bar 1 (first button on first button), the WASD cluster at the bottom left, and the chat window just above the cluster. Later runs SHALL NOT move Action Bar 2, the cluster or the chat window.

#### Scenario: Player moves the chat
- **WHEN** the player moves the chat window in "WASDBars" and runs setup again
- **THEN** the chat window stays where the player put it

#### Scenario: Second character
- **WHEN** a second character runs setup and switches to the existing "WASDBars"
- **THEN** setup doesn't list or do "Put Action Bar 2 on Action Bar 1"

### Requirement: Setup window
Setup SHALL show one window listing, under a "What changes" heading, the layout actions still needed and, with them, the new hotkeys (`key-binding-setup`). Set up SHALL apply all of them; Not now, the close button and Escape SHALL change nothing. Headings with nothing to do SHALL be left out. Setup SHALL change nothing while Edit Mode is open or in combat.

#### Scenario: First setup
- **WHEN** a character not on "WASDBars" opens the window
- **THEN** it starts by saying what WASDBars does, that it lives in its own layout chosen per character, and that its key bindings are temporary, before "What changes"
- **AND** "What changes" ends with "Bind your character sheet to Shift-C"

#### Scenario: Back out
- **WHEN** the player reads the window and clicks Not now
- **THEN** no layout, setting, keybind or button changes

#### Scenario: Buttons listed
- **WHEN** a character not on "WASDBars" opens the window
- **THEN** "What changes" lists "Move your main action bar's buttons into the WASD shape and bind your keys to them" followed by "Put action bar 2 where action bar 1 was and bind your number row to it", and Set up does both

#### Scenario: Edit Mode open
- **WHEN** Edit Mode is open and the player runs `/wasd setup`
- **THEN** chat says to close Edit Mode and run `/wasd setup`, and nothing changes

#### Scenario: In combat
- **WHEN** the player runs setup, or clicks Set up, during combat
- **THEN** chat says setup can't be done in combat, and nothing changes

### Requirement: First-time offer for the layout
At login, if the character hasn't been offered setup and its layout isn't set up, the addon SHALL offer setup once for that character, saying that it moves action bar 1's buttons into the WASD shape and sets up the keys around WASD on a WASDBars Edit Mode layout. Set up SHALL open the setup window; Not now SHALL change nothing. Switching to another layout later SHALL NOT bring the offer back.

#### Scenario: Second character
- **WHEN** a character not on "WASDBars" logs in for the first time, after another character has set up
- **THEN** the offer appears

#### Scenario: Not now
- **WHEN** the player clicks Not now
- **THEN** that character isn't offered setup again, and its action bar 1 and keys are unchanged

#### Scenario: Everything set up
- **WHEN** a character is on "WASDBars" and its layout is set up
- **THEN** no offer is shown

### Requirement: Restore the layout
`/wasd restore` SHALL ask to switch the character back to the layout it was on before setup (Modern if that layout is gone) and set Action Bar 2 back to how it was. Leaving "WASDBars" SHALL put action bar 1's buttons and the keys back straight away, with no reload. It SHALL refuse in combat, SHALL never delete "WASDBars", and SHALL end by saying how to set it up again.

#### Scenario: Full restore
- **WHEN** the player types `/wasd restore` and confirms
- **THEN** the previous layout is active, action bar 1's buttons are back on it, every key does what the saved keybinds say, Action Bar 2 is as before setup, and "WASDBars" still exists
- **AND** chat shows "WASDBars: Restored. You can delete the WASDBars layout in Edit Mode whenever you like. Type /wasd setup to set it up again."

#### Scenario: Old layout deleted
- **WHEN** the layout the character was on before setup no longer exists
- **THEN** the restore switches to Modern and says so

#### Scenario: Nothing to restore
- **WHEN** the character never ran setup and the player types `/wasd restore`
- **THEN** chat says there is nothing to restore on this character

### Requirement: Reload to finish
When Set up has changed the Edit Mode layout or turned on Action Bar 2, and at the end of every restore, the addon SHALL show a small window saying "Set up. Reload the UI to finish." (or "Restored. …") with one "Reload to finish" button and no close button; clicking it reloads the UI.

#### Scenario: Fight after setup
- **WHEN** the player clicks Set up on a character not on "WASDBars", and fights a mob after the UI has reloaded
- **THEN** clicking "Reload to finish" reloads the UI, and no action is blocked in the fight

#### Scenario: After a restore
- **WHEN** the player finishes `/wasd restore`
- **THEN** the window says "Restored. Reload the UI to finish.", and clicking the button reloads the UI
