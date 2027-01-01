# Changing Select

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/select.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/overlay_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/select_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `close_field`, `open_field`
- [Icon](../icon/develop.md): `icon`
- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`
- [overlay_list](../_shared/overlay_list.md): `one_line`
- [overlays](../_shared/overlays.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `first_match`
- [TreeSelect](../tree_select/develop.md): `TreeShape`

## Used by

- [NativeSelect](../native_select/develop.md): `Select`, `select`
- [TreeSelect](../tree_select/develop.md): `Select`, `select`

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `close_button_recipe`. Also used by action_icon, action_icon_group, alert, close_button, file_input, lightbox, multi_select, tags_input, theme_icon
- `crates/raikou-style/field_recipe.blood`: `FieldVariant`, `field_padding`, `step_arrow_size`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin
- `crates/raikou-style/overlay_recipe.blood`: `ListStyle`. Also used by dialog, drawer, menu_bar, menu_item, modal, overlay_layers, overlay_list, overlays, popover, spotlight, tree_select

## Watch out for

- The list isn't drawn here: `build` sends a `Layer`, and [overlay_list](../_shared/overlay_list.md) draws it.
- Its internal `tree` option is how TreeSelect turns the list into a tree.
- The Select handles presses on its cross, because a separate button would be a Tab stop.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
