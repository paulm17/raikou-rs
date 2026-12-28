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

## Options of GridCell

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `span_above` | `size: ControlSize, span: u64` | none | Takes `span` columns when the window is at least as wide as a breakpoint: 576, 768, 992, 1200 or 1408 points. A larger breakpoint wins over a smaller one. |

## Options of Grid

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `gap` | `size: ControlSize` | `16.0` | Space between columns, and between rows. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>, u64| -> ())`: `body` draws the content of each cell, given its index.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
