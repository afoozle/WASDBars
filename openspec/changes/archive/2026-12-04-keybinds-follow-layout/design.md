# Design: Keybinds follow the layout

Decisions from the grilling on 2026-12-03.

## 1. Temporary keybinds
- `SetOverrideBinding(owner, false, key, action)` for each of the 24 keys and `SHIFT-C` → `TOGGLECHARACTER0`, owner a `WASDBars...` frame; `ClearOverrideBindings(owner)` to remove them. They beat the saved keybinds while set and are never saved, so a reload wipes them and the layout follow sets them again.
- They follow `WasdLayoutMode.followActiveLayout` (layout change and login), next to moving the buttons, so they go through the combat queue like the buttons. Both functions are restricted in combat.
- Every other key, and the game's Key Bindings menu, are untouched. Rebinding one of the 25 keys in the menu saves as usual but has no effect while on the WASDBars layout (accepted).
- No option to keep the cluster without the keys.

## 2. Spike (throwaway branch `keybinds-follow-layout-spike`)
Answers two things before building:
1. **Hotkey labels.** The game's `ActionBarActionButtonMixin:UpdateHotkeys` shows the first key `GetBindingKey(bindingAction)` returns and runs on `UPDATE_BINDINGS`. Unknown: whether `GetBindingKey` returns temporary keybinds, whether setting one fires `UPDATE_BINDINGS`, and which key comes first when the saved `1` still names `ACTIONBUTTON1` but the temporary `Q` does too. Check on the cluster and on action bar 2. If any label is wrong, WASDBars sets the label text from its own key list while on the layout, in the existing hotkey hook (`ActionBarCluster/HotkeyText.lua`) and the same for action bar 2; the `wasd-layout` "Game behaviour kept" requirement then changes to say so.
2. **Key picture.** Both versions, shown side by side by a spike-only slash command, so the player can choose:
   - **Frames:** a sketch of the left of the keyboard built from the cluster's key-shape data: number row on top, the cluster keys in their shape, the mouse buttons beside. Each keycap shows its key and the icon on that slot now (action bar 1 for the cluster, action bar 2 for the number row); W, A, S, D as the cluster's empty slots; C marked "Shift: Character". Keys tinted by bar ("changes with form" / "same in every form") with a two-line legend.
   - **PNG:** a designed keyboard drawing, kept as SVG in `docs/images/` and exported to `Media/KeyPicture.png` (about 512×256), shown as one texture. Shows "action bar 1 / action bar 2" rather than spells.
   Each version lives in its own files with its own TOC line, so the rejected one goes by deleting them. The kept one is then built properly on the change branch (logic in a tested logic file for the frames version).

## 3. Setup and restore
- Setup applies only the layout steps. The Keys heading appears with the layout steps, showing the key picture and the actions that have no key while on the layout (the existing "losing their key" logic, read from saved keybinds).
- The first-time offer and `/wasd setup`'s "everything is set up" depend only on the layout.
- `/wasd restore` switches the layout back; leaving the layout clears the keys. The keybind popup goes.
- `SavedSettings` drops `keyCopies` (and the v1.1.0 `keyCopy`) from saved data.

## 4. Players from v1.2
No migration code (about two players). Changelog note: before updating, `/wasd restore` and answer Yes to the keybinds; after updating, rebind in Key Bindings or use its Reset to Default. The author runs `/wasd restore` on `main` before switching to this branch.

## 5. Spike results (2026-12-04, Zoolefa, account keybinds at the game's defaults)
- **Temporary keybinds work.** All 24 keys and Shift-C fire the right thing on the WASDBars layout; switching to Modern in Edit Mode clears them (1 fires action bar 1, C opens the character sheet) and switching back sets them again, with no reload. `GetBindingAction(key, true)` sees them; setting them fires `UPDATE_BINDINGS`.
- **Labels need WASDBars.** `GetBindingKey` ignores temporary keybinds: it returned only the saved key (`1` for Action Button 1, nothing for action bar 2), so the cluster showed 1…= and action bar 2 had no labels. Fix that worked: a `hooksecurefunc` on each of the 24 buttons' `UpdateHotkeys`, hooked at file load (before the cluster's restyle hook, so M4/M5 shortening and the large style still apply), that sets `HotKey` text to `GetBindingText(key, 1)` and shows it while the temporary keybinds are set; and set/clear call `UpdateHotkeys` on those buttons straight away (relying on the game's `UPDATE_BINDINGS` alone left the saved keys showing). Labels held through form changes, and range colouring still worked. Forever does set `button.bindingAction` (`ACTIONBUTTON1`, `MULTIACTIONBAR1BUTTON1`…).
- **Key picture: the designed PNG is kept.** `Media/KeyPicture.png` (1024×512, shown at 400×200) from `docs/images/key-picture.svg`, exported with headless Chrome at 2× (`--force-device-scale-factor=2 --default-background-color=00000000 --window-size=512,256`). The frames version is dropped. New texture files need a full game restart, not `/reload`.
- The `wasd-layout` "Game behaviour kept" requirement changes: on the WASDBars layout the hotkey text is WASDBars' (the key that fires the button), not the game's.
