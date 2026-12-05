<p align="center">
  <img src="https://raw.githubusercontent.com/afoozle/WASDBars/main/docs/images/icon.png" alt="WASDBars icon: Q W E R, A S D F and Z X C V keys with W, A, S and D lit in gold" width="160">
</p>

<h1 align="center">WASDBars</h1>

<p align="center"><em>Your action bar, shaped like your keyboard.</em></p>

Have you ever wanted your action bar to be shaped around your actual hotkeys?

Do you struggle to remember what the hell you bound your keys to in the middle of a fight?

Have you ever pressed **F** in a boss fight, only to realise that **F** was Assist Target, and you have never once in your life wanted to assist your target?

**Well, wish no more!** Introducing... **WASD Bars!**

WASD Bars takes your main action bar and puts them in the shape of the keys around your movement keys. Then it sets the keys around them to match, on the characters you choose, so you can drag and drop your skills however you like. It's almost as if somebody looked at a keyboard!

- **No more forgetting buttons!** Your ability is where your finger already is.
- **No more rebinding around your movement keys!** The keys around WASD fire the cluster whenever you're on the WASDBars layout, and go back to your own keybinds when you're not. Your saved keybinds are never touched.
- **No more squinting at tiny corner text!** Every button shows its key in big, bold letters. Even from the couch. Not big enough? Make it massive in Edit Mode

Built for a feral druid who got tired of forgetting what each form had its keys bound to. Works for every class, particularly great for classes with stances or forms. Batteries not included. Keyboard sold separately.

*But wait, there's more!*

![The WASD cluster in game](https://raw.githubusercontent.com/afoozle/WASDBars/main/docs/images/screenshots/cluster.png)

## What it does

- **The WASD cluster:** action bar 1's twelve buttons move into the shape of Q, E, R, T, F, G, Z, X, C, V and the two mouse side buttons, with W, A, S and D drawn between them as arrow keys.
- **Your buttons:** they are the game's own buttons, so they still change with your form or stance, show cooldowns and range, and you can change them by just dragging and dropping.
- **Action bar 2 takes action bar 1's place:** it sits exactly where action bar 1 was and gets action bar 1's border and button frames, and action bar 1's keys (1–0, - and = unless you've changed them).
- **Move and scale it in Edit Mode:** select WASDBars like any other bar, drag it, or change its scale.
- **Large key labels:** each button shows its key in big text at the bottom, or the game's own small corner text if you prefer.

## Setup

On first login WASDBars offers to set up, or type `/wasd setup`. A window will then list every change:

- It creates its own **WASDBars** Edit Mode layout, copied from the one you're using. Your other layouts are never changed so you can revert back anytime you want
- It moves action bar 1's buttons into the cluster, puts action bar 2 in action bar 1's place, hides the gryphons and moves the chat window up to make room.
- It shows a picture of the keys you'll have: Q to V and your mouse side buttons on the cluster, the number row on action bar 2, and Shift-C for your character sheet (C is in the cluster now). It also lists anything that's left without a key.

The buttons and the keys are WASDBars' only while the WASDBars layout is active. Switch to another layout and they're back on action bar 1 and your own keybinds, so each character picks for itself.

## Restoring your old bars

Type `/wasd restore` or head on into the addon options and click the shiny red button. You're switched back to your old layout, and action bar 1's buttons and your own keybinds come back with it. Then delete the WASDBars layout in Edit Mode if you like.

## Commands

- `/wasd setup`: set up the layout and its keys
- `/wasd restore`: restore this character's old bars
- `/wasd options`: open the options
- `/wasd help`: list the commands

## Good to know

- Requires **LibEditMode** and **LibEditModeOverride**; use CurseForge to install them for you.
- The cluster's position and scale are saved per computer, so a second computer starts with the default position.

## Frequently asked questions

**Did you use an LLM to make this? I don't like LLMs?**

I sure did, hand crafted artisanally programmed in a giant auto-complete machine. If that's not your jam, cool, look elsewhere

**But I don't use WASD?**

Okay. Don't install this addon then.

**I use ESDF. Can I have ESDF Bars?**

You can have a GitHub issue. Write a nice one please. Or better yet, fire up claude and send me a Pull Request.

**Will it break my other characters?**

No. A character's bars and keys only change while it's on the WASDBars layout, and only once you've run setup on it. Your saved keybinds are never touched.

**Can I have it on my druid but not my alt?**

Yes. The layout is picked per character, and the keys come with it. Set up the druid, leave the alt on its own layout.

**Does it change my spells or macros?**

No. They're the game's own buttons with your own spells on them. WASD Bars just moves them into a visible shape

**Why is the chat window moving?**

Because the keys need somewhere to live, and your chat window was standing in the way. If you don't like that, just move things where you like in Edit Mode, including the WASDBar.

**Where did Attack Target go? It used to be on T.**

T is in the cluster on the WASDBars layout. Setup warned you, in orange, in a list. Attack Target is in Key Bindings, waiting for you to give it a key that isn't in the cluster.

**What about C for my character sheet?**

C is in the cluster, so Shift-C opens your character sheet on the WASDBars layout. Other layouts still have plain C.

**I rebound Q in Key Bindings and nothing happened?**

On the WASDBars layout the cluster's keys belong to the cluster. Your new bind is saved and works on every other layout. Any key outside the cluster works everywhere.

**How do I change action bar 2's keys?**

Bind them to action bar 1 in Key Bindings ("Action Button 1" to "Action Button 12"). On the WASDBars layout action bar 2 takes whatever keys action bar 1 has, straight away. Put a cluster key like Q there and the cluster keeps it; WASDBars tells you in chat.

**My stances stopped changing the buttons, and there's orange "Page 4" text above them?**

You've paged action bar 1 (Shift-1 to Shift-6, or Shift and the mouse wheel, do that), and the game only swaps in your stance or form bar on page 1. Press the key the text names, Shift-1 out of the box, to go back.

**Can I make it bigger?**

Yes. Open Edit Mode, select WASDBars and use the Scale slider. Go wild.

**I don't like it. How do I get my old bars back?**

`/wasd restore`. No hard feelings.

## Installing

Install it with the [CurseForge app](https://www.curseforge.com/wow/addons/wasdbars), which brings in LibEditMode and LibEditModeOverride for you. Or download the latest zip from [Releases](https://github.com/afoozle/WASDBars/releases/latest) and follow **[INSTALL.md](https://github.com/afoozle/WASDBars/blob/main/INSTALL.md)** (Windows and macOS).

## Developing

See **[CONTRIBUTING.md](https://github.com/afoozle/WASDBars/blob/main/CONTRIBUTING.md)**.

Found a bug or have an idea? [Open an issue on GitHub](https://github.com/afoozle/WASDBars/issues). I might even do it if I get motivated. Ultimately this addon scratches an itch for me, it might not for you

## License

MIT; see [LICENSE](https://github.com/afoozle/WASDBars/blob/main/LICENSE).
