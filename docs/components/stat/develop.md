# Changing Stat

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/stat.blood`
- Look: `crates/raikou-style/persona_recipe.blood`
- Look: `crates/raikou-style/stat_recipe.blood`
- Tests: `crates/raikou-widgets/display_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/countdown_tests.blood`, `crates/raikou-core/number_format_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/stat_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [Skeleton](../skeleton/develop.md): `skeleton`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/countdown.blood`: `format_countdown`
- `crates/raikou-core/number_format.blood`: `NumberFormat`
- `crates/raikou-style/persona_recipe.blood`: `persona_gap`
- `crates/raikou-style/stat_recipe.blood`: `StatLook`, `StatTrend`, `stat_icon_size`, `stat_recipe`, `stat_value_size`

## Watch out for

- A countdown is measured against the clock, so late messages don't add up.
- Starting a second countdown while one runs leaves the first one's messages coming, and each of them starts another.
- While it counts to a new number it uses less accurate numbers. The last one is exact.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
