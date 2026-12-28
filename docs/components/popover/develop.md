# Changing Popover

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/popover.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/placement_tests.blood`, `crates/raikou-style/overlay_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/popover_panel.blood`

## Uses

- [overlay_layers](../_shared/overlay_layers.md): `OUTSIDE_KEY`, `OpenPanel`, `close_panel`, `draw_arrow`, `open_cover`, `open_panel`
- [overlays](../_shared/overlays.md): `OverlayMsg`, `Overlays`

## Used by

- [HoverCard](../hover_card/develop.md): `OpenBeside`, `Popover`, `Popover.arrow_at`, `Popover.open_beside`, `popover`

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `Align`, `PanelWish`, `Placement`, `Side`, `arrow_tip`, `place`. Also used by drawer, hover_card, modal, overlay_layers, overlay_list, overlays, spotlight, trigger
- `crates/raikou-style/overlay_recipe.blood`: `panel_recipe`. Also used by dialog, drawer, menu_bar, menu_item, modal, overlay_layers, overlay_list, overlays, select, spotlight, tree_select

## Watch out for

- `open_beside` and `arrow_at` also draw HoverCard.
- Placement and flipping are worked out in `crates/raikou-core/placement.blood`.

## Inside the file

- `Popover.open_beside`: Starts the panel beside `anchor`. A HoverCard uses it too. A press in the panel moves the keyboard to `focus_for`.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
