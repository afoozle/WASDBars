# Project Context

## Purpose
WASDBars is a small World of Warcraft: Forever addon that rearranges the game's own action bar 1 buttons (the bar that changes with form) into the physical shape of the keys around WASD (Q, E, R, T, F, G, Z, X, C, V plus two mouse side buttons), instead of the default straight bar. The game's buttons keep all their normal behaviour; the addon only arranges, sizes and decorates them. While it's in that shape, the keys around WASD fire it, as temporary keybinds that leave the game's own keybinds alone.

**It's a personal tool first:** built for the author's feral druid (bear tank / cat), who plays with WASD movement. Other classes must not break, but other players' setups don't drive the design. Publishing it for other players is an optional final step, not a goal.

**Lean by default:** build only what's needed now, and remove code that only exists for other clients or for needs that never came.

## Roadmap (build in this order)
Each change builds on the ones before it. Grill the change's spec at the start of work on it, using what earlier changes learned. Implement, check in game, merge and archive one change before starting the next. Rows say what each change added at the time, and later rows can replace it; the specs in `openspec/specs/` describe current behaviour.

**Personal version**

| # | Change | Capability | What it adds |
|---|---|---|---|
| 0 | `spike-button-takeover` ✅ passed 2026-11-22, archived | none (throwaway) | A rough, throwaway addon that proves the game's action buttons can be moved into the WASD shape on Forever and stay there. Go/no-go for the whole project; its findings feed every later change |
| 1 | `setup-addon-foundation` ✅ done 2026-11-22, archived | `addon-foundation` | git repo in standard addon layout, lint, formatting, unit tests, CLAUDE.md, core skeleton (settings, events, combat queue, slash command) |
| 2 | `add-wasd-layout` ✅ done 2026-11-22, archived | `wasd-layout` | Move the game's action buttons 1–12 into the WASD shape with size tiers and movement keys (letters and arrows) |
| 3 | `add-position-and-scale` ✅ done 2026-11-22, archived | `display-positioning` | Move, scale and reset the display as its own Edit Mode element (LibEditMode) |
| 4 | `add-key-binding-setup` ✅ done 2026-11-22, archived | `key-binding-setup` | Confirmed setup of the WASD-cluster binds and the number-row binds, 1–0, - and = to action bar 2 (`/wasd setup keys`) |
| 5 | `add-edit-mode-setup` ✅ done 2026-11-22, archived | `edit-mode-setup` | First-time setup offered once per character (keys, then a read-only Edit Mode layout check that lists manual fixes), `/wasd setup`, and a Run setup button in the AddOns settings |
| 6 | `polish-look-and-messages` ✅ done 2026-11-22, archived | changes to `wasd-layout`, `key-binding-setup`, `edit-mode-setup` | Tighter key spacing, clearer key labels, and binding popups and chat messages that read well |

**Optional extras**

