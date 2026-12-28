# ColorPicker

A square of every strength and brightness of one hue, a slider for the hue, and, if asked for, one for the opacity and ready-made colours.

The app keeps a `raikou.core.Hsv`. Its `hex` and `color` give the colour to use.

**Source:** `crates/raikou-widgets/color_picker.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.color_picker("Accent", s.color)
    .build(mut v, "accent", t) { color => .Picked { color } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps a `raikou.core.Hsv`.

## Made with

- `color_picker(label: str, color: Hsv) -> ColorPicker`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `opacity` | nothing | off | Adds a slider for how much can be seen through the colour, and shows the colour beside it. |
| `show_hex` | nothing | off | Writes the colour's hex value under the sliders. |
| `swatches` | `colors: [Hsv]` | none | Ready-made colours, under everything else. |
| `per_row` | `count: u64` | `7` | How many ready-made colours there are side by side. Starts at 7. |
| `size` | `size: ControlSize` | `.Sm` | Also sets the width. |
| `part_labels` | `square: str, hue: str, opacity: str` | "saturation and brightness", "hue", "opacity" | What screen readers call the square and the two sliders, after the label. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |Hsv| -> M)`: `on_change` is given the new colour and returns what to send.

## Screen readers

A slider-like button for the square and for each slider, each with its label.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
