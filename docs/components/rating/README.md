# Rating

A row of stars to pick a number from, or to show one.

**Source:** `crates/raikou-widgets/rating.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.rating<Msg>("Score", s.value)
    .on_change { value => .Rate { value } }
    .on_hover(s.hovered) { value => .Point { value } }
    .build(mut v, "rating", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- For the preview while hovering, the app keeps the value `on_hover` sends and passes it back.

## Made with

- `rating(label: str, value: f32) -> Rating<M>`: Without `on_change` it only shows the value.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `count` | `count: u64` | `5` | How many stars. Starts at 5. Call it before `on_change`. |
| `halves` | nothing | off | Lets the user pick half a star. Call it before `on_change`. |
| `clearable` | nothing | off | A click on the current value goes back to none. |
| `icons` | `full: str, empty: str` | filled stars | SF Symbols in place of the stars: one that counts, and one that doesn't. |
| `color` | `hue: Hue` | `.Yellow` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `on_change` | `message: \|f32\| -> M` | none | `message` is given the new value and returns what to send. |
| `on_hover` | `hovered: Option<f32>, message: \|Option<f32>\| -> M` | none | Shows what a click would pick. The app keeps what `message` is given and passes it back as `hovered` on the next draw. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Like a Slider: a button with its label and value. Space steps forward.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
