# Changing ActionIcon

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/action_icon.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Tests: `crates/raikou-widgets/action_icon_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/avatar_recipe_tests.blood`, `crates/raikou-style/badge_recipe_tests.blood`, `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/action_icon_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [LoadingIndicator](../loading_indicator/develop.md): `loading_indicator`

## Used by

- [ActionIconGroup](../action_icon_group/develop.md): `ActionIcon`, `draw_action_icon`
- [Alert](../alert/develop.md): `ActionIcon`, `draw_action_icon`
- [CloseButton](../close_button/develop.md): `ActionIcon`, `draw_action_icon`
- [CopyButton](../copy_button/develop.md): `ActionIcon`
- [dialog](../_shared/dialog.md): `action_icon`

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `ActionIconLook`, `action_icon_recipe`, `action_icon_size`. Also used by action_icon_group, alert, close_button, file_input, lightbox, multi_select, select, tags_input, theme_icon
- `crates/raikou-style/button_recipe.blood`: `ButtonState`, `Variant`. Also used by alert, avatar, button, copy_button, nav_link, theme_icon. Its functions are also called by the recipes of action_icon, avatar, badge, chip, nav_link, pagination

## Watch out for

- The label is drawn too small to see, under the icon. That is what gives the button its spoken name.
- `draw_action_icon` draws Alert's cross, CloseButton and the icons of an ActionIconGroup.
- It must stay a single clickable box, or a trigger can't be attached to it.

## Inside the file

- `draw_action_icon`: Draws the button in any look, for the components built on it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
