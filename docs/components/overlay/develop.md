# Changing Overlay

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/overlay.blood`
- Tests: `crates/raikou-widgets/floating_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/overlay_panel.blood`

## Uses

None.

## Used by

None.

## Watch out for

- It isn't `Overlays`, which keeps what floats open. Modal and Drawer have their own dimmed layer.
- Blur is Blood's `frost`, which works only on an overlay box. It is how strong the blur is, not its size.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
