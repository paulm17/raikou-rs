# Changing MaskInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/mask_input.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/mask_input_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/mask_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/mask_input_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `close_field`, `open_field`
- [TextInput](../text_input/develop.md): `TextInput`, `TextInput.into_frame`, `text_input`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/mask.blood`: `mask_complete`, `mask_edit`, `mask_typed`
- `crates/raikou-style/field_recipe.blood`: `FieldVariant`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- The pattern rules are in `crates/raikou-core/mask.blood`, which has its own tests. They must keep the caret in place and let Undo work.

## Inside the file

- `edit_kind`: `ui` can't compare these.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
