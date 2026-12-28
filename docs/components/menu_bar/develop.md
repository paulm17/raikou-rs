# Changing MenuBar

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/menu_bar.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`
- Tests of its look and sums: `crates/raikou-style/overlay_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: no page of its own

## Uses

- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`
- [overlays](../_shared/overlays.md): `BarMenu`, `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.has_open`, `first_match`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/overlay_recipe.blood`: `RowState`, `row_recipe`. Also used by dialog, drawer, menu_item, modal, overlay_layers, overlay_list, overlays, popover, select, spotlight, tree_select

## Watch out for

- Every open menu knows where all the titles are, so that Left, Right and the pointer can switch between them.

## Inside the file

- `MenuBar.layer`: The menu at `index`, with where every title is, so that it can switch between them.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Update this folder and its row in the [map](../README.md).
