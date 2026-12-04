# key-binding-setup Specification

## Purpose

The keys that match the WASD cluster and action bar 2 (the WASD keys, the number row, and Shift-C for the character sheet): temporary keybinds that are set only while a character is on the WASDBars layout and never saved, so the game's own keybinds are never changed. The setup window's Keys part shows them before the player moves onto the layout.

## Requirements

### Requirement: Binding groups
The addon SHALL define two binding groups: "WASD keys" (Q, E, R, T, F, G, Z, X, C, V to Action Buttons 1–10, front mouse side button to Action Button 11, back to Action Button 12) and "Number row" (1–9, 0, - and = to action bar 2 buttons 1–12), plus Shift-C to the character sheet. These SHALL be the only keybinds the addon ever sets.

#### Scenario: Groups don't overlap
- **WHEN** both groups are applied
- **THEN** no key is bound by both, and every listed command has exactly one of the listed keys

### Requirement: Spells are never moved
Setup and the temporary keybinds SHALL NOT pick up, place or swap anything on the action bars.

#### Scenario: Spells stay in their slots
- **WHEN** the player sets up and the keys follow the WASDBars layout
- **THEN** every action slot holds what it held before

### Requirement: Keybinds follow the WASDBars layout
While a character's active layout is "WASDBars", the addon SHALL set the binding groups' keys and Shift-C as temporary keybinds that are never saved, and SHALL clear them on any other layout. Setting and clearing SHALL go through the combat queue. There SHALL be no setting to turn them off.

#### Scenario: Character on the layout
- **WHEN** a character on "WASDBars" logs in
- **THEN** Q, E, R, T, F, G, Z, X, C, V and both mouse side buttons use action bar 1, 1–0, - and = use action bar 2, and Shift-C opens the character sheet

#### Scenario: Character on another layout
- **WHEN** a character on any other layout logs in, on the same account
- **THEN** every key does what the character's saved keybinds say

#### Scenario: Switching layout
- **WHEN** the player switches between "WASDBars" and another layout in Edit Mode
- **THEN** the keys follow straight away, with no reload

#### Scenario: Labels
- **WHEN** a character is on "WASDBars"
- **THEN** the cluster's and action bar 2's buttons show the keys that fire them (Q…V, M4/M5, 1…=)

### Requirement: Saved keybinds are never changed
The addon SHALL NOT change or save the game's keybinds. Keys the player binds in the game's Key Bindings menu SHALL be saved as usual.

#### Scenario: Key Bindings menu
- **WHEN** a character on "WASDBars" opens the game's Key Bindings menu
- **THEN** it shows the character's saved keybinds, unchanged by WASDBars

#### Scenario: Other keys
- **WHEN** the player binds H to Action Button 1 while on "WASDBars"
- **THEN** both H and Q fire it

### Requirement: Keys in the setup window
When setup will move the character onto "WASDBars" (creating or switching to it), the setup window SHALL show a picture of the new hotkeys and a table of every action that would have no key while on "WASDBars": the key that does it now, then the action.

#### Scenario: Showing what gets replaced
- **WHEN** R is bound to Chat Reply, no other key is, and the player opens the setup window
- **THEN** the lost hotkeys table has a row with R and Chat Reply

#### Scenario: Not warning about actions still bound
- **WHEN** Q is bound to Turn Left and A is too
- **THEN** Turn Left isn't listed

#### Scenario: Already on the layout
- **WHEN** the character is on "WASDBars" and only a layout setting needs fixing
- **THEN** the setup window shows no hotkeys picture or table
