# Changing Grid

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/grid.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/breakpoint_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/grid_panel.blood`

## Uses

- [Group](../group/develop.md): `wrap_lines`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/breakpoint.blood`: `Responsive`, `responsive`. Also used by app_shell, simple_grid

## Watch out for

- The gap is shared out as padding inside the cells, so that the columns of every row line up.
- Empty columns before a cell are a grid column of their own, with a spacer in it.
- Cells are drawn in their `order`, so a screen reader reads them that way too.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
