# Circuit Breaker

A small Godot 4 clicker about pressing a big red button. That is the whole game
right now, and this README is not going to pretend otherwise.

It is early. The menu works, the button works, the counter goes up. Everything
past that is a plan, not a feature.

---

## What actually happens when you run it

1. The title screen loads: tiled wall background, a lightbulb, a neon sign, and
   a chunky circuit button under the word **Play**.
2. You click Play. The game swaps to `Level 1`.
3. You click the button in the middle of the orange room. Your point counter
   goes up by one. Forever.

There is no fail state, no timer, and no way back to the menu. You close the
window when you are done. Honest work.

---

## Running it

You need **Godot 4.7** or newer.

```bash
git clone https://github.com/AhsanSDev/Circuit-Breaker
cd Circuit-Breaker
```

Import the folder in Godot and hit play. The main scene is `Scenes/main.tscn`.

Prebuilt Windows binaries are **not** in the repo - a Godot export is over
100 MB, which is past GitHub's file size limit. To make your own, use the
`CirCuit Breaker` preset already configured in `export_presets.cfg`:

```
Project > Export... > CirCuit Breaker > Export Project
```

That drops `Circuit Breaker.exe` in the project root, where `.gitignore`
politely keeps it out of your commits.

> On Windows the project renders through D3D12 and uses Jolt for 3D physics.
> Neither matters yet, but that is what the project file says.

---

## Controls

| Input | What it does |
| :--- | :--- |
| Left click on the Play button | Loads `Level 1` |
| Left click on the circuit button | +1 point |

No keyboard bindings exist yet. Spacebar does nothing. Sorry.

---

## How it is put together

```
Scenes/
  main.tscn      Title screen. Play button swaps scenes.
  Level 1.tscn   The clicker. Button, label, point counter, GameManager.
  Shop.tscn      A purple background and a camera. Nothing else. Yet.

Scripts/
  texture_button.gd   Six lines. Changes the scene to Level 1.
  playing_button.gd   Adds a point, rewrites the label.
  game_manager.gd     Holds an integer. Can increment it.

BGs/              The tiling wall texture, recoloured per scene.
Circuit button/   Three button states: normal, hover, pressed.
addons/           Daydream DEMO font + the WakaTime time-tracking plugin.
```

The entire gameplay logic is about twenty lines of GDScript. You can read all
of it faster than you can read this section.

---

## Known rough edges

These are real and worth knowing before you file a bug:

- **Points do not persist.** `GameManager` is a plain node living inside
  `Level 1`, not an autoload. Leave the scene and the score is gone.
- **The counter changes case.** The label starts as `Points: 0` and becomes
  `points: 1` on the first click, because the scene and the script disagree
  about capitalisation.
- **The shop is unreachable.** `Shop.tscn` exists but nothing links to it and
  it contains no shop.
- **There are no published downloads.** Until a Release exists, playing it
  means installing Godot and running it from source.

---

## Where this is headed

The name promises risk and voltage. Delivering on that roughly means:

- A charge meter that punishes you for holding too long
- Points that survive a scene change
- Something to spend them on in that empty purple room
- Keyboard input, so the mouse gets a break

Nothing above is implemented. When it is, this section shrinks and the one at
the top grows.

---

## Credits

Built in Godot by [AhsanSDev](https://github.com/AhsanSDev).
Typeface: Daydream DEMO. Time tracked with godot_super-wakatime (MIT).
