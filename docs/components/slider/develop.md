# Changing Slider

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/slider.blood`
- Look: `crates/raikou-style/slider_recipe.blood`
- Tests: `crates/raikou-widgets/fields_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/slider_panel.blood`

## Uses

None.

## Used by

- [RangeSlider](../range_slider/develop.md): `draw_marks`, `draw_thumb`, `draw_track`, `split`

## Looks and sums it calls

- `crates/raikou-style/slider_recipe.blood`: `SliderLook`, `slider_recipe`, `slider_thumb_size`. Also used by range_slider

## Watch out for

- `draw_track`, `draw_marks`, `draw_thumb` and `split` also draw RangeSlider.
- `ui` can't share out width to a column of zero, which is what `split` is for. The filled part is two overlapping pieces, because `ui` places square and rounded edges on different pixels.

## Inside the file

- `draw_marks`: A dot at each ratio. Those from `low` to `high` are on the filled part.
- `draw_thumb`: The thumb's column stays whole, so the thumb never hangs over either end. It has the focus ring of `action`.
- `split`: Columns before and after the thumb. `ui` can't share out width to a column of zero.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
