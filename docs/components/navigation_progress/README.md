# NavigationProgress

A thin bar along the top of the window while something loads, such as the next page. Nobody knows how long that takes, so it moves by itself and slows down near the end.

The app keeps a `NavProgress`, and hands back each `NavTick` it is sent:

```blood
impl raikou.widgets.NavMsg for Msg { fn from_nav(tick: raikou.widgets.NavTick) -> Msg { .Nav { tick } } }

.Open => s.nav.start(mut cmds)
.Loaded => s.nav.complete(mut cmds)
.Nav { tick } => s.nav.tick(tick, mut cmds)
```

**Source:** `crates/raikou-widgets/navigation_progress.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.group().gap(.Xs).build(mut v, "buttons") { mut v =>
    raikou.widgets.button<Msg>("Start").on_click(.Start).build(mut v, "start", t)
    raikou.widgets.button<Msg>("Stop").variant(.Default).on_click(.Stop).build(mut v, "stop", t)
    raikou.widgets.button<Msg>("Complete").variant(.Default).on_click(.Complete).build(mut v, "complete", t)
}
// Directly inside window_root. Each button calls the NavProgress method of its name:
raikou.widgets.navigation_progress(s.nav)
    .build(mut v, "nav", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps a `NavProgress`, its message implements `NavMsg`, and it hands back each `NavTick`.

## Made with

- `navigation_progress(state: NavProgress) -> NavigationProgress`

## What `NavProgress` can do

- `start(mut cmds: ui.Cmds<M>)`: Shows the bar and keeps it moving, without ever filling it.
- `stop()`: Leaves the bar where it is.
- `complete(mut cmds: ui.Cmds<M>)`: Fills the bar, then hides it.
- `reset()`: Hides the bar at once and goes back to the start.
- `set(value: f32)`: Shows the bar at `value`, from 0 to 100. A moving bar goes on from there.
- `increment(mut cmds: ui.Cmds<M>)`: One `step` further. Reaching the end hides the bar, as `complete` does.
- `decrement()`: One `step` back.
- `tick(tick: NavTick, mut cmds: ui.Cmds<M>)`: Call this with every `NavTick` the app is sent.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `height` | `pt: f32` | `3.0` | Height in points. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`: Call it directly inside `window_root`, after the page. It lies over the page and never gets in the way of a click.

## Screen readers

A picture with the percentage.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
