# Changing AppShell

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/app_shell.blood`
- Look: `crates/raikou-style/app_shell_recipe.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/breakpoint_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/app_shell_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/breakpoint.blood`: `Responsive`, `responsive`. Also used by grid, simple_grid
- `crates/raikou-style/app_shell_recipe.blood`: `app_shell_recipe`

## Watch out for

- The header's line is part of its height, as a border is in Mantine.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
