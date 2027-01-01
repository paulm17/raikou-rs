# Changing NumberFormatter

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/number_formatter.blood`
- Look: `crates/raikou-style/label_recipe.blood`
- Tests: `crates/raikou-widgets/display_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/number_format_tests.blood`, `crates/raikou-style/label_recipe_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/number_formatter_panel.blood`

## Uses

- [Label](../label/develop.md): `Label`, `label`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/number_format.blood`: `NumberFormat`, `NumberGroups`
- `crates/raikou-style/label_recipe.blood`: `TextTone`, `TextWeight`

## Watch out for

- In Blood a `$` in a string is written `$$`.
- Decimals are rounded in whole numbers, so that 1.005 becomes 1.01.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
