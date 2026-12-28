# Changing Stack

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/stack.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: no page of its own

## Uses

None.

## Used by

- [Flex](../flex/develop.md): `Stack`
- [Group](../group/develop.md): `Stack`

## Watch out for

- Flex and Group are both a Stack with other defaults. A changed default or a new option reaches them too.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- Update this folder and its row in the [map](../README.md).
