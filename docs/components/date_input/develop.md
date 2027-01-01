# Changing DateInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/date_input.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/date_input_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/date_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/date_input_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `open_field`
- [TextInput](../text_input/develop.md): `TextInput`, `TextInput.into_frame`, `text_input`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/date.blood`: `complete_date`, `parse_date`
- `crates/raikou-style/field_recipe.blood`: `FieldVariant`. Also used by autocomplete, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- Checking dates is in `crates/raikou-core/date.blood`.
- A character that can't be part of a date is refused by sending the old text back.

## Inside the file

- `is_wrong_date`: Whether the text is a whole date, but one that doesn't exist. Shorter text may still be on its way to one.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
