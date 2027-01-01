# Changing FileInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/file_input.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/file_input_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/file_input_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `open_field`
- [Icon](../icon/develop.md): `icon`
- [overlay_list](../_shared/overlay_list.md): `one_line`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `close_button_recipe`. Also used by action_icon, action_icon_group, alert, close_button, lightbox, multi_select, select, tags_input, theme_icon
- `crates/raikou-style/field_recipe.blood`: `FieldVariant`, `field_padding`, `step_arrow_size`. Also used by autocomplete, date_input, field_frame, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- The field handles presses on its cross, because a separate button would be a Tab stop.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
