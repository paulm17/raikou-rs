# Stack

Children one after another with even gaps, top to bottom unless `horizontal`.

**Source:** `crates/raikou-widgets/stack.blood` · **Standalone:** uses no other widget files, used by 2

## Example

```blood
raikou.widgets.stack().gap(.Sm).build(mut v, "lines") { mut v =>
    raikou.widgets.label("First").build(mut v, "first", t)
    raikou.widgets.label("Second").build(mut v, "second", t)
}
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `stack() -> Stack`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `horizontal` | nothing | off | Puts them side by side. |
| `gap` | `size: ControlSize` | `16.0` | Space between children. Starts at `Md`. |
| `align` | `align: ui.Align` | `.Start` | Where children sit across the stack. To stretch one, give it `.Fill` instead. |
| `justify` | `justify: ui.Justify` | `.Start` | Where children sit along the stack when there is room to spare. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
