# Changing Breadcrumbs

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/breadcrumbs.blood`
- Look: `crates/raikou-style/breadcrumbs_recipe.blood`
- Tests: `crates/raikou-widgets/timeline_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/timeline_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/breadcrumbs_panel.blood`

## Uses

- [Anchor](../anchor/develop.md): `anchor`
- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/breadcrumbs_recipe.blood`: `breadcrumbs_recipe`

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
