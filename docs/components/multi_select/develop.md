# Changing MultiSelect

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/multi_select.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/pill_recipe.blood`
- Tests: `crates/raikou-widgets/multi_select_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/multi_select_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `open_field`
- [Group](../group/develop.md): `wrap_lines`
- [Icon](../icon/develop.md): `icon`
- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`
- [overlays](../_shared/overlays.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `first_match`
- [Pill](../pill/develop.md): `PILL_CROSS`, `draw_pill`, `pill_width`
- [TreeSelect](../tree_select/develop.md): `TreeShape`

## Used by

- [overlays](../_shared/overlays.md): `Several`, `toggle_option`
- [TagsInput](../tags_input/develop.md): `PILL_GAP`, `Several`, `Several.cross_at`, `draw_pills`, `pill_inset`
- [TreeSelect](../tree_select/develop.md): `MultiSelect`, `multi_select`

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `close_button_recipe`. Also used by action_icon, action_icon_group, alert, close_button, file_input, lightbox, select, tags_input, theme_icon
- `crates/raikou-style/field_recipe.blood`: `FieldVariant`, `field_padding`, `step_arrow_size`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin
- `crates/raikou-style/pill_recipe.blood`: `pill_font`, `pill_height`, `pill_recipe`. Also used by pill, tags_input

## Watch out for

- What is open lives in `Overlays`, so picking changes both the app's list and the open `Layer`. See `Overlays.toggle`.
- The control finds presses on a pill's cross itself with `cross_at`, because separate buttons would each be a Tab stop.
- TagsInput and TreeSelect share its pills and layout.

## Inside the file

- `Several.mark`: Ticks the picked options, and greys out the rest once there are enough.
- `Several.height`: Height of the control.
- `Several.cross_at`: The option whose cross is at this point of the control.
- `pill_inset`: Space between the edge of the control and the pills.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
