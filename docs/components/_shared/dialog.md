# dialog

What Modal and Drawer share: the dimmed cover, the panel, its title and its cross.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/dialog.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`

## Uses

- [ActionIcon](../action_icon/develop.md): `action_icon`
- [Label](../label/develop.md): `label`
- [overlay_layers](overlay_layers.md): `OUTSIDE_KEY`, `open_cover`
- [overlays](overlays.md): `OverlayChange`, `OverlayMsg`, `Overlays`

## Used by

- [Drawer](../drawer/develop.md): `close_dialog`, `open_dialog`
- [Modal](../modal/develop.md): `close_dialog`, `open_dialog`

## Looks and sums it calls

- `crates/raikou-style/overlay_recipe.blood`: `modal_dim`. Also used by drawer, menu_bar, menu_item, modal, overlay_layers, overlay_list, overlays, popover, select, spotlight, tree_select

## Watch out for

- Call `open_dialog`, draw the content, then call `close_dialog`.
- Tab must not leave the panel, and nothing behind it can be used.

## Inside the file

- `open_dialog`: Starts a panel over a dimmed window. Nothing behind it can be used until it closes. `place` says where in the window `panel` goes.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
