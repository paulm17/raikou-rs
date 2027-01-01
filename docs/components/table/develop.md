# Changing Table

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/table.blood`
- Look: `crates/raikou-style/list_recipe.blood`
- Tests: `crates/raikou-widgets/structure_tests.blood`, `crates/raikou-widgets/layout_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/structure_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/table_panel.blood`

## Uses

- [list_state](../_shared/list_state.md): `ListSize`, `ListState`, `draw_scrollbar`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/list_recipe.blood`: `ListRowState`, `TableLook`, `list_row_color`, `table_recipe`. Also used by list_state, sortable, tree. Its functions are also called by the recipes of accordion, nav_link, tabs

## Watch out for

- `build_scrolling` draws only the rows in view with [list_state](../_shared/list_state.md). A 10,000-row table must stay smooth.
- `ui` can't size a column to its content, so `.Hug` acts as `.Fill`.

## Inside the file

- `open_table`: Starts the table and draws its headings.
- `column_line`: The line before a column, if the table has them.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
