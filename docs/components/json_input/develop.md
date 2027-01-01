# Changing JsonInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/json_input.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/json_input_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/json_check_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/json_input_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `field_note`, `open_field`
- [Textarea](../textarea/develop.md): `Textarea`, `Textarea.into_frame`, `TextareaEdit`, `TextareaState`, `TextareaState.replacing`, `draw_editor`, `textarea`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/json_check.blood`: `check_json`
- `crates/raikou-style/field_recipe.blood`: `FieldVariant`. Also used by autocomplete, date_input, field_frame, file_input, input_label, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- Checking and tidying are in `crates/raikou-core/json_check.blood`.
- Unfinished JSON isn't an error, because everybody who types JSON is there first.
- Tidying is an ordinary edit, sent when the box loses the keyboard. That is why it can be undone.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
