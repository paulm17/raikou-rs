# Changing Box

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/box.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`, `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/box_panel.blood`

## Uses

None.

## Used by

None.

## Watch out for

- It takes exact colours, not a theme. For anything themed, use or extend Paper instead.
- `ui` has no margins. With one, the box is drawn inside another box under the key `box`, and neighbouring margins add up instead of overlapping.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
