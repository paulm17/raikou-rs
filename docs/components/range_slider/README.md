# RangeSlider

Picks a lowest and a highest number with two thumbs on one track.

The app keeps a `RangeValue`. Pass the id it is sent to `move_focus`, so that the arrow keys move the thumb that was last dragged:

```blood
.Price { value, id } => {
    s.price = value
    raikou.widgets.move_focus(id, mut cmds)
}
```

**Source:** `crates/raikou-widgets/range_slider.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.range_slider("Price", s.value)
    .build(mut v, "price", t) { value, id => .Moved { value, id } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps a `RangeValue`, and passes the id it is sent to `raikou.widgets.move_focus`, or arrow keys don't move the thumb just dragged.

## Made with

- `range_value(from: f32, to: f32) -> RangeValue`
- `range_slider(label: str, value: RangeValue) -> RangeSlider`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `thumb_labels` | `from: str, to: str` | "lowest", "highest" | What screen readers say after the label for each thumb. Starts as "lowest" and "highest". |
| `range` | `min: f32, max: f32` | 0 to 100 | Lowest and highest value there is. Starts as 0 to 100. |
| `step` | `step: f32` | `1.0` | Values land on multiples of this, counted from the lowest. 0 allows any value. |
| `gap` | `gap: f32` | `10.0` | The least there can be between the thumbs. One that comes closer pushes the other along. Use a multiple of the step. Starts at 10. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `radius` | `size: ControlSize` | fully rounded | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `marks` | `marks: [f32]` | none | Draws a dot at each of these values. The thumbs still stop at every `step`, unless `only_marks` is on. |
| `only_marks` | `on: bool` | off | The thumbs stop only at the marks, never both at one, and `step` and `gap` don't apply. It takes two marks or more. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |RangeValue, ui.Id| -> M)`: `on_change` is given the new value and an id for `move_focus`, and returns what to send.

## Screen readers

Two buttons, each with its own label and value.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
