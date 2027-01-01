# Grid

Rows of twelve columns, where each cell says how many it takes.

**Source:** `crates/raikou-widgets/grid.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
let cells: Vec<raikou.widgets.GridCell> = [raikou.widgets.grid_cell(4), raikou.widgets.grid_cell(8)]
raikou.widgets.grid(cells)
    .gap(.Md)
    .build(mut v, "grid") { mut v, i =>
        raikou.widgets.paper().border().pad(.Sm).build(mut v, "cell", t) { mut v =>
            raikou.widgets.label("Cell ${i + 1}").build(mut v, "n", t)
        }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `grid_cell(span: u64) -> GridCell`: Takes `span` of the twelve columns.
- `grid(move cells: Vec<GridCell>) -> Grid`: Cells go to a new row when the twelve columns are used up.
- `grid_cell_auto() -> GridCell`: Takes what the others leave of its row. Several of these share it equally.

## Options of GridCell

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `span_above` | `size: ControlSize, span: u64` | none | Takes `span` columns when the window is at least as wide as a breakpoint: 576, 768, 992, 1200 or 1408 points. A larger breakpoint wins over a smaller one. |
| `offset` | `columns: u64` | none | Leaves this many columns empty before it. |
| `offset_above` | `size: ControlSize, columns: u64` | none | The same, when the window is at least as wide as a breakpoint. |
| `order` | `number: i64` | `0` | Cells with a lower number come first. They all start at 0, in the order they are given. |
| `order_above` | `size: ControlSize, number: i64` | none | The same, when the window is at least as wide as a breakpoint. |
| `align` | `align: Align` | the grid's | Where its content sits in a taller row. Replaces the grid's `align` for this cell. |

## Options of Grid

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `columns` | `count: u64` | `12` | How many columns a row has. |
| `gap` | `size: ControlSize` | `16.0` | Space between columns, and between rows. |
| `row_gap` | `size: ControlSize` | the same as `gap` | Space between rows, if it isn't the same as between columns. |
| `grow` | nothing | off | Cells share out the columns that are left over in their row. |
| `justify` | `justify: ui.Justify` | `.Start` | Where the cells of a row sit when columns are left over. |
| `align` | `align: Align` | `.Start` | Where the content of each cell sits in a taller row. Content with a `.Fill` height is as tall as the row. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>, u64| -> ())`: `body` draws the content of each cell, given its index.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
