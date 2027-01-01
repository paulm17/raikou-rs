# Changing ChoiceGroup

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/choice_group.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/radio_recipe.blood`
- Tests: 
- Tests of its look and sums: `crates/raikou-style/choice_recipe_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`
- Playground: `examples/playground/panels/choice_group_panel.blood`

## Uses

- [Checkbox](../checkbox/develop.md): `Checkbox`
- [field_frame](../_shared/field_frame.md): `field_note`
- [Switch](../switch/develop.md): `Switch`

## Used by

- [RadioGroup](../radio_group/develop.md): `GroupWords`

## Looks and sums it calls

- `crates/raikou-style/choice_recipe.blood`: `ChoiceVariant`
- `crates/raikou-style/field_recipe.blood`: `FieldState`, `field_recipe`
- `crates/raikou-style/radio_recipe.blood`: `radio_group_recipe`

## Watch out for

- Checkboxes and Switches share this file, as Mantine's Checkbox.Group and Switch.Group only differ in what they draw.
- `GroupWords` is the heading and error, which RadioGroup uses too.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
