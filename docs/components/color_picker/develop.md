# Changing ColorPicker

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/color_picker.blood`
- Look: `crates/raikou-style/color_picker_recipe.blood`
- Tests: `crates/raikou-widgets/color_picker_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/hsv_tests.blood`, `crates/raikou-style/color_picker_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/color_picker_panel.blood`

## Uses

- [Checkbox](../checkbox/develop.md): `draw_tick`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/hsv.blood`: `Hsv`, `hsv`
- `crates/raikou-style/color_picker_recipe.blood`: `ColorPickerLook`, `color_picker_recipe`, `color_picker_width`, `color_square_height`, `color_thumb_size`, `color_track_height`

## Watch out for

- `ui` mixes a triangle's colours by the light they give off, so the square is cut into 16 by 16 cells, on four canvases of 128 triangles.
- Edges between cells must stay sharp, or thin lines show.
- Conversions are in `crates/raikou-core/hsv.blood`.

## Inside the file

- `draw_square`: The square's thumb hangs over its edges by half, so there is room for that around it.
- `paint_quarter`: `ui` mixes a triangle's colours by the light they give off, not as they look, so the square is cut into cells small enough for the difference not to show.
- `square_at`: The colour at a corner of one of the square's 16 by 16 cells.
- `paint_cell`: A rectangle with a colour at each corner: top left, top right, bottom left and bottom right.
- `ColorPart.at`: The colour with this part of it at `ratio`.
- `color_action`: The control under a square or slider. What is drawn on top of it lets the mouse through.
- `draw_seen_through`: A colour over checks, `count` side by side, going from one opacity to another. `ends` is how much at each end keeps its opacity.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
