# Design: Action bar 2 follows action bar 1's keys, and the page shows

Decisions from the grilling on 2026-12-05.

## 1. Action bar 2's keys
- Read with `GetBindingKey("ACTIONBUTTONn")`, which returns the saved keys and ignores WASDBars' temporary ones (`keybinds-follow-layout` spike), so it reads right while on the layout.
- Action bar 2's button n gets every saved key of action bar 1's button n. An unbound action bar 1 button gives action bar 2's button no key; there is no fallback to the number row.
- A pure logic function builds the whole temporary keybind list from the cluster keys, Shift-C and action bar 1's saved keys; tested with busted. On the game's default keys it gives exactly v1.3.0's list.
- Keys that aren't on action bar 1 (`=` for the second player) are no longer taken over on the layout, and drop out of setup's "lose" list.
- On the layout, the game's Key Bindings entries "Action Button 1–12" choose action bar 2's keys; the cluster's keys stay fixed. The README's FAQ says so. The `key-binding-setup` "Other keys" scenario changes: H bound to Action Button 1 fires action bar 2's button 1 on the layout.

## 2. Clashes
- A key that's both on action bar 1 and a cluster key (Q…V, the mouse side buttons) or Shift-C stays with the cluster or character sheet. The action bar 2 button keeps any other key it has.
- One chat line names the clash, e.g. "WASDBars: Q is on action bar 1 and is a WASDBars key, so on the WASDBars layout action bar 2's button 1 doesn't get it. Give it another key in Key Bindings." (worded during the build so it stays true when the button has another key, and for Shift-C) Several clashes go in one line. A deliberate exception to "fail quietly".
- Shown when the keys are set on the layout, only when the set of clashing keys differs from the last one shown this session (a layout switch back and forth doesn't repeat it; a reload does).

## 3. Following changes
- On `UPDATE_BINDINGS` while on the layout, build the list again; if it differs from the one set, set the temporary keybinds again through the combat queue. Comparing first stops WASDBars' own `SetOverrideBinding` calls (which also fire `UPDATE_BINDINGS`) from looping.
- Action bar 2's labels come from the list that's set, not a fixed map. A button with no key from WASDBars shows the game's own label.

## 4. Setup window
- The key picture stays as it is. When action bar 1's keys aren't 1 … =, one line under it: "Action bar 2 uses your action bar 1 keys: \`, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0, -".
- The "lose" list is worked out from the built list, not the fixed groups.

## 5. Page label
- Game source (Forever branch of `Gethe/wow-ui-source`, `d9c22e32`): `Blizzard_ActionBarController/ActionBarController.lua:167` uses the bonus (form/stance) bar only when `C_ActionBar.GetActionBarPage() == 1`. Shift-1…6 (`ACTIONPAGE1`–`6`) and Shift-mousewheel change the page. `ACTIONBAR_PAGE_CHANGED` fires on a change. The page number the game shows beside action bar 1 (`MainActionBar.ActionBarPageNumber`) is hidden on the WASDBars layout.
- A font string on WASDBars' own (non-secure) frame, centred above the cluster, so it moves and scales with it; setup moves the chat window up a little more to leave room (`CHAT_GAP` in `Setup.lua`), orange (as setup's warning), game font. It is plain text, so it updates in combat without the combat queue.
- Shown only on the WASDBars layout while the page isn't 1. Text: "Page 4 · Shift-1 for page 1", naming the first key bound to `ACTIONPAGE1` (`GetBindingKey`); with none bound: "Page 4: stances won't change these buttons". The text comes from a pure, tested function.
- Updates on `ACTIONBAR_PAGE_CHANGED`, `UPDATE_BINDINGS` and the layout follow.

## 6. Later, maybe
`block-bar-paging-keys`: temporary keybinds that make Shift-1…6 and Shift-mousewheel do nothing on the layout. Needs a spike (can a temporary keybind be "nothing"?). Decide after 1.3.1 is in use.
