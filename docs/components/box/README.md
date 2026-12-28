# Box

A plain container with a size, padding, and any fill or outline the app asks for. For a themed surface use Paper.

**Source:** `crates/raikou-widgets/box.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.box()
    .max_width(240.0)
    .pad(.Md)
    .radius(.Md)
    .fill(t.surface_hover).border(t.border)
    .build(mut v, "box") { mut v =>
        raikou.widgets.label("A plain container").build(mut v, "words", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `box() -> Box`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |
| `max_width` | `pt: f32` | no limit | Stops it growing past this many points. |
| `pad` | `size: ControlSize` | `0.0` | Space inside all four edges. |
| `fill` | `color: ui.Color` | none | The background colour. |
| `border` | `color: ui.Color` | none | A one-point outline. |
| `radius` | `size: ControlSize` | `0.0` | Rounding of the corners. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`

## Screen readers

Nothing of its own; what is inside speaks for itself.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
