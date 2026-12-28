# ScrollArea

A box whose content scrolls up and down when it doesn't fit.

**Source:** `crates/raikou-widgets/scroll_area.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.scroll_area()
    .height(.Fixed(200.0))
    .pad(.Xs)
    .gap(.Xs)
    .build(mut v, "area") { mut v =>
        for i in 1..=20 { raikou.widgets.label("Row $i").size(.Sm).build(mut v, "$i", t) }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `scroll_area() -> ScrollArea`: Fills the space its parent has left. Give it a `height` if the parent has no fixed height.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `height` | `height: Length` | `.Fill` | How tall it is. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `pad` | `size: ControlSize` | `0.0` | Space inside. |
| `gap` | `size: ControlSize` | none | Space between children. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`

## Screen readers

Whatever is inside.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
