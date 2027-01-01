# Changing SemiCircleProgress

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/semi_circle_progress.blood`
- Look: `crates/raikou-style/loading_indicator_recipe.blood`
- Look: `crates/raikou-style/ring_progress_recipe.blood`
- Tests: `crates/raikou-widgets/display_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/ring_progress_recipe_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/semi_circle_progress_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/loading_indicator_recipe.blood`: `TURN`
- `crates/raikou-style/ring_progress_recipe.blood`: `ring_track`

## Watch out for

- The line sits half its own width inside the edge, as in Mantine.
- With reduced motion it jumps.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
