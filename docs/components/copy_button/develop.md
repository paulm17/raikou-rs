# Changing CopyButton

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/copy_button.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Tests: `crates/raikou-widgets/copy_button_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/avatar_recipe_tests.blood`, `crates/raikou-style/badge_recipe_tests.blood`, `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/copy_button_panel.blood`

## Uses

- [ActionIcon](../action_icon/develop.md): `ActionIcon`
- [Button](../button/develop.md): `Button`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/button_recipe.blood`: `Variant`. Also used by action_icon, alert, avatar, button, nav_link, theme_icon. Its functions are also called by the recipes of action_icon, avatar, badge, chip, nav_link, pagination

## Watch out for

- Timers can't be cancelled, so `CopyState` counts them and the tick stays until the last is done.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
