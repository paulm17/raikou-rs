# Changing TextInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/text_input.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/fields_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/text_input_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `open_field`

## Used by

- [Autocomplete](../autocomplete/develop.md): `TextInput`, `TextInput.into_frame`, `text_input`
- [DateInput](../date_input/develop.md): `TextInput`, `TextInput.into_frame`, `text_input`
- [JsonInput](../json_input/develop.md): `TextInput`, `TextInput.into_frame`, `text_input`
- [MaskInput](../mask_input/develop.md): `TextInput`, `TextInput.into_frame`, `text_input`

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldVariant`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- `into_frame` turns a TextInput into the shared [field_frame](../_shared/field_frame.md). Autocomplete, DateInput, JsonInput and MaskInput wrap a TextInput and rely on it, so a new option usually needs passing through in all four.
- Tidying or refusing text means sending the old text back. `ui` edits, the app keeps.

## Inside the file

- `TextInput.into_frame`: The frame around the field, and the text in it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
