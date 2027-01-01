# Changing FloatingIndicator

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/floating_indicator.blood`
- Look: `crates/raikou-style/floating_indicator_recipe.blood`
- Tests: `crates/raikou-widgets/floating_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/floating_indicator_recipe_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/floating_indicator_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/floating_indicator_recipe.blood`: `floating_indicator_recipe`

## Watch out for

- Blood's `v.shared` moves it: when something with the same name is drawn elsewhere, it starts from where the last one was.
- With reduced motion it jumps.
- SegmentedControl has its own, drawn in a grid, and looks the same.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
