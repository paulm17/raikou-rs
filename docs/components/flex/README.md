# Flex

A Stack whose direction is an option, with Mantine's defaults: a row without gaps.

**Source:** `crates/raikou-widgets/flex.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.flex()
    .gap(.Md)
    .build(mut v, "flex") { mut v =>
        raikou.widgets.button<Msg>("One").build(mut v, "1", t)
        raikou.widgets.button<Msg>("Two").size(.Lg).build(mut v, "2", t)
        raikou.widgets.button<Msg>("Three").build(mut v, "3", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `flex() -> Flex`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `direction` | `direction: Direction` | `.Row` | In a row or a column. |
| `gap` | `size: ControlSize` | none | Space between children. None unless set. |
| `row_gap` | `size: ControlSize` | the same as `gap` | Space between rows, if it isn't the same as between columns. |
| `column_gap` | `size: ControlSize` | the same as `gap` | Space between columns, if it isn't the same as between rows. |
| `align` | `align: ui.Align` | `.Start` | Where children sit across the direction. To stretch one, give it `.Fill` instead. |
| `justify` | `justify: ui.Justify` | `.Start` | Where children sit along the direction when there is room to spare. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`
- `build_each(mut v: ui.View<M>, key: str, count: u64, child: |mut ui.View<M>, u64| -> ())`: Draws `count` children. `child` draws the one with the given index. A reversed direction needs this, and a screen reader then reads them in the reversed order.
- `build_wrapped(mut v: ui.View<M>, key: str, available: f32, widths: [f32], child: |mut ui.View<M>, u64| -> ())`: A row that starts a new line whenever the next child doesn't fit. `available` is the width it has, and `widths` the width of each child, in points.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
