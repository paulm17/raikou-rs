# Center

Puts what is in it in the middle, both ways.

**Source:** `crates/raikou-widgets/center.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.center()
    .height(.Fixed(120.0))
    .build(mut v, "center") { mut v =>
        raikou.widgets.label("In the middle").build(mut v, "words", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `center() -> Center`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `inline` | nothing | off | Only as wide as its content, to sit beside other things in a row. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | Centring from top to bottom shows only when it is taller than its content. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`: Several children sit side by side.

## Screen readers

Nothing of its own; what is inside speaks for itself.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
