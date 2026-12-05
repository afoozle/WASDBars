# Changelog

All notable changes to WASDBars. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/).

## [1.3.1] - 2026-12-06

### Changed
- On the WASDBars layout action bar 2 takes action bar 1's keys, instead of always 1–0, - and =. Change them in Key Bindings and action bar 2 follows straight away. A key action bar 1 has that's also a WASDBars key (Q, Shift-C…) stays with WASDBars, and chat says so.
- Setup's list of what's left without a key only names keys action bar 2 really takes.

### Added
- Orange text above the cluster when action bar 1 is off page 1 (Shift-1 to Shift-6 page it), where your stances and forms don't change the buttons, naming the key back to page 1.

## [1.3.0] - 2026-12-04

### Changed
- The keys around WASD, the number row and the mouse side buttons follow the WASDBars layout: they fire the cluster and action bar 2 only on characters using that layout, and every other character keeps its own keys. WASDBars never changes your saved keybinds any more.
- Setup shows a picture of the keys you'll have, and what's left without a key.
- `/wasd restore` no longer asks about keybinds; switching layout puts your keys back.

### Added
- Shift-C opens the character sheet on the WASDBars layout, since C is in the cluster.

### Coming from 1.2
Setup in 1.2 saved the keys into your keybinds. To put your old keys back, before updating type `/wasd restore` on a character you set up and answer Yes to the keybinds. Already updated? Rebind them in Key Bindings, or use its Reset to Default.

## [1.2.1] - 2026-11-29

Now on CurseForge as a full release.

### Added
- WASDBars has an icon in the AddOn List.

### Fixed
- `/wasd version` shows the version in downloaded copies, instead of "Dev build."

## [1.2.1-beta.1] - 2026-11-28

First upload to CurseForge, as a beta. No changes to the addon itself.

### Added
- Published on CurseForge, which installs LibEditMode and LibEditModeOverride for you.
- A new README with screenshots, an icon and an FAQ.

## [1.2.0] - 2026-11-28

### Fixed
- A character on its own (character-specific) keybinds now gets its own copy of its keys from before setup, and `/wasd restore` puts back that character's keys instead of the account's.
- `/wasd options` in combat says the options can't be opened, instead of being blocked by the game.
- Restore's reload window is titled "WASDBars".

### Changed
- The W, A, S and D keys are drawn like the cluster's empty button slots.
- Typing `/wasd setup` while the setup window is open fills it again with what still needs setting up.
- With Edit Mode open, `/wasd restore` always says to close Edit Mode first.
- The code is reorganised by feature and smaller, with every decision it makes covered by tests.

### Removed
- `/wasd perf` performance recording.
- `/wasd setup status`; `/wasd setup` already says when everything is set up.
- `/wasd setup layout`, which was the same as `/wasd setup`.
- `/wasd debug`.

## [1.1.0] - 2026-11-26

Now also requires LibEditModeOverride.

### Added
- Setup makes the Edit Mode changes itself, in its own **WASDBars** layout copied from the one you're using: action bar 2 placed exactly where action bar 1 was, the gryphons hidden, the cluster bottom left and the chat window moved up to make room. Your other layouts are never changed.
- Keys and layout are set up in one window that lists every change before anything happens.
- Action bar 2 takes action bar 1's place on the WASDBars layout: action bar 1 goes invisible (the bars above it stay where they are), and action bar 2 gets action bar 1's border, dividers and button frames. Turn them off by ticking **Hide Bar Art** in action bar 2's Edit Mode settings.
- `/wasd restore` switches you back to your old layout, puts action bar 1's buttons back, and asks whether to put your keybinds back too.
- A one-line reminder at login on characters that aren't set up.

### Changed
- Nothing moves until you agree: action bar 1's buttons go into the WASD shape only when you confirm setup, and only while the WASDBars layout is active. Switch to another layout and they're back on action bar 1.
- Setup and restore end with a **Reload to finish** button, so your action bars can't be blocked in your next fight.
- Setup and restore refuse to run in combat instead of waiting for it to end.

## [1.0.1] - 2026-11-23

### Fixed
- Confirming keybinds during combat and then running `/wasd setup` before combat ended could drop the confirmed keybinds.
- Running `/wasd setup` while the keybind window was already open skipped the Edit Mode layout check.

### Changed
- Removed fallback code for game clients other than WoW Forever.

## [1.0.0] - 2026-11-23

First release, for World of Warcraft: Forever. Requires LibEditMode.

### Added
- Action bar 1's buttons arranged in the shape of the keys around WASD: Q, E, R, T, F, G, Z, X, C, V and the two mouse side buttons, offset like a real keyboard. The buttons keep all their normal behaviour.
- W, A, S and D shown as empty keys with arrows (can be turned off).
- Large, centred hotkey text on the cluster (can be turned off).
- Move and scale the cluster in the game's Edit Mode.
- Keybind setup that shows what will change, and which keys lose their action, before changing anything: action bar 1 on the keys around WASD, action bar 2 on the number row (1–0, - and =).
- A check of the game's Edit Mode settings for action bar 1 that lists anything to fix by hand.
- Setup offered once per character; run it again any time with `/wasd setup`.
- Options in the game's settings window (`/wasd options`).
- Performance recording with the game's addon profiler (`/wasd perf`).
