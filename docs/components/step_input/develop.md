# Changing StepInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/step_input.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/fields_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/step_input_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `open_field`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldVariant`, `step_arrow_size`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- The field handles presses on its arrows, because separate buttons would be Tab stops.
- The range applies to the arrows at once, and to typed numbers when the field loses the keyboard.

## Inside the file

- `StepRules.accepts`: Whether `text` is a number, or could become one with more typing.
- `StepRules.moved`: `text` after `steps` presses of an arrow. An empty field starts from 0.
- `StepRules.tidied`: `text` as it should look once typing is finished: within range, or empty if it isn't a number.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
