# Changing LoadingOverlay

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/loading_overlay.blood`
- Look: `crates/raikou-style/alert_recipe.blood`
- Tests: `crates/raikou-widgets/feedback_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/alert_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/loading_overlay_panel.blood`

## Uses

- [LoadingIndicator](../loading_indicator/develop.md): `loading_indicator`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/alert_recipe.blood`: `loading_overlay_recipe`. Also used by alert

## Watch out for

- It must cover everything inside it, and stop Tab as well as the mouse.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
