# Changing Skeleton

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/skeleton.blood`
- Look: `crates/raikou-style/skeleton_recipe.blood`
- Tests: `crates/raikou-widgets/skeleton_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/skeleton_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/skeleton_panel.blood`

## Uses

None.

## Used by

- [Stat](../stat/develop.md): `skeleton`

## Looks and sums it calls

- `crates/raikou-style/skeleton_recipe.blood`: `skeleton_pulse`, `skeleton_recipe`

## Watch out for

- The pulse is drawn on a canvas that must be told its width, so the box cuts off what is too much.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
