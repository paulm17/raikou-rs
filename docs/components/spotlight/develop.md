# Changing Spotlight

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/spotlight.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Look: `crates/raikou-style/spotlight_recipe.blood`
- Tests: `crates/raikou-widgets/spotlight_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/placement_tests.blood`, `crates/raikou-style/overlay_recipe_tests.blood`, `crates/raikou-style/spotlight_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/spotlight_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`, `MenuItem.can_pick`, `lower`, `menu_heading`
- [overlay_layers](../_shared/overlay_layers.md): `open_cover`
- [overlay_list](../_shared/overlay_list.md): `list_view`, `one_line`, `search_input`
- [overlays](../_shared/overlays.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `first_match`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `WINDOW_MARGIN`. Also used by drawer, hover_card, modal, overlay_layers, overlay_list, overlays, popover, trigger
- `crates/raikou-style/overlay_recipe.blood`: `LIST_PAD`, `modal_recipe`, `row_divider_recipe`. Also used by dialog, drawer, menu_bar, menu_item, modal, overlay_layers, overlay_list, overlays, popover, select, tree_select
- `crates/raikou-style/spotlight_recipe.blood`: `SPOTLIGHT_FIELD_H`, `SPOTLIGHT_GAP`, `SpotlightRowLook`, `spotlight_dim`, `spotlight_empty_recipe`, `spotlight_heading_recipe`, `spotlight_row_height`, `spotlight_row_recipe`. Also used by overlay_list

## Watch out for

- It searches by itself with `find_actions`, so the list must not search again.
- Something is always chosen, so that Enter runs the best match.
- Labels are drawn in one piece, with marks behind them, so that screen readers read whole words.

## Inside the file

- `find_actions`: The actions that match, best first: a match in the label comes before one in the description or keywords. Actions of a group are kept together, where the first of them stands.
- `Spotlight.rows`: The layer with a row for each action that matches, and for the headings above them.
- `run_message`: Closes the Spotlight and sends the action's own message.
- `spotlight_row`: Draws a row and returns whether it can be picked.
- `spotlight_marks`: Coloured boxes behind each place where `query` stands in `label`. The label itself is drawn in one piece, so that a screen reader reads whole words.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
