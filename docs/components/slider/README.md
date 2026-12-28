# Slider

Picks a number by dragging, clicking or pressing the arrow keys. The app owns the value and passes it in on every draw.

**Source:** `crates/raikou-widgets/slider.blood` · **Standalone:** uses no other widget files, used by 1

## Example

```blood
raikou.widgets.slider<Msg>("Volume", s.value)
    .build(mut v, "volume", t) { value => .Moved { value } }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `slider(label: str, value: f32) -> Slider<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `range` | `min: f32, max: f32` | 0 to 100 | Lowest and highest value. Starts as 0 to 100. |
| `step` | `step: f32` | `1.0` | Values land on multiples of this, counted from the lowest. 0 allows any value. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `radius` | `size: ControlSize` | fully rounded | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `marks` | `marks: [f32]` | none | Draws a dot at each of these values. The thumb still stops at every `step`. |
| `spoken` | `words: str` | none | What a screen reader says for the current value, when the number means little by itself. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |f32| -> M)`: `on_change` is given the new value and returns what to send.

## Screen readers

A button with its label and value. Space steps forward.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
