# Changing Input

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/input.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/choice_group_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`
- Gallery: `examples/gallery/choices.blood`
- Playground: `examples/playground/panels/input_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `close_field_words`, `open_field`, `open_field_words`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldState`, `FieldVariant`, `field_recipe`

## Watch out for

- It is a thin cover over [field_frame](../_shared/field_frame.md). An option added there has to be added here for apps to see it.
- `body` must draw one field with the `spec` it is given, or the text sits in the wrong place.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
