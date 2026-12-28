# Paper

A themed surface that groups content, with an optional outline and shadow.

**Source:** `crates/raikou-widgets/paper.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.paper()
    .shadow(.Xs)
    .pad(.Xl)
    .build(mut v, "paper", t) { mut v =>
        raikou.widgets.label("Paper is the simplest surface.").build(mut v, "words", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `paper() -> Paper`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |
| `pad` | `size: ControlSize` | `0.0` | Space inside all four edges. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `shadow` | `size: ControlSize` | none | Draws a shadow. |
| `border` | nothing | off | Draws an outline. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
