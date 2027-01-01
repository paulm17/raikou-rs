# Changing ProgressBar

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/progress_bar.blood`
- Look: `crates/raikou-style/progress_bar_recipe.blood`
- Tests: `crates/raikou-widgets/controls_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/amounts_tests.blood`
- Tests of its look and sums: `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/progress_bar_panel.blood`

## Uses

- [overlays](../_shared/overlays.md): `OverlayMsg`, `Overlays`
- [Trigger](../trigger/develop.md): `trigger`

## Used by

- [NavigationProgress](../navigation_progress/develop.md): `draw_bar`

## Looks and sums it calls

- `crates/raikou-style/progress_bar_recipe.blood`: `ProgressBarLook`, `progress_bar_height`, `progress_bar_recipe`. Also used by navigation_progress

## Watch out for

- `ui` can't share out width to a column of zero, so an empty section is a special case in `share_track`, and an empty or full bar one in `draw_bar`.
- Only NavigationProgress is drawn with `draw_bar`.
- Stripes are one broad dashed line at a slant, drawn 2000 points wide and cut off, because `ui` doesn't say how wide the bar is.
- An upright bar is drawn from the top, so its last section comes first.

## Inside the file

- `draw_bar`: Draws a bar filled as far as `value`, from 0 to 1.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
