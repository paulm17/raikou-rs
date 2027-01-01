# Changing Flex

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/flex.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/flex_panel.blood`

## Uses

- [Group](../group/develop.md): `WrapShape`, `wrapped`
- [Stack](../stack/develop.md): `Stack`

## Used by

None.

## Watch out for

- Everything is done by the Stack inside it. Only the defaults differ: a row without gaps.
- A reversed direction draws the children in the other order, so a screen reader reads them that way too. In CSS it keeps the first order.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
