# Changing Container

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/container.blood`
- Look: `crates/raikou-style/card_recipe.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`
- Tests of its look and sums: `crates/raikou-style/surface_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/container_panel.blood`

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/card_recipe.blood`: `container_width`. Also used by card

## Watch out for

- Its widths are in `container_width`, inside `card_recipe.blood`.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
