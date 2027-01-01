# Changing Switch

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/switch.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Look: `crates/raikou-style/switch_recipe.blood`
- Tests: `crates/raikou-widgets/controls_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/switch_panel.blood`

## Uses

- [choice_row](../_shared/choice_row.md): `ChoiceRow`, `close_choice`, `open_choice`
- [Icon](../icon/develop.md): `icon`

## Used by

- [ChoiceGroup](../choice_group/develop.md): `Switch`

## Looks and sums it calls

- `crates/raikou-style/choice_recipe.blood`: `ChoiceState`. Also used by checkbox, chip, choice_row, radio, radio_group. Its functions are also called by the recipes of checkbox, radio, switch
- `crates/raikou-style/switch_recipe.blood`: `switch_metrics`, `switch_recipe`

## Watch out for

- The label, description and error are drawn by [choice_row](../_shared/choice_row.md).
- The thumb covers one end of the track, so the text in it is centred in what is left.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
