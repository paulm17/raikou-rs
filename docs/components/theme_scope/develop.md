# Changing ThemeScope

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/theme_scope.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: no page of its own

## Uses

None.

## Used by

None.

## Watch out for

- Its block takes the theme with `move`, as in `{ mut v, move t => ... }`. Blood rejected a borrowed one there.
- It paints nothing. A window has no background of its own, so every app must paint `t.bg`.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Update this folder and its row in the [map](../README.md).
