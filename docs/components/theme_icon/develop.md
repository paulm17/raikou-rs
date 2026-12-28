# Changing ThemeIcon

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/theme_icon.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/avatar_recipe.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/avatar_recipe_tests.blood`, `crates/raikou-style/badge_recipe_tests.blood`, `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/theme_icon_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `action_icon_size`. Also used by action_icon, action_icon_group, alert, close_button, file_input, lightbox, multi_select, select, tags_input
- `crates/raikou-style/avatar_recipe.blood`: `theme_icon_recipe`. Also used by avatar. Its functions are also called by the recipes of alert
- `crates/raikou-style/button_recipe.blood`: `Variant`. Also used by action_icon, alert, avatar, button, copy_button, nav_link. Its functions are also called by the recipes of action_icon, avatar, badge, chip, nav_link, pagination

## Watch out for

- Its look is in `avatar_recipe.blood`, and its sizes are ActionIcon's.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
