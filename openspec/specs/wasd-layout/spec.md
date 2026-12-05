# wasd-layout Specification

## Purpose

Shows the game's own action bar 1 buttons in the shape of the keys around WASD, with relative key sizes and movement keys, while keeping all of the game's button behaviour.

## Requirements

### Requirement: Keyboard-shaped layout using the game's own buttons
The addon SHALL move the game's own action buttons 1–12 into a cluster shaped like the keys around WASD: Q, E, R, T on the top row; F, G on the middle row; Z, X, C, V on the bottom row, with rows staggered like a standard keyboard. Buttons 1–10 SHALL sit at Q, E, R, T, F, G, Z, X, C, V in that order, and buttons 11 and 12 in a column just right of the keyboard shape, 11 above 12. Positions, button mapping and size tiers SHALL be defined in one editable data table. The addon SHALL NOT create its own action buttons, and SHALL NOT draw the number row or change action bar 2.

#### Scenario: Default layout
- **WHEN** a character is on the "WASDBars" layout and the cluster hasn't been moved in it
- **THEN** the cluster is shown at its default position (see `display-positioning`)
- **AND** Q, E, R, T, F, G, Z, X, C and V sit in their keyboard positions around W, A, S and D, with buttons 11 and 12 in a column to the right

#### Scenario: Following action bar 2
- **WHEN** the player moves action bar 2 in Edit Mode
- **THEN** the cluster does not move; it has its own Edit Mode position

#### Scenario: Editing the layout table
- **WHEN** the player changes a key's button, position or size tier in the layout table and reloads
- **THEN** that button appears at the new position and size

### Requirement: Relative key sizes
Keys SHALL use two relative sizes: big (1.0) for the keys touching W, A, S or D (Q, E, R, F, Z, X, C) and small (0.8) for W, A, S, D, the further-out keys (T, G, V) and buttons 11 and 12. Every key SHALL take the same square cell, centred on its keyboard position, with smaller keys centred in theirs and no gap between cells. Buttons 11 and 12 SHALL sit in a column next to G, centred on the three rows. Rows SHALL be offset like a real keyboard (the A row a quarter key right of the Q row, the Z row half a key further).

#### Scenario: Size order
- **WHEN** the cluster is shown
- **THEN** Q, E, R, F, Z, X and C are larger than W, A, S, D, T, G, V and buttons 11 and 12

#### Scenario: Keyboard slant
- **WHEN** the cluster is shown
- **THEN** D sits a quarter key right of E and C half a key right of D, like a keyboard

### Requirement: Movement keys with direction arrows
W, A, S and D SHALL be shown as small, non-clickable keys drawn with the game's own empty action slot art, each showing a large direction arrow from the game's own art and no letter (W up, A left, S down, D right). The addon SHALL NOT ship its own textures for this.

#### Scenario: Arrows
- **WHEN** the cluster is shown
- **THEN** W shows an up arrow, A left, S down and D right, and clicking them does nothing

### Requirement: Game behaviour kept
Moved buttons SHALL keep everything the game's action buttons do: icons, cooldowns, usable/rage/range colours, queued and active highlights, item counts, tooltips, keybinds, following shapeshift forms in and out of combat, and drag and drop out of combat. The addon SHALL NOT replace any of the game's functions. Hotkey text follows "Hotkey text on the WASDBars layout".

#### Scenario: Form change in combat
- **WHEN** the player shifts from caster to Bear Form in combat
- **THEN** the cluster immediately shows the Bear Form abilities, with their cooldowns and colours

#### Scenario: Setting up a Bear key
- **WHEN** the player is in Bear Form out of combat and drags Swipe from the spellbook onto the E button
- **THEN** Swipe is placed on the Bear bar's E slot, and the caster and Cat bars are unchanged

#### Scenario: Thumb buttons
- **WHEN** the player presses the mouse side button bound to action button 11 (or 12)
- **THEN** the action on button 11 (or 12) in the cluster is used

