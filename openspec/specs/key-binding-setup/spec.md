# key-binding-setup Specification

## Purpose

The keys that match the WASD cluster and action bar 2 (the WASD keys, the number row, and Shift-C for the character sheet): temporary keybinds that are set only while a character is on the WASDBars layout and never saved, so the game's own keybinds are never changed. The setup window's Keys part shows them before the player moves onto the layout.

## Requirements

### Requirement: Binding groups
The addon SHALL define two binding groups: "WASD keys" (Q, E, R, T, F, G, Z, X, C, V to Action Buttons 1–10, front mouse side button to Action Button 11, back to Action Button 12) and "Number row" (action bar 2 buttons 1–12, each with the saved keys of the action bar 1 button with the same number), plus Shift-C to the character sheet. These SHALL be the only keybinds the addon ever sets. A key in both groups, or Shift-C, SHALL stay with the WASD keys or the character sheet.

#### Scenario: Groups don't overlap
- **WHEN** both groups are applied
- **THEN** no key is bound by both

#### Scenario: Default keys
- **WHEN** action bar 1's buttons 1–12 have their default keys 1–9, 0, - and =
- **THEN** the number row is 1–9, 0, - and = on action bar 2 buttons 1–12

#### Scenario: Action bar 1 on other keys
- **WHEN** action bar 1's buttons 1–12 are bound to \`, 1–9, 0 and -
- **THEN** action bar 2's buttons 1–12 get \`, 1–9, 0 and -, and = isn't in the number row

#### Scenario: Unbound button
- **WHEN** action bar 1's button 12 has no key
- **THEN** action bar 2's button 12 gets no key from WASDBars

#### Scenario: Clash with the cluster
- **WHEN** action bar 1's button 1 is bound to Q and to H
- **THEN** Q stays on Action Button 1 and action bar 2's button 1 gets only H

### Requirement: Spells are never moved
Setup and the temporary keybinds SHALL NOT pick up, place or swap anything on the action bars.

#### Scenario: Spells stay in their slots
- **WHEN** the player sets up and the keys follow the WASDBars layout
- **THEN** every action slot holds what it held before

### Requirement: Keybinds follow the WASDBars layout
While a character's active layout is "WASDBars", the addon SHALL set the binding groups' keys and Shift-C as temporary keybinds that are never saved, and SHALL clear them on any other layout. When the saved keybinds change on the layout, the addon SHALL set them again from the new keys, only when the result differs. Setting and clearing SHALL go through the combat queue. There SHALL be no setting to turn them off.

#### Scenario: Character on the layout
- **WHEN** a character on "WASDBars" with the default keys logs in
- **THEN** Q, E, R, T, F, G, Z, X, C, V and both mouse side buttons use action bar 1, 1–0, - and = use action bar 2, and Shift-C opens the character sheet

#### Scenario: Character on another layout
- **WHEN** a character on any other layout logs in, on the same account
- **THEN** every key does what the character's saved keybinds say

#### Scenario: Switching layout
- **WHEN** the player switches between "WASDBars" and another layout in Edit Mode
- **THEN** the keys follow straight away, with no reload

#### Scenario: Changing action bar 1's keys
- **WHEN** the player binds \` to Action Button 1 in Key Bindings while on "WASDBars"
- **THEN** \` fires action bar 2's button 1 straight away, with no reload

#### Scenario: Labels
- **WHEN** a character is on "WASDBars"
- **THEN** the cluster's and action bar 2's buttons show the keys that fire them

### Requirement: Saved keybinds are never changed
The addon SHALL NOT change or save the game's keybinds. Keys the player binds in the game's Key Bindings menu SHALL be saved as usual.

#### Scenario: Key Bindings menu
- **WHEN** a character on "WASDBars" opens the game's Key Bindings menu
- **THEN** it shows the character's saved keybinds, unchanged by WASDBars

#### Scenario: Other keys
- **WHEN** the player binds H to Action Button 1 while on "WASDBars"
- **THEN** H fires action bar 2's button 1 there, Q still fires Action Button 1, and on other layouts H fires Action Button 1

### Requirement: Keys in the setup window
When setup will move the character onto "WASDBars" (creating or switching to it), the setup window SHALL show a picture of the new hotkeys and a table of every action that would have no key while on "WASDBars": the key that does it now, then the action. When action bar 1's keys aren't 1–9, 0, - and =, a line under the picture SHALL list the keys action bar 2 will use.

#### Scenario: Showing what gets replaced
- **WHEN** R is bound to Chat Reply, no other key is, and the player opens the setup window
- **THEN** the lost hotkeys table has a row with R and Chat Reply

#### Scenario: Not warning about actions still bound
- **WHEN** Q is bound to Turn Left and A is too
- **THEN** Turn Left isn't listed

#### Scenario: Keys action bar 2 won't take
- **WHEN** action bar 1 is on \`, 1–9, 0 and -, and = is bound to something else
- **THEN** = isn't in the table, and the line under the picture lists \`, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, -

#### Scenario: Already on the layout
- **WHEN** the character is on "WASDBars" and only a layout setting needs fixing
- **THEN** the setup window shows no hotkeys picture or table

### Requirement: Clash message
When a key on action bar 1 is also a WASD key or Shift-C, the addon SHALL say so in one chat line on "WASDBars", naming the keys. It SHALL be shown only when the set of clashing keys differs from the last one shown this session.

#### Scenario: Clash
- **WHEN** Action Button 1 is bound to Q and the character is on "WASDBars"
- **THEN** chat shows "WASDBars: You have bound 'Q' to a custom button, WASDBars is now overwriting that bind, please choose another option in Key Bindings."

#### Scenario: No repeat
- **WHEN** the player switches to another layout and back with the same clash
- **THEN** the line isn't shown again
