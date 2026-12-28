# Changing Tooltip

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Part of

- [Trigger](../trigger/develop.md): it has no file of its own. What that uses, and what uses it, is listed there.

## Files

- Code: `crates/raikou-widgets/trigger.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/placement_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/tooltip_panel.blood`

## Watch out for

- Attach it straight after the control, with the same key. Skip it for a disabled control.
- It isn't a layer. It has its own field in `Overlays`, called `tip`, and is drawn in `overlay_layers.blood`.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
