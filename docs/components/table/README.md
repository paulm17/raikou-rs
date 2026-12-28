# Table

Rows of text under a heading for each column.

`build` draws every row. For a long table use `build_scrolling`, which draws only what shows. For anything but text in the cells use `build_content`, which also draws every row.

**Source:** `crates/raikou-widgets/table.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
let columns: Vec<raikou.widgets.Column> = [
    raikou.widgets.column("Position").width(100.0)
    raikou.widgets.column("Symbol").width(100.0)
    raikou.widgets.column("Name")
]
let elements: [[str; 3]; 5] = [
    ["6", "C", "Carbon"], ["7", "N", "Nitrogen"], ["39", "Y", "Yttrium"]
    ["56", "Ba", "Barium"], ["58", "Ce", "Cerium"]
]
raikou.widgets.table("Elements", move columns, 5)
    .build(mut v, "table", t) { row, col => elements[row][col].clone() }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- For `build_scrolling`, the app keeps a `ListState`.

## Made with

- `column(title: str) -> Column`
- `table(label: str, move columns: Vec<Column>, rows: u64) -> Table`

## Options of Column

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: f32` | `.Fill` | Width in points. |
| `align` | `align: ColumnAlign` | `.Start` | Where it lines up. |

## Options of Table

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `height` | `height: f32` | `320.0` | Height in points of the scrolling part, without the headings. Only for `build_scrolling`. |
| `row_height` | `height: f32` | `36.0` | Height of each row in points. |
| `striped` | nothing | off | Shades every other row. |
| `border` | nothing | off | An outline around the whole table. |
| `column_lines` | nothing | off | Lines between columns. |
| `row_lines` | `on: bool` | on | Lines between rows. On unless turned off. |

## Drawing it

- `Table.build(mut v: ui.View<M>, key: str, t: Theme, cell: |u64, u64| -> str)`: `cell` returns the text for a row and column, both counted from 0.
- `Table.build_content(mut v: ui.View<M>, key: str, t: Theme, cell: |mut ui.View<M>, u64, u64| -> ())`: Draws every row, with your own content in each cell. A row is as tall as its tallest cell, and never shorter than `row_height`.
- `Table.build_scrolling(mut v: ui.View<M>, key: str, t: Theme, s: ListState, cell: |u64, u64| -> str, on_change: |ListState| -> M)`: Draws only the rows in view, and lets the user choose one. `on_change` is given the state to keep, whose `selected` is the chosen row.

## Screen readers

A list with its label, and which row is chosen.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
