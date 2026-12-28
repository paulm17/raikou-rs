# Changing Rating

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/rating.blood`
- Look: `crates/raikou-style/rating_recipe.blood`
- Tests: `crates/raikou-widgets/rating_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/rating_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/rating_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/rating_recipe.blood`: `rating_recipe`, `rating_size`

## Watch out for

- Call `count` and `halves` before `on_change`, which builds one message for each value.
- A half star is a whole one behind a window half as wide.

## Inside the file

- `Rating.stops`: How many values there are above 0.
- `Rating.stop_of`: Which of the values from 0 up this is.
- `stop_at`: The value under the pointer, `x` points along stars that are `wide` together.
- `Rating.listen`: The keys, the mouse, and what a click would pick.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
