# Changing Mark

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/mark.blood`
- Look: `crates/raikou-style/mark_recipe.blood`
- Tests: `crates/raikou-widgets/highlight_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/mark_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/mark_panel.blood`

## Uses

- [Label](../label/develop.md): `label`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/mark_recipe.blood`: `mark_recipe`. Also used by highlight

## Watch out for

- `mark_recipe` also colours the words in Highlight.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
