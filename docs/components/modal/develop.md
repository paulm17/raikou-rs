# Changing Modal

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/modal.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/placement_tests.blood`, `crates/raikou-style/overlay_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/modal_panel.blood`

## Uses

- [dialog](../_shared/dialog.md): `close_dialog`, `open_dialog`
- [overlays](../_shared/overlays.md): `OverlayMsg`, `Overlays`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `WINDOW_MARGIN`. Also used by drawer, hover_card, overlay_layers, overlay_list, overlays, popover, spotlight, trigger
- `crates/raikou-style/overlay_recipe.blood`: `modal_recipe`, `modal_width`. Also used by dialog, drawer, menu_bar, menu_item, overlay_layers, overlay_list, overlays, popover, select, spotlight, tree_select

## Watch out for

- The cover, title, cross, Escape and focus are in [dialog](../_shared/dialog.md), shared with Drawer.
- Long content needs a ScrollArea inside.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
