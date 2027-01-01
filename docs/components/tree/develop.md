# Changing Tree

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/tree.blood`
- Look: `crates/raikou-style/list_recipe.blood`
- Tests: `crates/raikou-widgets/structure_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/structure_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/tree_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [list_state](../_shared/list_state.md): `ListSize`, `ListState`, `ListState.row_at`, `draw_scrollbar`
- [overlay_list](../_shared/overlay_list.md): `one_line`

## Used by

- [TreeSelect](../tree_select/develop.md): `TreeNode`, `has_children`

## Looks and sums it calls

- `crates/raikou-style/list_recipe.blood`: `ListRowState`, `list_row_color`, `table_recipe`. Also used by list_state, sortable, table. Its functions are also called by the recipes of accordion, nav_link, tabs

## Watch out for

- It takes a flat list in reading order, each row with its depth, not nested nodes.
- Scrolling and keys come from [list_state](../_shared/list_state.md), shared with Table.
- A press on a row with children also opens or closes it, as in Mantine.

## Inside the file

- `TreeState.rows`: Indices of the nodes whose parents are all open.
- `TreeState.as_list`: The list state with the chosen node as a row number.
- `TreeState.after`: The state after an event, or none if the event isn't for the tree.
- `open_tree_row`: Starts row `i` of those showing, and draws its arrow.
- `close_tree`: Adds the scrollbar, then what the tree says and does.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
