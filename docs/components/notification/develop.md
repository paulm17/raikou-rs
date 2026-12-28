# Changing Notification

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/notification.blood`
- Look: `crates/raikou-style/notification_recipe.blood`
- Tests: `crates/raikou-widgets/notification_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/notification_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/notification_panel.blood`

## Uses

- [CloseButton](../close_button/develop.md): `close_button`
- [Icon](../icon/develop.md): `icon`
- [LoadingIndicator](../loading_indicator/develop.md): `loading_indicator`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/notification_recipe.blood`: `NOTIFICATION_ICON`, `notification_recipe`

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