| # | Change | Capability | What it adds |
|---|---|---|---|
| 7 | `add-options-panel` ✅ done 2026-11-22, archived | `options-panel` | Options in the game's own settings window: Open Edit Mode, show movement keys, large hotkey text, setup buttons |
| 8 | `add-performance-recording` ✅ done 2026-11-22, archived; removed in `simplify-after-restructure` | `performance-recording` (retired) | Save WoW Forever's built-in profiler numbers for WASDBars so Claude Code can read them; used on demand |
| 9 | `add-github-releases` ✅ done 2026-11-23, archived | `github-releases` | Packager, CI, and versioned GitHub Releases built from tags |
| 9a | `cleanup-after-v1` ✅ done 2026-11-23, archived | changes to `addon-foundation`, `edit-mode-setup`, `key-binding-setup`, `performance-recording`, `wasd-layout` | v1.0.1: combat-queue keybind fix, fallbacks for other clients removed, one pinned StyLua version |
| 10 | `add-layout-setup` ✅ done 2026-11-24, archived | changes to `edit-mode-setup`, `key-binding-setup`, `options-panel` | Setup makes the Edit Mode changes itself in its own "WASDBars" layout (LibEditModeOverride), keys and layout in one window, action bar 1 stops catching the mouse, and `/wasd restore` |
| 11 | `ask-before-moving-buttons` ✅ done 2026-11-26, archived | changes to `wasd-layout`, `edit-mode-setup` | Action bar 1's buttons move into the cluster only after the player confirms setup, never before; "Not now" leaves the game's bar as it was, and `/wasd restore` puts the buttons back |
| 12 | `hide-main-bar` ✅ done 2026-11-26, archived | `main-bar-replacement`; changes to `edit-mode-setup`, `wasd-layout` | On the WASDBars layout action bar 1 goes see-through (not hidden, so the bottom bar stack stays put) and action bar 2 gets action bar 1's border, dividers and button frames, with its own Hide Bar Art checkbox (LibEditMode). Built on the `ask-before-moving-buttons` branch and merged with it |
| 13 | `fix-what-is-wrong` ✅ done 2026-11-28, archived | changes to `edit-mode-setup`, `key-binding-setup`, `display-positioning` | Surgical fixes from the whole-repo review: per-character keybind restore, `/wasd setup layout` removed, wrong docs corrected |
| 14 | `restructure-into-features` ✅ done 2026-11-28, archived | none (behaviour unchanged) | Feature folders; decisions in pure logic files tested without the game, thin game files; plain verb-first names |
| 15 | `simplify-after-restructure` ✅ done 2026-11-28, archived | changes to `addon-foundation`, `display-positioning`, `edit-mode-setup`, `key-binding-setup`, `options-panel`, `wasd-layout`; retires `performance-recording` | Dead and overengineered code removed (about 1,770 executable lines, from 2,512 after the restructure), `/wasd perf` and `/wasd setup status` removed, complexity limit of 10; 13-15 built on one branch and released together as v1.2.0 |
| 16 | `add-curseforge-publishing` ✅ done 2026-11-29, archived | `curseforge-publishing` | Every tag uploads to CurseForge (beta for `-beta` tags), with the two libraries as required dependencies; the README is the listing. Beta v1.2.1-beta.1, then v1.2.1 |
| 17 | `keybinds-follow-layout` ✅ done 2026-12-04, archived | changes to `key-binding-setup`, `edit-mode-setup`, `wasd-layout`, `options-panel` | The keys are temporary keybinds that follow the WASDBars layout, so each character chooses them with its layout; Shift-C opens the character sheet; saved keybinds and key copies are gone; the setup window shows a picture of the new keys. v1.3.0 |
| 18 | `follow-action-bar-1-keys-and-page` ✅ done 2026-12-06, archived | changes to `key-binding-setup`, `wasd-layout` | On the WASDBars layout action bar 2 gets action bar 1's saved keys (cluster keys and Shift-C win a clash, with a chat line), following Key Bindings changes live; orange text above the cluster when action bar 1 is off page 1 (stances only swap on page 1). v1.3.1 |
| 19 | `block-bar-paging-keys` (maybe: decide after 1.3.1 is in use) | changes to `key-binding-setup` | Shift-1…6 and Shift-mousewheel do nothing on the WASDBars layout, so action bar 1 can't be paged off page 1 by accident. Needs a spike: can a temporary keybind be "nothing"? |
| 20 | `upstream-layout-copy` | none | Pull request to LibEditModeOverride: `AddLayout` copying a chosen layout, then swap WASDBars' own copy step for it |

If the spike fails there is no fallback build: stop and rethink (for example, configure an existing bar addon into this shape and keep only the keybind and decoration parts).

## Tech Stack
- Lua 5.1 (WoW addon runtime)
- The game's own action buttons (`ActionButton1`–`ActionButton12`), arranged by the addon
- Target client: WoW Forever, interface `16001`, one plain `WASDBars.toc`. Forever (`WOW_PROJECT_ID == WOW_PROJECT_CAMELOT`) has the modern retail UI: retail-style frames, Edit Mode and the built-in addon profiler (confirmed by the spike). It's the only client, so no fallbacks for others
- Helper libraries are welcome when they mean less addon code. The player installs them from CurseForge and WASDBars declares them as TOC dependencies; they are never copied into the repo. In use: LibEditMode (bundles LibStub) and LibEditModeOverride. The addon still never replaces the game's action buttons, so no LibActionButton
- Development tooling (not shipped): luacheck, StyLua (pinned in `.stylua-version`), busted; GitHub Actions and the BigWigs packager for CI and releases

