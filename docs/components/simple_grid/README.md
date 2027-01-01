# SimpleGrid

Columns of equal width, filled row by row. For columns of other widths use Grid.

**Source:** `crates/raikou-widgets/simple_grid.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.simple_grid()
    .cols(3)
    .gap(.Md)
    .build(mut v, "grid") { mut v =>
        for i in 1..=6 {
            raikou.widgets.paper().border().pad(.Sm).build(mut v, "$i", t) { mut v =>
                raikou.widgets.label("$i").build(mut v, "n", t)
            }
        }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `simple_grid() -> SimpleGrid`: One column, until told otherwise.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `cols` | `count: u64` | `responsive(1.0)` | How many columns. |
| `cols_above` | `size: ControlSize, count: u64` | none | Uses `count` columns when the window is at least as wide as a breakpoint: 576, 768, 992, 1200 or 1408 points. A larger breakpoint wins over a smaller one. |
| `gap` | `size: ControlSize` | `16.0` | Space between columns, and between rows. |
| `row_gap` | `size: ControlSize` | the same as `gap` | Space between rows, if it isn't the same as between columns. Needs `build_each`. |
| `min_column_width` | `available: f32, least: f32` | none | As many columns as fit, each at least `least` points wide. `available` is the width the grid has. Replaces `cols`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`: Each thing `body` draws directly takes the next cell. Give it a `.Fill` width to fill the cell.
- `build_each(mut v: ui.View<M>, key: str, count: u64, child: |mut ui.View<M>, u64| -> ())`: Draws `count` cells. `child` draws what is in the one with the given index.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
