# Space

An empty gap between two things. For even gaps between many, use a Stack or Group.

**Source:** `crates/raikou-widgets/space.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.label("Above").build(mut v, "above", t)
raikou.widgets.space().height(.Xl).build(mut v, "gap")
raikou.widgets.label("Below").build(mut v, "below", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `space() -> Space`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `size: ControlSize` | `0.0` | How wide the gap is. |
| `height` | `size: ControlSize` | `0.0` | How tall the gap is. |
| `points` | `width: f32, height: f32` | none | An exact width and height, in points. |

## Drawing it

- `build(mut v: ui.View<M>, key: str)`

## Screen readers

Skipped.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
