# Changing Portal

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/portal.blood`
- Tests: `crates/raikou-widgets/floating_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Playground: `examples/playground/panels/portal_panel.blood`

## Uses

None.

## Used by

- [Affix](../affix/develop.md): `portal_style`

## Watch out for

- `ui` can't move a part of the page elsewhere, so the app calls it where it belongs: last. Affix uses the same style.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
