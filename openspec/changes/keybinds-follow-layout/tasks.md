# Tasks: Keybinds follow the layout

## 0. Before starting
- [x] 0.1 Grill (2026-12-03, `design.md`)
- [x] 0.2 Player runs `/wasd restore` on `main` (v1.2 behaviour), answering Yes to the keybinds, on Zoolefa and Deutscheb

## 1. Spike (throwaway branch `keybinds-follow-layout-spike`)
- [x] 1.1 Temporary keybinds for the 25 keys on the WASDBars layout, cleared off it
- [x] 1.2 In game: labels on the cluster and action bar 2 show Q…V, M4/M5 and 1…=, update on layout switch and after `/reload`; the keys fire the right buttons; Shift-C opens the character sheet
- [x] 1.3 Key picture, frames version, in its own files
- [x] 1.4 Key picture, PNG version (SVG source + exported PNG), in its own files
- [x] 1.5 Player compares both and chooses (designed PNG); choice and label finding in `design.md` section 5; PNG and SVG kept on this branch
- [ ] 1.6 Delete the spike branch

## 2. Keys follow the layout
- [x] 2.1 Test first: the temporary keybind list (24 keys + Shift-C) from the key groups
- [x] 2.2 Set and clear the temporary keybinds in the layout follow, through the combat queue
- [x] 2.3 Labels from WASDBars' key list on the cluster and action bar 2 (spike: needed); C's Shift badge on the PNG shouldn't overlap F
- [x] 2.4 Remove saving keybinds, `KeybindCopies`, `copyKeybinds`, `findRestoreChanges`, their tests, and `keyCopies`/`keyCopy` saved data (the spike's `spike` report in the author's saved settings is left; harmless)

## 3. Setup and restore
- [x] 3.1 Setup window: Keys heading only with the layout steps; key picture (the kept version); actions with no key on the layout
- [x] 3.2 First-time offer and `/wasd setup` look only at the layout
- [x] 3.3 Restore: drop the keybind popup
- [x] 3.4 `/wasd help` and setup/offer wording

## 3a. Found in game
- [x] 3a.1 Setup window introduces WASDBars on a first setup
- [x] 3a.2 Action bar 2 is placed only when setup makes the layout; no later position check

## 4. Docs
- [x] 4.1 Specs: `key-binding-setup`, `edit-mode-setup`, `wasd-layout` (hotkey text on the layout); update Purpose lines in `openspec/specs/`
- [x] 4.2 README, FAQ, INSTALL; CHANGELOG with how to put v1.2 keys back
- [x] 4.3 `openspec validate keybinds-follow-layout`, `make check`

## 5. In game
Keybind and action-button code changed, so all of these:
- [x] 5.1 Fresh character (Deutscheb): setup window shows the key picture and the actions losing a key; Set up, reload; Q…V, M4/M5, 1…= fire the right buttons, labels right, Shift-C opens the character sheet
- [x] 5.2 Second character not on the WASDBars layout (Zoolefa before setup): its keys are its saved ones (C opens the character sheet, 1 fires action bar 1)
- [x] 5.3 Switch layouts in Edit Mode: keys and labels follow both ways, no reload
- [x] 5.4 `/reload` and log out/in on the WASDBars layout: keys still set
- [x] 5.5 Druid forms: Q…V follow Bear, Cat and Prowl; number row stays on action bar 2
- [ ] 5.6 Reload during combat on the WASDBars layout: keys apply after combat with one message, nothing blocked. Not tested (player's call): the keys use the same combat queue as the buttons
- [x] 5.7 `/wasd restore`: one popup (new copy checked on Zoolefa); layout and keys follow the layout switch, checked in 5.3
- [x] 5.8 Game's Key Bindings menu shows the saved keys unchanged throughout
- [x] 5.9 No errors in `!BugGrabber.lua`
- [x] 5.11 Restore clicked while a wolf had Zoolefa in combat: "Can't restore in combat.", nothing changed, no errors
- [x] 5.10 First setup window starts with what WASDBars is; after setup, `/wasd setup` on Deutscheb says everything is set up (no "Put Action Bar 2 on Action Bar 1")
