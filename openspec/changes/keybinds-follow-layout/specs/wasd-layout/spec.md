## MODIFIED Requirements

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

## ADDED Requirements

### Requirement: Hotkey text on the WASDBars layout
On "WASDBars" the hotkey text of the cluster's and action bar 2's buttons SHALL be the key that fires them (`key-binding-setup`), and the game SHALL still set its colour. The cluster's text MAY be restyled: larger, outlined, at the bottom centre, mouse buttons shortened to M4/M5.

#### Scenario: Labels after a form change
- **WHEN** the player shifts into Cat Form on "WASDBars"
- **THEN** the cluster's labels still read Q…V, M5 and M4
