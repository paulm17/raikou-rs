# overlay_layers

How open overlays are drawn: the cover that catches outside clicks, panels, their arrows, and the tooltip. `window_root` is public.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/overlay_layers.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`

## Uses

- [overlay_list](overlay_list.md): `draw_list`, `draw_suggestions`
- [overlays](overlays.md): `OverlayChange`, `OverlayMsg`, `Overlays`, `Tip`

## Used by

- [dialog](dialog.md): `OUTSIDE_KEY`, `open_cover`
- [HoverCard](../hover_card/develop.md): `OpenPanel`
- [overlay_list](overlay_list.md): `OpenPanel`, `open_cover`, `open_panel`
- [overlays](overlays.md): `WINDOW_KEY`
- [Popover](../popover/develop.md): `OUTSIDE_KEY`, `OpenPanel`, `close_panel`, `draw_arrow`, `open_cover`, `open_panel`
- [Spotlight](../spotlight/develop.md): `open_cover`

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `ARROW`, `PanelWish`, `Placement`, `Side`, `place`. Also used by drawer, hover_card, modal, overlay_list, overlays, popover, spotlight, trigger
- `crates/raikou-style/overlay_recipe.blood`: `tooltip_recipe`. Also used by dialog, drawer, menu_bar, menu_item, modal, overlay_list, overlays, popover, select, spotlight, tree_select

## Watch out for

- `ui` cuts a panel off at the edge of a scroll area, so everything that floats is drawn last, over the whole window.
- What fades out is still drawn, but must not be clickable.
- Reduced motion keeps fades, since nothing moves.

## What apps can call

- `window_root`: Draws the app's whole window. Overlays need it: they are placed from the window's top left.
- `Overlays.build`: Draws open menus, dropdowns and the tooltip. Call it last, directly inside `window_root`.

## Inside the file

- `open_cover`: Starts a layer that covers the window. A press outside whatever is drawn in it, or Escape, closes it.
- `fading`: Fades in when it opens and out when it closes. `ui` keeps drawing it while it fades out, but it can no longer be clicked. Reduced motion keeps fades, since nothing moves.
- `open_panel`: Starts a panel where `at` says. Draw its content next.
- `draw_arrow`: Draws the arrow of a panel, over the panel's edge. `tip` is where it points.
- `arrow_point`: A point `out` from the arrow's tip towards the panel, and `aside` along the panel's edge.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
