# Changing Trigger

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/trigger.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/placement_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: no page of its own

## Uses

- [Menu (MenuItem)](../menu_item/develop.md): `MenuItem`
- [overlays](../_shared/overlays.md): `HoverState`, `Layer`, `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.shows_tip`, `Tip`, `first_match`

## Used by

- [ProgressBar](../progress_bar/develop.md): `trigger`

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `Side`. Also used by drawer, hover_card, modal, overlay_layers, overlay_list, overlays, popover, spotlight

## Watch out for

- Attach it straight after the control, with the same key. Skip it for a disabled control.
- A new kind of floating component usually needs an option here as well as a kind of `Layer` in [overlays](../_shared/overlays.md).

## Inside the file

- `Trigger.hover`: What the pointer or keyboard coming or going means for the HoverCard.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Update this folder and its row in the [map](../README.md).
