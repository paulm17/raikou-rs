# Changing Lightbox

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/lightbox.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/lightbox_recipe.blood`
- Tests: `crates/raikou-widgets/lightbox_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/fit_tests.blood`, `crates/raikou-core/slides_tests.blood`, `crates/raikou-core/zoom_tests.blood`, `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/lightbox_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/lightbox_panel.blood`

## Uses

- [Carousel](../carousel/develop.md): `quiet_text`, `slide_news`
- [Icon](../icon/develop.md): `icon`
- [overlays](../_shared/overlays.md): `OverlayChange`, `OverlayMsg`, `Overlays`
- [slide_track](../_shared/slide_track.md): `Slide`, `SlideMsg`, `SlideRun`, `SlideRun.key_target`, `SlideState`, `close_slides`, `follow_run`, `open_slide`, `open_slides`, `slide_run`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/fit.blood`: `Fit`. Also used by avatar, image
- `crates/raikou-core/slides.blood`: `SlideLayout`. Also used by carousel, slide_track
- `crates/raikou-core/zoom.blood`: `Zoom`. Also used by slide_track
- `crates/raikou-style/action_icon_recipe.blood`: `ActionIconLook`. Also used by action_icon, action_icon_group, alert, close_button, file_input, multi_select, select, tags_input, theme_icon
- `crates/raikou-style/lightbox_recipe.blood`: `LIGHTBOX_CAPTION_H`, `LIGHTBOX_NAV`, `LIGHTBOX_THUMB`, `LIGHTBOX_THUMBS_H`, `LIGHTBOX_TOOL`, `LIGHTBOX_TOOLBAR_H`, `lightbox_dim`, `lightbox_nav_recipe`, `lightbox_text_recipe`, `lightbox_thumb_recipe`, `lightbox_tool_recipe`

## Watch out for

- While a picture is enlarged, a drag moves the picture and must not change slide.
- Zoom is worked out in `crates/raikou-core/zoom.blood`, and kept in `SlideState.zoom`.
- It shares [slide_track](../_shared/slide_track.md) and Carousel's spoken text.

## Inside the file

- `LightboxSlide.fitted`: The size its picture is drawn at.
- `toggled`: What the zoom button, a double-click and the Z key do.
- `lightbox_reply`: Answers the mouse over the slides: it enlarges and moves the picture, or else moves the row.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