## Folder Layout
Standard WoW addon repository layout: **the repo root is the addon folder**. The TOC sits at the root and the game only loads files the TOC lists, so development files alongside are harmless. Folders are created when first needed.
```
WASDBars/                      repo root = addon folder
  WASDBars.toc
  Core/                        chat messages, combat queue, saved settings, slash commands, Startup.lua (loaded last)
  ActionBarCluster/            the WASD key shape, the cluster and its buttons, movement keys, its Edit Mode element
  MainBarReplacement/          action bar 2 in action bar 1's place, with action bar 1's art
  WasdLayoutMode/              moving the buttons and replacing action bar 1 while the WASDBars layout is active
  Keybinds/                    the keys around WASD as temporary keybinds, their button labels, and what loses a key
  EditModeLayouts/             reading, editing and saving Edit Mode layouts
  Setup/                       the setup window and flow, the first-time offer, restore
  Options/                     the options page
  tests/                       busted unit tests, one folder per feature folder
  scripts/                     dev setup
  openspec/                    specs and changes
  .github/workflows/           CI and releases
  .agents/  .claude/  skills-lock.json      Claude Code skills for this repo
  .pkgmeta                     packager config (what goes in the release zip)
  .luacheckrc  .stylua.toml  .stylua-version  .busted  .editorconfig  .gitattributes  .gitignore
  Makefile  README.md  CONTRIBUTING.md  INSTALL.md  CHANGELOG.md  LICENSE  CLAUDE.md
  docs/images/                 icon and screenshots, used by the README and the CurseForge listing
```

## Project Conventions

### Code Style
- Every addon file starts with `local ADDON, ns = ...`; the only globals are the SavedVariables tables (`WASDBarsDB`), the `SLASH_WASDBARS1` slash command, named StaticPopup dialogs, and named frames, which always start with `WASDBars` (for example `WASDBarsCluster`)
- **Logic files and game files:** in each feature folder, decisions live in logic files of plain functions (data in, data out, no game calls), unit tested; game files call the game directly, stay thin and are checked in-game. Naming and structure rules are in CLAUDE.md, Code rules
- Each file is one module on `ns`. The TOC lists logic and data files first, so any file may name them at the top; game files reach each other only inside functions. `Core/Startup.lua` loads last and connects game events to them
- StyLua formatting; luacheck must pass with zero warnings
- Plain-language user messages, prefixed `WASDBars:`
- **No per-frame work:** the addon reacts to events only; nothing runs every frame

### Architecture Patterns
- The addon **arranges the game's own action buttons**; it never creates action buttons, and never manages spells or macros. Everything an action button does (feedback, form following, drag and drop) is the game's
- The addon only adds to the game's functions with `hooksecurefunc`; it never replaces them
- The addon never changes saved keybinds. While a character is on the WASDBars layout it sets the keys listed in the keybind layout below as temporary keybinds (never saved), and clears them on any other layout
- The addon only ever writes its own account-wide "WASDBars" Edit Mode layout, and only after the player confirms setup (`add-layout-setup`); it never changes another layout. The cluster is its own Edit Mode element through LibEditMode
- Being on the WASDBars layout is the player's consent: action bar 1's buttons are in the cluster only while it is active, and back on action bar 1 on any other layout. The same goes for the mouse fix (on the WASDBars layout, action bar 1's empty frame and its Edit Mode selection stop catching the mouse, because action bar 2 sits on top of it) and for replacing action bar 1 with action bar 2 (action bar 1 see-through, action bar 1's art drawn on action bar 2)
- `/wasd restore` switches a character back to its layout from before setup, so the buttons go back to action bar 1 and the keys to its own keybinds
- Anything that moves, sizes or reparents the action buttons or the cluster, or changes keybinds, goes through the combat queue: run now if out of combat, otherwise run on `PLAYER_REGEN_ENABLED` with a single "will apply after combat" message. Exception: setup and restore refuse in combat instead

