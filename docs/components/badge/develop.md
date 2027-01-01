# Changing Badge

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/badge.blood`
- Look: `crates/raikou-style/badge_recipe.blood`
- Tests: `crates/raikou-widgets/badge_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/badge_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/badge_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`

## Used by

- [ButtonGroup](../button_group/develop.md): `Badge.natural_width`
- [Tabs](../tabs/develop.md): `Badge`, `Badge.natural_width`

## Looks and sums it calls

- `crates/raikou-style/badge_recipe.blood`: `BadgeVariant`, `badge_font_size`, `badge_height`, `badge_padding_x`, `badge_recipe`

## Watch out for

- Tabs measures a badge with `natural_width` to leave room for it.

## Inside the file

- `Badge.natural_width`: The width it takes when nothing limits it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
