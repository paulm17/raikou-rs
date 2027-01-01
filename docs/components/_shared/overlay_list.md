# overlay_list

The list inside menus and dropdowns: its rows, keys, search field and scrolling.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/overlay_list.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Look: `crates/raikou-style/spotlight_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [overlay_layers](overlay_layers.md): `OpenPanel`, `open_cover`, `open_panel`
- [overlays](overlays.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`
- [TreeSelect](../tree_select/develop.md): `Layer.is_parent`, `Layer.is_unfolded`, `Layer.shown_items`, `TREE_ARROW`, `TREE_INDENT`, `arrow_press`, `tree_step`

## Used by

- [Autocomplete](../autocomplete/develop.md): `ListPlace`, `ListView.first_for`, `list_view`, `place_list`
- [FileInput](../file_input/develop.md): `one_line`
- [overlay_layers](overlay_layers.md): `draw_list`, `draw_suggestions`
- [Pill](../pill/develop.md): `one_line`
- [Select](../select/develop.md): `one_line`
- [Sortable](../sortable/develop.md): `one_line`
- [Spotlight](../spotlight/develop.md): `list_view`, `one_line`, `search_input`
- [Tree](../tree/develop.md): `one_line`
- [TreeSelect](../tree_select/develop.md): `ListView`, `ListView.first_for`

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `PanelWish`, `Placement`, `WINDOW_MARGIN`, `place`. Also used by drawer, hover_card, modal, overlay_layers, overlays, popover, spotlight, trigger
- `crates/raikou-style/field_recipe.blood`: `FieldState`, `FieldVariant`, `field_padding`, `field_recipe`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin
- `crates/raikou-style/overlay_recipe.blood`: `LIST_MAX_HEIGHT`, `LIST_PAD`, `RowState`, `panel_recipe`, `row_divider_recipe`, `row_heading_recipe`, `row_height`, `row_padding`, `row_recipe`. Also used by dialog, drawer, menu_bar, menu_item, modal, overlay_layers, overlays, popover, select, spotlight, tree_select
- `crates/raikou-style/spotlight_recipe.blood`: `spotlight_row_height`. Also used by spotlight

## Watch out for

- It draws the lists of Select, Combobox, MultiSelect, TreeSelect, Autocomplete, TagsInput, Spotlight and every menu. Run all of their tests after a change.
- It scrolls by whole rows, because an app can't set a scroll position in Blood.
- `one_line` is text that takes the space left in a row, and is used well outside lists.

## Inside the file

- `ListView.next`: The nearest item that can be picked, `forward` or back from `from`, going round at the ends.
- `ListView.starting`: The next item whose label starts with this lowercase letter or digit.
- `ListView.first_for`: How far to scroll so that `item` shows.
- `draw_list`: Draws the list open at `index`, over a cover that catches outside clicks.
- `draw_suggestions`: Draws an Autocomplete's list. It has no cover, so the page and the field can still be used.
- `ListView.scrolled`: The first row after the wheel moves by `dy`, and the part of a row left over.
- `list_top`: The window position of the first row.
- `bar_zone`: Another title of the same MenuBar. Moving onto it switches to its menu.
- `search_rect`: Where the search field goes: over a Combobox, but beside a MultiSelect, so that its pills show.
- `list_anchor`: What the list opens beside: the control, and a MultiSelect's search field with it.
- `search_box`: The field that searches a list.
- `search_input`: The field itself, with its icon and placeholder. Arrow keys in it move through the list.
- `list_row`: Draws a row and returns whether it can be picked. The caller says what picking it does.
- `one_line`: Text that takes the space left in its row. `ui` ends it with "…" if it doesn't fit on one line.
- `options_width`: As wide as the control, or wider if an option needs it.
- `menu_width`: Wide enough for the longest item.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
