# Changing NavLink

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/nav_link.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Look: `crates/raikou-style/nav_link_recipe.blood`
- Tests: `crates/raikou-widgets/nav_link_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/avatar_recipe_tests.blood`, `crates/raikou-style/badge_recipe_tests.blood`, `crates/raikou-style/button_recipe_tests.blood`, `crates/raikou-style/nav_link_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/nav_link_panel.blood`

## Uses

- [Accordion](../accordion/develop.md): `turned_chevron`
- [Collapse](../collapse/develop.md): `appearing`
- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/button_recipe.blood`: `Variant`. Also used by action_icon, alert, avatar, button, copy_button, theme_icon. Its functions are also called by the recipes of action_icon, avatar, badge, chip, nav_link, pagination
- `crates/raikou-style/nav_link_recipe.blood`: `NavLinkState`, `nav_link_recipe`

## Watch out for

- Don't give it `v.describe` text: that would replace the name its text gives it.
- The arrow is Accordion's `turned_chevron`, and links inside appear with Collapse's fade.
- `build_with` and `build_side` share `open_link` and `close_link`, because Blood rejects passing one block through another.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
