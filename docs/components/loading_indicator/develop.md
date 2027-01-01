# Changing LoadingIndicator

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/loading_indicator.blood`
- Look: `crates/raikou-style/loading_indicator_recipe.blood`
- Tests: `crates/raikou-widgets/loading_indicator_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/amounts_tests.blood`
- Tests of its look and sums: `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/loading_indicator_panel.blood`

## Uses

None.

## Used by

- [ActionIcon](../action_icon/develop.md): `loading_indicator`
- [Button](../button/develop.md): `loading_indicator`
- [field_frame](../_shared/field_frame.md): `loading_indicator`
- [LoadingOverlay](../loading_overlay/develop.md): `LoadingKind`, `loading_indicator`
- [Notification](../notification/develop.md): `loading_indicator`
- [Stepper](../stepper/develop.md): `loading_indicator`

## Looks and sums it calls

- `crates/raikou-style/loading_indicator_recipe.blood`: `TURN`, `loading_indicator_recipe`, `loading_indicator_size`. Also used by ring_progress

## Watch out for

- It keeps the window drawing for as long as it shows. Never leave one in something that is only hidden.
- With reduced motion it fades instead of spinning.
- Bars and dots are faint strokes with a lit part sliding over them. `ui` can't start one movement later than another, so they can't grow and shrink in turn.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
