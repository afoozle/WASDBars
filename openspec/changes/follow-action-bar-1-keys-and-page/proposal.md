# Proposal: Action bar 2 follows action bar 1's keys, and the page shows

## Why
Two things a second player hit on v1.3.0:
1. He had action bar 1 on \`, 1, 2 … -, not 1 … =. On the WASDBars layout action bar 2 always gets 1 … =, so his number row no longer matched what he had bound.
2. He pressed Shift-4 by accident. Action bar 1 went to page 4, and the game only swaps in a stance or form bar on page 1, so his warrior's stances stopped changing the cluster. The game's own page number sits beside action bar 1, but the WASDBars layout hides it, so nothing showed what had happened.

## What Changes
- **Action bar 2 gets action bar 1's keys:** on the WASDBars layout, action bar 2's button n gets the saved keys of action bar 1's button n (both keys if there are two), instead of a fixed 1 … =. An unbound button gives no key. The cluster's keys and Shift-C win a clash, and a clash prints one chat line.
- **Live:** changing keys in the game's Key Bindings menu rebuilds the temporary keybinds and labels straight away, through the combat queue.
- **Setup window:** the "lose" list uses the real keys, and when action bar 1's keys aren't 1 … =, one line under the key picture lists the keys action bar 2 will use.
- **Page label:** while action bar 1 isn't on page 1 on the WASDBars layout, orange text beside the cluster says which page it's on and the key for page 1.
- **Not in this change:** blocking the paging keys on the WASDBars layout (`block-bar-paging-keys`, a maybe for after 1.3.1).

## Depends on
`keybinds-follow-layout`

## Impact
- `Keybinds/` (key groups, plan, game file), `ActionBarCluster/` (page label), `Setup/SetupWindow.lua`, `Core/Startup.lua` (events), tests
- Specs `key-binding-setup`, `wasd-layout`; `README.md` FAQ, `CHANGELOG.md`, `openspec/project.md`
- Released as v1.3.1
