# Changing Pill

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/pill.blood`
- Look: `crates/raikou-style/pill_recipe.blood`
- Tests: `crates/raikou-widgets/chip_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/pill_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [overlay_list](../_shared/overlay_list.md): `one_line`

## Used by

- [MultiSelect](../multi_select/develop.md): `PILL_CROSS`, `draw_pill`, `pill_width`
- [TagsInput](../tags_input/develop.md): `pill_width`

## Looks and sums it calls

- `crates/raikou-style/pill_recipe.blood`: `PillLook`, `page_pill_recipe`, `pill_font`, `pill_height`. Also used by multi_select, tags_input

## Watch out for

- MultiSelect and TagsInput draw with `draw_pill` and `pill_width`. Widths must match what is drawn, or their crosses are found in the wrong place.

## Inside the file

- `draw_pill`: Draws a pill of a width from `pill_width`.
- `pill_width`: How wide a pill with these words is, up to `room`.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
