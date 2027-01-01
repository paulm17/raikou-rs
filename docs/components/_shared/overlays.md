# overlays

Everything that floats, kept in one value the app owns. It settles where things open, how they close, and where the keyboard goes afterwards. `Overlays` is public.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/overlays.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`

## Uses

- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`, `MenuItem.can_pick`
- [MultiSelect](../multi_select/develop.md): `Several`, `toggle_option`
- [overlay_layers](overlay_layers.md): `WINDOW_KEY`
- [TreeSelect](../tree_select/develop.md): `Layer.is_parent`, `Layer.is_unfolded`, `Layer.set_unfolded`

## Used by

- [Autocomplete](../autocomplete/develop.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.suggestion_panel`
- [dialog](dialog.md): `OverlayChange`, `OverlayMsg`, `Overlays`
- [Drawer](../drawer/develop.md): `OverlayMsg`, `Overlays`
- [HoverCard](../hover_card/develop.md): `HoverState`, `OverlayChange`, `OverlayMsg`, `Overlays`
- [Lightbox](../lightbox/develop.md): `OverlayChange`, `OverlayMsg`, `Overlays`
- [MenuBar](../menu_bar/develop.md): `BarMenu`, `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.has_open`, `first_match`
- [Modal](../modal/develop.md): `OverlayMsg`, `Overlays`
- [MultiSelect](../multi_select/develop.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `first_match`
- [NativeSelect](../native_select/develop.md): `OverlayMsg`, `Overlays`
- [overlay_layers](overlay_layers.md): `OverlayChange`, `OverlayMsg`, `Overlays`, `Tip`
- [overlay_list](overlay_list.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`
- [Popover](../popover/develop.md): `OverlayMsg`, `Overlays`
- [ProgressBar](../progress_bar/develop.md): `OverlayMsg`, `Overlays`
- [RingProgress](../ring_progress/develop.md): `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.shows_tip`, `Tip`
- [Select](../select/develop.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `first_match`
- [Spotlight](../spotlight/develop.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `first_match`
- [TagsInput](../tags_input/develop.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.suggestion_panel`
- [TreeSelect](../tree_select/develop.md): `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`
- [Trigger](../trigger/develop.md): `HoverState`, `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.shows_tip`, `Tip`, `first_match`

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `Side`. Also used by drawer, hover_card, modal, overlay_layers, overlay_list, popover, spotlight, trigger
- `crates/raikou-style/overlay_recipe.blood`: `ListStyle`. Also used by dialog, drawer, menu_bar, menu_item, modal, overlay_layers, overlay_list, popover, select, spotlight, tree_select

## Watch out for

- The app implements `OverlayMsg`, keeps an `Overlays`, passes each change to `apply`, draws inside `window_root`, and calls `Overlays.build` last.
- A new floating component should add a kind of `Layer`, not its own state, so that Escape, outside clicks and returning focus keep working.
- A tooltip, a HoverCard and Autocomplete's list are the exceptions. They leave the page usable, so each has its own field instead.
- Blood's window loop rejects state that holds a function. That is why changes travel as messages.
- Delays can't be cancelled. `turn` counts what has happened, and old delays are ignored.

## What apps can call

- `overlays`: `name` must differ between the overlays of one window.
- `Overlays.is_open`: Whether the popover or modal with this name is open.
- `Overlays.any_open`: Whether anything is open. A tooltip doesn't count.
- `Overlays.open`: Opens a popover or modal from the app's own code. The keyboard has nowhere to return to when it closes, so prefer `trigger().opens(name)` or `menu_item(..).opens(name)`.
- `Overlays.close`: Closes the top popover, modal or menu.
- `Overlays.apply`: Call this with every `OverlayChange` the app is sent.

## Inside the file

- `Overlays.msg`: The app's message for `change`.
- `Overlays.hover_due`: Opens the card if the pointer or keyboard is still there, and closes it if not.
- `Overlays.suggestions`: The open list of the field `owner`.
- `Overlays.has_open`: Whether something `owner` opened is still open.
- `Overlays.find`: The position of a named popover or modal among the open layers.
- `Overlays.search_field`: The search field of the layer at `index`. `window_root` makes this path the same in every app.
- `Overlays.suggestion_panel`: An Autocomplete's list.
- `Overlays.drop_top`: Closes the top layer and returns what should get the keyboard.
- `Overlays.toggle`: Picks an option of a MultiSelect or takes it out. The app gets the message, but what is open here must change too.
- `Overlays.unfold`: Opens or closes an item of a TreeSelect.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
