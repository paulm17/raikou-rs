# list_state

Where a long list is scrolled and which row is chosen. Table and Tree share it. `ListState` is public: the app keeps it.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/list_state.blood`
- Look: `crates/raikou-style/list_recipe.blood`
- Tests: `crates/raikou-widgets/structure_tests.blood`

## Uses

None.

## Used by

- [Table](../table/develop.md): `ListSize`, `ListState`, `draw_scrollbar`
- [Tree](../tree/develop.md): `ListSize`, `ListState`, `ListState.row_at`, `draw_scrollbar`

## Looks and sums it calls

- `crates/raikou-style/list_recipe.blood`: `scrollbar_recipe`. Also used by sortable, table, tree. Its functions are also called by the recipes of accordion, nav_link, tabs

## Watch out for

- Only the rows in view are drawn, so the number of rows doesn't affect the speed.
- At either end, the wheel is left for whatever the list is in.
- A new kind of list should use this too, so that the wheel, scrollbar and keyboard work the same way.

## What apps can call

- `ListState.select`: Chooses a row, or none. Use `ListState.show` to scroll to it as well.
- `ListState.show`: Scrolls just far enough to bring `row` into view.

## Inside the file

- `ListState.to`: Scrolls to `offset`, or as near as the list allows.
- `ListState.row_at`: The row at `y` points below the top of the view.
- `ListState.thumb`: Top and height of the scrollbar's thumb, or none if everything fits.
- `ListState.after`: The state after an event, or none if the event isn't for the list.
- `ListState.dragged`: Scrolls so that the held point of the thumb is at `y`.
- `ListState.window`: Which rows `ui` must draw: those in view.
- `draw_scrollbar`: The scrollbar, over the right edge of the stack it is drawn in.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
