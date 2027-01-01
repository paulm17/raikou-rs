# Changing Card

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/card.blood`
- Look: `crates/raikou-style/card_recipe.blood`
- Look: `crates/raikou-style/divider_recipe.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/surface_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/card_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/card_recipe.blood`: `card_recipe`. Also used by container
- `crates/raikou-style/divider_recipe.blood`: `divider_recipe`. Also used by divider

## Watch out for

- It must be told its parts before it draws them. `ui` has no negative margins upwards or downwards, so each part adds its own padding.
- Two bordered sections side by side share one line. `line_before` decides.

## Inside the file

- `Card.line_before`: True when a line separates part `index` from the one before it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
