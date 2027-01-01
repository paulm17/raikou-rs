# Changing Divider

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/divider.blood`
- Look: `crates/raikou-style/divider_recipe.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/text_lines_tests.blood`
- Tests of its look and sums: `crates/raikou-style/surface_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/divider_panel.blood`

## Uses

- [Label](../label/develop.md): `label`

## Used by

- [DataList](../data_list/develop.md): `divider`
- [Timeline](../timeline/develop.md): `LineStyle`, `broken_line`
- [Typography](../typography/develop.md): `divider`

## Looks and sums it calls

- `crates/raikou-style/divider_recipe.blood`: `divider_recipe`, `divider_thickness`. Also used by card

## Watch out for

- A vertical divider shows no label.
- A dashed line is drawn 4000 points long and cut off, because `ui` doesn't say how long it is. It starts in a box of one point, or everything around it would be as long.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
