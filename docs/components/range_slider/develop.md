# Changing RangeSlider

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/range_slider.blood`
- Look: `crates/raikou-style/slider_recipe.blood`
- Tests: `crates/raikou-widgets/range_slider_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/range_slider_panel.blood`

## Uses

- [Slider](../slider/develop.md): `draw_marks`, `draw_thumb`, `draw_track`, `split`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/slider_recipe.blood`: `SliderLook`, `slider_recipe`, `slider_thumb_size`. Also used by slider

## Watch out for

- The thumbs' controls sit under the drag area, so the mouse never reaches them. They are for the keyboard and screen readers.
- It shares Slider's drawing. Slider must look exactly as before after a change here.

## Inside the file

- `RangeSlider.stops`: Where the thumbs can stop, from low to high. Empty if that isn't limited to the marks.
- `RangeSlider.stepped`: Where one thumb goes from `at` after some steps, or after one mark.
- `RangeSlider.moved`: The value after one thumb goes to `next`, pushing the other if it comes too close.
- `nearer_upper`: Whether the upper thumb is the one to move. When both are at one place, it is the one that can.
- `draw_between`: The filled part, from the middle of one thumb to the middle of the other.
- `share`: A column with this share of the width. `ui` can't share out width to a column of zero.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
