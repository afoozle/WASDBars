# Proposal: Keybinds follow the layout

## Why
Players like choosing the WASDBars layout per character, but setup saves the 24 keys into the character's binding set, which is usually the account's. Every character then gets Q to V on action bar 1, including ones that don't use WASDBars, and there's no way to have the keys on one character and not another.

## What Changes
- **Keys follow the layout:** while a character is on the WASDBars layout, the 24 setup keys plus Shift-C (character sheet, since C goes to the cluster) are temporary keybinds (`SetOverrideBinding`): never saved, set again at login, cleared on any other layout. Being on the WASDBars layout is already the player's consent for the buttons; it now covers the keys too. No setting turns them off.
- **Saved keybinds are never changed:** setup no longer calls `SetBinding`/`SaveBindings`. The key copies, restore's keybind popup and the per-binding-set logic are deleted, along with the old `keyCopies` saved data.
- **Setup window:** the Keys heading shows only when the window sets up the layout. It shows a picture of the new keys and lists the actions that have no key while on the WASDBars layout. The first-time offer depends only on the layout.
- **Key picture:** two versions are built in a spike (drawn from frames with the slots' current icons, or a designed PNG). The player keeps one; the other is deleted.
- **No migration code:** players from v1.2 put their keys back with `/wasd restore` before updating, or by hand afterwards; the changelog says how.

## Depends on
`add-curseforge-publishing`

## Impact
- `Keybinds/` (most of it rewritten or removed), `WasdLayoutMode/WasdLayoutMode.lua`, `Setup/` (window, setup, restore, offer), `Core/SavedSettings.lua`, `Core/SlashCommands.lua` help text, possibly `ActionBarCluster/HotkeyText.lua` and action bar 2's labels (spike decides), `WASDBars.toc`, tests
- Specs `key-binding-setup`, `edit-mode-setup`, `wasd-layout`, `options-panel`; `README.md`, `INSTALL.md`, `CHANGELOG.md`, `openspec/project.md`
- Released as v1.3.0
