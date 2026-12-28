# Changing Carousel

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/carousel.blood`
- Look: `crates/raikou-style/carousel_recipe.blood`
- Tests: `crates/raikou-widgets/carousel_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/slides_tests.blood`, `crates/raikou-style/carousel_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/carousel_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [slide_track](../_shared/slide_track.md): `Slide`, `SlideMsg`, `SlideRun`, `SlideState`, `close_slides`, `open_slide`, `open_slides`, `slide_run`

## Used by

- [Lightbox](../lightbox/develop.md): `quiet_text`, `slide_news`

## Looks and sums it calls

- `crates/raikou-core/slides.blood`: `SlideAlign`, `SlideLayout`, `slide_share`. Also used by lightbox, slide_track
- `crates/raikou-style/carousel_recipe.blood`: `carousel_control_recipe`, `carousel_dot_recipe`

## Watch out for

- Dragging, snapping and the wheel are in [slide_track](../_shared/slide_track.md), shared with Lightbox. The sums are in `crates/raikou-core/slides.blood`.
- A button in a slide must take its message from `slide.on_click`, or a drag can't start on it. `ui` drops the clicks of anything draggable.
- Slides out of sight aren't drawn, so Tab and screen readers don't find them.

## Inside the file

- `slide_news`: Tells a screen reader where the row stands, each time it moves. Too small to see.
- `quiet_text`: Text for screen readers only.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
