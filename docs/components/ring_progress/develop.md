# Changing RingProgress

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/ring_progress.blood`
- Look: `crates/raikou-style/loading_indicator_recipe.blood`
- Look: `crates/raikou-style/ring_progress_recipe.blood`
- Tests: `crates/raikou-widgets/ring_progress_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/amounts_tests.blood`
- Tests of its look and sums: `crates/raikou-style/button_recipe_tests.blood`, `crates/raikou-style/ring_progress_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/ring_progress_panel.blood`

## Uses

- [overlays](../_shared/overlays.md): `OverlayChange`, `OverlayMsg`, `Overlays`, `Overlays.shows_tip`, `Tip`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/loading_indicator_recipe.blood`: `TURN`. Also used by loading_indicator
- `crates/raikou-style/ring_progress_recipe.blood`: `ring_shape`, `ring_track`

## Watch out for

- The first and last sections have the round ends, so the others are drawn over them.
- `build_tips` works out which section the pointer is on, since `ui` only knows the whole ring.

## Inside the file

- `RingProgress.arcs`: Where each section starts and ends, clockwise from the top. Sections past 100 are cut off.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
