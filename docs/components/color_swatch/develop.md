# Changing ColorSwatch

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/color_swatch.blood`
- Look: `crates/raikou-style/color_swatch_recipe.blood`
- Tests: `crates/raikou-widgets/display_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/color_swatch_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/color_swatch_recipe.blood`: `color_swatch_recipe`, `swatch_squares`

## Watch out for

- The squares are drawn only behind a colour you can see through. Dashes need `ui.CAP_DASH` as well as a period, or the lines are solid. Tests don't notice that, so look at it.
- The faint edge is a border, because `ui` has no shadow inside a box.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
