# Changing PinInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/pin_input.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/pin_recipe.blood`
- Tests: `crates/raikou-widgets/pin_input_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`, `crates/raikou-style/pin_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/pin_input_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldState`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin
- `crates/raikou-style/pin_recipe.blood`: `pin_recipe`

## Watch out for

- It is one real field with tiny text, and the boxes are drawn over it. That is why pasting works and why it is one Tab stop.

## Inside the file

- `PinInput.typed`: The code after the field's text became `next`.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
