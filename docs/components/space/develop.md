# Changing Space

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/space.blood`
- Tests: `crates/raikou-widgets/floating_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/space_panel.blood`

## Uses

None.

## Used by

None.

## Watch out for

- It has no minimum: without a width or height it takes no room, but a Stack still puts a gap on each side of it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
