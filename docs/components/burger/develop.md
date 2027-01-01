# Changing Burger

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/burger.blood`
- Look: `crates/raikou-style/burger_recipe.blood`
- Tests: `crates/raikou-widgets/spoiler_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/burger_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/burger_panel.blood`

## Uses

- [Accordion](../accordion/develop.md): `PI`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/burger_recipe.blood`: `burger_ink`, `burger_size`

## Watch out for

- It is drawn on a canvas. The label isn't drawn: `v.describe_label` makes it the spoken name.

## Inside the file

- `draw_burger`: The outer lines move to the middle and turn a quarter of the way over, and the middle one fades.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
