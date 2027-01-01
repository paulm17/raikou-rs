# Changing Affix

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/affix.blood`
- Tests: `crates/raikou-widgets/floating_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/affix_panel.blood`

## Uses

- [Portal](../portal/develop.md): `portal_style`

## Used by

None.

## Watch out for

- Without `top` it sits at the bottom, and without `left` at the right.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