#### Scenario: Hotkey text
- **WHEN** a cluster button's spell is out of range
- **THEN** its large bottom-centre hotkey text turns the game's out-of-range colour

### Requirement: Other bars left alone
The cluster SHALL NOT hide, move or change action bar 2, the micro menu or the bags. Action bar 1's look on the WASDBars layout is set by `main-bar-replacement`; the cluster itself SHALL NOT change the main bar's art or settings.

#### Scenario: After loading
- **WHEN** the cluster is shown
- **THEN** action bar 2, the micro menu and bags are where they were

### Requirement: Buttons follow the WASDBars layout
Action bar 1's buttons SHALL be in the cluster exactly while the active Edit Mode layout is "WASDBars", and on the game's action bar 1 on any other layout. When the active layout changes, the addon SHALL move them straight away out of combat, or as soon as combat ends. On any other layout the cluster, its movement keys and its Edit Mode element SHALL be hidden, and the buttons SHALL be back in the game's own holders at the game's own size and hotkey style, as if the addon had never moved them.

#### Scenario: Fresh character
- **WHEN** a character logs in with WASDBars for the first time and isn't on the "WASDBars" layout
- **THEN** action bar 1 is the game's normal bar, and no cluster, movement keys or WASDBars Edit Mode element are shown

#### Scenario: Switching away
- **WHEN** a set-up character switches from "WASDBars" to Modern in Edit Mode
- **THEN** the buttons are back on action bar 1 and the cluster is gone, with no reload

#### Scenario: Switching back
- **WHEN** the character switches back to "WASDBars"
- **THEN** the buttons are in the cluster again, where the cluster was last placed in that layout

#### Scenario: Picking the layout by hand
- **WHEN** a character that never ran setup picks "WASDBars" in Edit Mode
- **THEN** the buttons move into the cluster

#### Scenario: Layout change in combat
- **WHEN** the active layout changes during combat
- **THEN** the buttons move when combat ends, with no errors

### Requirement: Layout stays in place
While the "WASDBars" layout is active, the layout SHALL stay in place through form changes, combat, reloads, zoning, bar page changes and Edit Mode changes. The addon SHALL never move or change the buttons during combat, and SHALL cause no "Interface action blocked" errors.

#### Scenario: Reload
- **WHEN** the player reloads the UI on the "WASDBars" layout
- **THEN** the buttons are back in the cluster

#### Scenario: Edit Mode changes
- **WHEN** the player edits the "WASDBars" layout in Edit Mode
- **THEN** the buttons stay in the cluster

### Requirement: Hotkey text on the WASDBars layout
On "WASDBars" the hotkey text of the cluster's and action bar 2's buttons SHALL be the key that fires them (`key-binding-setup`), and the game SHALL still set its colour. The cluster's text MAY be restyled: larger, outlined, at the bottom centre, mouse buttons shortened to M4/M5.

#### Scenario: Labels after a form change
- **WHEN** the player shifts into Cat Form on "WASDBars"
- **THEN** the cluster's labels still read Q…V, M5 and M4

### Requirement: Page label
On "WASDBars", while action bar 1 isn't on page 1, orange text centred above the cluster SHALL name the page and the first key bound to page 1. It SHALL be hidden on page 1 and on other layouts, and SHALL update in and out of combat.

#### Scenario: Paged by accident
- **WHEN** the player presses Shift-4 on "WASDBars"
- **THEN** "Page 4 · Shift-1 for page 1" shows above the cluster

#### Scenario: Back to page 1
- **WHEN** the player presses Shift-1
- **THEN** the text goes, and stances and forms change the cluster again

#### Scenario: No key for page 1
- **WHEN** nothing is bound to page 1 and action bar 1 is on page 4
- **THEN** the text reads "Page 4: stances won't change these buttons"

#### Scenario: Other layouts
- **WHEN** the character is on any other layout on page 4
- **THEN** no WASDBars text shows
