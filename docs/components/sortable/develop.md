# Changing Sortable

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/sortable.blood`
- Look: `crates/raikou-style/drop_recipe.blood`
- Look: `crates/raikou-style/list_recipe.blood`
- Tests: `crates/raikou-widgets/sortable_tests.blood`
- Tests of its look: `crates/raikou-style/drop_recipe_tests.blood`
- Gallery: not shown
- Playground: no page of its own. `examples/drag_drop` shows it

## Uses

- [Icon](../icon/develop.md): `icon`
- [overlay_list](../_shared/overlay_list.md): `one_line`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/drop_recipe.blood`: `SortRowState`, `sortable_line_recipe`, `sortable_row_recipe`. Also used by dropzone
- `crates/raikou-style/list_recipe.blood`: `table_recipe`. Also used by list_state, table, tree

## Watch out for

- The whole list is one control and handles the mouse with `v.on_input`, not `v.on_drag`, so that it has one Tab stop and the same code for every row.
- While a row is held, `held` is the gap it would land in, from 0 to the number of rows. Where it ends up is one less if it moves down, because taking it out moves the others up.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Update this folder and its row in the [map](../README.md).
