# Changing Blockquote

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/blockquote.blood`
- Look: `crates/raikou-style/blockquote_recipe.blood`
- Tests: `crates/raikou-widgets/list_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/blockquote_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/blockquote_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [Label](../label/develop.md): `label`

## Used by

- [Typography](../typography/develop.md): `blockquote`

## Looks and sums it calls

- `crates/raikou-style/blockquote_recipe.blood`: `blockquote_recipe`

## Watch out for

- The circle hangs over the left edge with a negative `v.margin_x`. Anything around the quote that clips what is inside cuts it off.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
