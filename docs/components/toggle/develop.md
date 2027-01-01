# Changing Toggle

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/toggle.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Look: `crates/raikou-style/toggle_recipe.blood`
- Tests: `crates/raikou-widgets/inputs_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/button_recipe_tests.blood`, `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/toggle_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/button_recipe.blood`: `Variant`
- `crates/raikou-style/choice_recipe.blood`: `ChoiceState`
- `crates/raikou-style/toggle_recipe.blood`: `toggle_recipe`, `toggle_size`

## Watch out for

- When it is off it is neutral, whatever its variant and colour.
- For on or off in a form use a [Switch](../switch/README.md), and for one of several a [SegmentedControl](../segmented_control/README.md).

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
