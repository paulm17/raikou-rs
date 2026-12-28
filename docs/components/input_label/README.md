# InputLabel

The label above a control that draws none of its own, such as a Slider.

**Source:** `crates/raikou-widgets/input_label.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.input_label("Volume").build(mut v, "volume-label", t)
raikou.widgets.slider<Msg>("Volume", s.volume).build(mut v, "volume", t) { value => .Volume { value } }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `input_label(text: str) -> InputLabel`: Give the control the same label, since a screen reader skips this one.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `.Sm` | Sets the text size, to match the control's. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Skipped, so give the control the same label.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
