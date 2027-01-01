# Changing TagsInput

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/tags_input.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/pill_recipe.blood`
- Tests: `crates/raikou-widgets/tags_input_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/tags_input_panel.blood`

## Uses

- [Autocomplete](../autocomplete/develop.md): `suggestion_keys`
- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `open_field`
- [Icon](../icon/develop.md): `icon`
- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`
- [MultiSelect](../multi_select/develop.md): `PILL_GAP`, `Several`, `Several.cross_at`, `draw_pills`, `pill_inset`
- [overlays](../_shared/overlays.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.suggestion_panel`
- [Pill](../pill/develop.md): `pill_width`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `close_button_recipe`. Also used by action_icon, action_icon_group, alert, close_button, file_input, lightbox, multi_select, select, theme_icon
- `crates/raikou-style/field_recipe.blood`: `FieldVariant`, `field_padding`, `step_arrow_size`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin
- `crates/raikou-style/pill_recipe.blood`: `pill_height`. Also used by multi_select, pill

## Watch out for

- The field is the whole control. Its padding puts the text after the last pill, and `TYPING` is the room kept for it.
- It combines Autocomplete's keys with MultiSelect's pills. Check it after a change to either.

## Inside the file

- `TagsState.typed`: After typing or pasting `next`. Everything before a comma becomes tags.
- `TagsState.entered`: After `words` are chosen: by pressing Enter, or from the suggestions. They stay in the field if there is no room for them.
- `Several.last_place`: Where the last thing in the control starts, from its top left corner.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
