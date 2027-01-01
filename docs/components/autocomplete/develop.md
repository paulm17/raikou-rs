# Changing Autocomplete

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/autocomplete.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/autocomplete_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/autocomplete_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `close_field`, `open_field`
- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`
- [overlay_list](../_shared/overlay_list.md): `ListPlace`, `ListView.first_for`, `list_view`, `place_list`
- [overlays](../_shared/overlays.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.suggestion_panel`
- [TextInput](../text_input/develop.md): `TextInput`, `TextInput.into_frame`, `text_input`

## Used by

- [TagsInput](../tags_input/develop.md): `suggestion_keys`

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldVariant`. Also used by date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- Its list is not a layer: the page and the field stay usable. It has its own field in `Overlays`, called `suggest`.
- A press on a suggestion takes the keyboard from the field, and `Overlays` gives it back with `cmds.focus`.
- `suggestion_keys` is shared with TagsInput.

## Inside the file

- `suggestion_keys`: The field keeps the keyboard, so the keys that move through the list belong to it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
