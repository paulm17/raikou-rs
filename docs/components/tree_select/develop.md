# Changing TreeSelect

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/tree_select.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/tree_select_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/overlay_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/tree_select_panel.blood`

## Uses

- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem.can_pick`
- [MultiSelect](../multi_select/develop.md): `MultiSelect`, `multi_select`
- [overlay_list](../_shared/overlay_list.md): `ListView`, `ListView.first_for`
- [overlays](../_shared/overlays.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`
- [Select](../select/develop.md): `Select`, `select`
- [Tree](../tree/develop.md): `TreeNode`, `has_children`

## Used by

- [MultiSelect](../multi_select/develop.md): `TreeShape`
- [overlay_list](../_shared/overlay_list.md): `Layer.is_parent`, `Layer.is_unfolded`, `Layer.shown_items`, `TREE_ARROW`, `TREE_INDENT`, `arrow_press`, `tree_step`
- [overlays](../_shared/overlays.md): `Layer.is_parent`, `Layer.is_unfolded`, `Layer.set_unfolded`
- [Select](../select/develop.md): `TreeShape`

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldVariant`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input. Its functions are also called by the recipes of pin
- `crates/raikou-style/overlay_recipe.blood`: `row_padding`. Also used by dialog, drawer, menu_bar, menu_item, modal, overlay_layers, overlay_list, overlays, popover, select, spotlight

## Watch out for

- It is built from a Select, or from a MultiSelect with `several`, by giving it a `TreeShape`.
- The tree's folding lives here as methods on `Layer`, but `overlays.blood` and `overlay_list.blood` call them.

## Inside the file

- `TreeShape.fold`: Turns a list with one item for each node into a tree, open where `picked` is.
- `Layer.is_parent`: Whether other items are inside this one. Never, unless the list is a tree.
- `Layer.is_unfolded`: Whether what is inside this item shows. While searching, what is found always does.
- `Layer.reveal`: Opens everything this item is inside.
- `Layer.shown_items`: The items that show, as far as searching and closed branches go.
- `Layer.position`: Which row an item is in, counting those that show.
- `tree_step`: What Right (`forward`) and Left do to the highlighted item: open or close it, or go in or out.
- `arrow_press`: Lets a press on the arrow of the row just drawn open it instead of picking it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
