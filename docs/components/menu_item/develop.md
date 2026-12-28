# Changing Menu (MenuItem)

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/menu_item.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/overlay_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/menu_panel.blood`

## Uses

None.

## Used by

- [Autocomplete](../autocomplete/develop.md): `MenuItem`
- [MenuBar](../menu_bar/develop.md): `MenuItem`
- [MultiSelect](../multi_select/develop.md): `MenuItem`
- [overlays](../_shared/overlays.md): `MenuItem`, `MenuItem.can_pick`
- [Select](../select/develop.md): `MenuItem`
- [Spotlight](../spotlight/develop.md): `MenuItem`, `MenuItem.can_pick`, `lower`, `menu_heading`
- [TagsInput](../tags_input/develop.md): `MenuItem`
- [TreeSelect](../tree_select/develop.md): `MenuItem.can_pick`
- [Trigger](../trigger/develop.md): `MenuItem`

## Looks and sums it calls

- `crates/raikou-style/overlay_recipe.blood`: `RowKind`. Also used by dialog, drawer, menu_bar, modal, overlay_layers, overlay_list, overlays, popover, select, spotlight, tree_select

## Watch out for

- A MenuItem is also a row of Select, MultiSelect, Autocomplete, TagsInput, TreeSelect and Spotlight. Some of its fields exist only for them.
- `shortcut` is only shown. The app still has to listen for the keys.

## Inside the file

- `MenuItem.matches`: Whether the label contains `query`, ignoring case in plain English letters.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
