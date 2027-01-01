# Changing FileButton

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/file_button.blood`
- Tests: `crates/raikou-widgets/inputs_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/file_button_panel.blood`

## Uses

- [Button](../button/develop.md): `Button`

## Used by

None.

## Watch out for

- Every look and size comes from the Button it is given. `disabled` is set there too.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
