# Changing Alert

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/alert.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/alert_recipe.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Tests: `crates/raikou-widgets/feedback_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/alert_recipe_tests.blood`, `crates/raikou-style/avatar_recipe_tests.blood`, `crates/raikou-style/badge_recipe_tests.blood`, `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/alert_panel.blood`

## Uses

- [ActionIcon](../action_icon/develop.md): `ActionIcon`, `draw_action_icon`
- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `ActionIconLook`, `close_button_recipe`. Also used by action_icon, action_icon_group, close_button, file_input, lightbox, multi_select, select, tags_input, theme_icon
- `crates/raikou-style/alert_recipe.blood`: `AlertLook`, `alert_recipe`. Also used by loading_overlay
- `crates/raikou-style/button_recipe.blood`: `Variant`. Also used by action_icon, avatar, button, copy_button, nav_link, theme_icon. Its functions are also called by the recipes of action_icon, avatar, badge, chip, nav_link, pagination

## Watch out for

- Its recipe file also holds LoadingOverlay's look.
- The cross is drawn by `draw_action_icon` with `close_button_recipe`, not by CloseButton.

## Inside the file

- `open_alert`: Draws the icon and title. The content comes next.
- `close_alert`: Draws the cross.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
