# Changing HoverCard

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/hover_card.blood`
- Tests: `crates/raikou-widgets/hover_card_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/placement_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/hover_card_panel.blood`

## Uses

- [overlay_layers](../_shared/overlay_layers.md): `OpenPanel`
- [overlays](../_shared/overlays.md): `HoverState`, `OverlayChange`, `OverlayMsg`, `Overlays`
- [Popover](../popover/develop.md): `OpenBeside`, `Popover`, `Popover.arrow_at`, `Popover.open_beside`, `popover`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `Align`, `Side`. Also used by drawer, modal, overlay_layers, overlay_list, overlays, popover, spotlight, trigger

## Watch out for

- It isn't a layer: clicks beside it go straight through to the page. It has its own field in `Overlays`, called `card`.
- Delays can't be cancelled, so `Overlays` counts turns and ignores old ones.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
