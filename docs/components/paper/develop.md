# Changing Paper

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/paper.blood`
- Look: `crates/raikou-style/paper_recipe.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/surface_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/paper_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/paper_recipe.blood`: `paper_recipe`. Its functions are also called by the recipes of carousel, notification, overlay, segmented_control

## Watch out for

- `shadow_shape` in its recipe also gives Card its shadow.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
