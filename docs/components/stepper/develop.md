# Changing Stepper

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/stepper.blood`
- Look: `crates/raikou-style/stepper_recipe.blood`
- Tests: `crates/raikou-widgets/stepper_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/stepper_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/stepper_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [LoadingIndicator](../loading_indicator/develop.md): `loading_indicator`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/stepper_recipe.blood`: `StepLook`, `StepState`, `step_icon_size`, `step_recipe`

## Watch out for

- Tiny text under the circle tells screen readers what the tick or indicator shows.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
