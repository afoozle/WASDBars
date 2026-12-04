## MODIFIED Requirements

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

## REMOVED Requirements

### Requirement: Keybinds in the setup window
**Reason:** Setup no longer saves keybinds; the keys follow the WASDBars layout.
**Migration:** "Keybinds follow the WASDBars layout" and "Keys in the setup window".

### Requirement: Key copy for restore
**Reason:** Saved keybinds are never changed, so there is nothing to put back.
**Migration:** Players from v1.2 run `/wasd restore` before updating, or rebind by hand (changelog).

## ADDED Requirements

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
When setup will move the character onto "WASDBars" (creating or switching to it), the setup window SHALL show a Keys heading with a picture of the new keys and every action that would have no key while on "WASDBars", with the keys that do it now.

#### Scenario: Showing what gets replaced
- **WHEN** R is bound to Chat Reply, no other key is, and the player opens the setup window
- **THEN** the window lists "Chat Reply (R)" under the actions that have no key on the WASDBars layout

#### Scenario: Not warning about actions still bound
- **WHEN** Q is bound to Turn Left and A is too
- **THEN** Turn Left isn't listed

#### Scenario: Already on the layout
- **WHEN** the character is on "WASDBars" and only a layout setting needs fixing
- **THEN** the setup window has no Keys heading
