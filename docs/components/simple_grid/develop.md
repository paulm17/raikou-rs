# Changing SimpleGrid

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/simple_grid.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/breakpoint_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/simple_grid_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/breakpoint.blood`: `Responsive`, `responsive`. Also used by app_shell, grid

## Watch out for

- `ui` grids have one gap for both directions. `build_each` makes every row a grid of its own to have two.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
