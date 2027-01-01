# Changing Indicator

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/indicator.blood`
- Look: `crates/raikou-style/indicator_recipe.blood`
- Tests: `crates/raikou-widgets/timeline_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/amounts_tests.blood`
- Tests of its look and sums: `crates/raikou-style/timeline_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/indicator_panel.blood`

## Uses

- [text_lines](../_shared/text_lines.md): `whole_text`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/indicator_recipe.blood`: `indicator_recipe`

## Watch out for

- `ui` can draw outside a box, but not place something there. The dot is placed with room around it.
- The halo of `pulse` is drawn in a canvas of one point in the corner. `ui` lets a canvas draw past its edge.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
