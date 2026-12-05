# Tasks: Action bar 2 follows action bar 1's keys, and the page shows

## 0. Before starting
- [x] 0.1 Grill (2026-12-05, `design.md`)

## 1. Action bar 2's keys
- [x] 1.1 Test first: build the temporary keybind list from the cluster keys, Shift-C and action bar 1's saved keys (default keys give v1.3.0's list; \` … -; two keys on one button; unbound button; clash with Q and with Shift-C)
- [x] 1.2 Test first: find the clashes, and the chat line for them
- [x] 1.3 Game file reads action bar 1's saved keys and sets the built list; labels from the list that's set
- [x] 1.4 Rebuild on `UPDATE_BINDINGS` on the layout, only when the list differs, through the combat queue
- [x] 1.5 Clash message once per set of clashing keys per session

## 2. Setup window
- [x] 2.1 "Lose" list from the built list
- [x] 2.2 Line under the key picture when action bar 1's keys aren't 1 … =

## 3. Page label
- [x] 3.1 Test first: the label text (page, key for page 1, no key)
- [x] 3.2 Orange text above the cluster, shown only off page 1 on the layout; updates on page change, keybind change and layout follow

## 4. Docs
- [x] 4.1 Specs `key-binding-setup`, `wasd-layout`; Purpose lines in `openspec/specs/` if they change
- [x] 4.2 README FAQ (Key Bindings' Action Button entries on the layout; the page label), CHANGELOG `[Unreleased]`
- [x] 4.3 `openspec validate follow-action-bar-1-keys-and-page --strict`, `make check`

## 5. In game
Keybind and action-button code changed, so all of these:
- [x] 5.1 Default keys: on the layout Q…V, M4/M5 fire the cluster and 1…= action bar 2, labels right (same as v1.3.0)
- [x] 5.2 Bind action bar 1 to \`, 1 … - in Key Bindings while on the layout: action bar 2 follows straight away, labels too; `=` does its own thing
- [x] 5.3 Bind Q to Action Button 1: chat line once; Q still fires the cluster; reload shows it once more
- [x] 5.4 Switch to Modern and back: keys and labels follow both ways; no repeated clash line
- [ ] 5.5 Not tested (player's call): setup window on a character not on the layout: the extra line with \` … -; the "lose" list doesn't name `=`
- [x] 5.6 Shift-4: label shows "Page 4 · Shift-1 for page 1"; Shift-1 hides it; works in combat; not shown on Modern
- [ ] 5.6a Not tested (player's call): fresh setup (Deutscheb, or a new WASDBars layout): the chat window sits high enough that the page label clears its edit box
- [x] 5.7 Put Action Button keys back to defaults afterwards
- [x] 5.8 No errors in `!BugGrabber.lua`