### Versioning
Releases are built from `v*` tags by GitHub Actions with the BigWigs packager (`.pkgmeta`) and published as GitHub Releases and on CurseForge (https://www.curseforge.com/wow/addons/wasdbars); see CLAUDE.md for the steps. The TOC has `## Version: @project-version@`; the packager replaces it with the tag (in every packaged file, so Lua must never spell that placeholder out), and in a git checkout `/wasd version` shows "Dev build."

### Testing Strategy
- **Unit tests (busted):** every logic file, run locally with `make check`, with plain data (no fakes of the game). GitHub Actions runs the same checks on every push and pull request.
- **In-game checks:** anything involving frames, the game's buttons or keybinds, using `/reload` and BugGrabber + BugSack. Each change's tasks.md ends with its in-game checklist. Claude Code reads BugGrabber's saved errors from the game's SavedVariables folder rather than having them copied across.
- **Performance:** the game's own addon profiler, on demand; the `/wasd perf` recorder was removed in `simplify-after-restructure`
- A change is done when `make check` passes and its in-game checks pass

### Git Workflow
- `main` branch; one branch per change named after it (for example `add-wasd-layout`)
- Conventional commit messages (`feat:`, `fix:`, `chore:`, `test:`, `docs:`, `perf:`)
- GitHub remote: https://github.com/afoozle/WASDBars (`origin`, over SSH); push `main` only
- When a change is finished: merge and archive the OpenSpec change

### Working with Claude Code
`CLAUDE.md` at the root tells Claude Code how this project works: the OpenSpec roadmap (grill each change at its start), the make targets, the code rules, and where to find the game folder, BugGrabber's saved errors and the taint log. Claude Code links the repo into the game's AddOns folder when asked. The player installs third-party addons (BugGrabber, BugSack) through CurseForge.

## Machines
- **MacBook:** development and play. All building and in-game checking happens here. Paths (Claude Code reads these directly; the player never copies data across):
  - Game folder: `/Applications/World of Warcraft/_forever_/`
  - AddOns: `_forever_/Interface/AddOns/` (WASDBars is a symlink to the repo root)
  - SavedVariables (written on `/reload`, logout or exit): `_forever_/WTF/Account/AFOOZLE/SavedVariables/` (`WASDBars.lua`, BugGrabber's errors in `!BugGrabber.lua`)
  - Taint log: `_forever_/Logs/taint.log` (only if `/console taintLog 1` is on and something was tainted)
  - Test characters: Zoolefa (druid, level 21, no mount until about level 40) and Deutscheb (rogue alt)
- **Windows PC:** installs WASDBars through the CurseForge app, like any other addon (or from GitHub by following `INSTALL.md`).
- WASDBars settings are account-wide on each machine (`SavedVariables: WASDBarsDB`); they don't sync between machines. Keybinds follow the game's own keybind saving.

## Domain Context
- Action bar 1 is the game's main bar, made of `ActionButton1`–`ActionButton12`. When a druid shifts form, the game switches what those same buttons show (Bear, Cat and Prowl each have their own bar), so moving the buttons moves every form's bar at once.
- Action bar 2 (shown in game menus as "Action Bar 2" or "Bottom Left") never pages with form. Its keybind commands are `MULTIACTIONBAR1BUTTON1`–`MULTIACTIONBAR1BUTTON12`.
- The player's target keybind layout:

  | Key | Binding command | Bar |
  |---|---|---|
  | Action bar 1's saved keys (1–9, 0, -, = by default) | `MULTIACTIONBAR1BUTTON1`–`12` | Action bar 2 (same in every form) |
  | Q, E, R, T, F, G, Z, X, C, V | `ACTIONBUTTON1`–`10` | Action bar 1 (changes with form) |
  | Mouse front side button (usually `BUTTON5`) | `ACTIONBUTTON11` | Action bar 1 |
  | Mouse back side button (usually `BUTTON4`) | `ACTIONBUTTON12` | Action bar 1 |
  | Shift-C | `TOGGLECHARACTER0` | Character sheet (C goes to the cluster) |
| W, A, S, D | movement | – |

- The number row is shown by the game's own action bar 2. WASDBars never draws it; setup turns it on and places it exactly on action bar 1 in the WASDBars layout.
- On the WASDBars layout the cluster's and action bar 2's labels are written by WASDBars (the game labels buttons with saved keys only), and the cluster's are restyled larger and centred, with mouse buttons shortened ("Mouse Button 5" → M5).
- Addons can't write files directly. The only way data leaves the game is SavedVariables, which the game writes to the `WTF` folder on `/reload`, logout or exit.

## Important Constraints
- **Combat lockdown:** the game's action buttons (and the frame holding them) cannot be moved, resized, reparented or shown/hidden by addon code in combat, and keybinds (including temporary ones, `SetOverrideBinding`) cannot be changed in combat. Touching them carelessly can make the game block actions ("Interface action blocked").
- Never change saved keybinds. Setup shows what the keys do on the WASDBars layout and what loses its key there before the player confirms.
- Fail quietly: no chat spam, no errors with Lua error reporting off.

## External Dependencies
- Runtime: LibEditMode and LibEditModeOverride (CurseForge, installed by the player; TOC dependencies and `.pkgmeta` required dependencies).
- Development (Mac): Homebrew, Python 3, a pinned StyLua in `.tools/`, and a project-local Lua 5.1 + LuaRocks (luacheck, busted), installed by `make setup`. BugGrabber + BugSack in game.
