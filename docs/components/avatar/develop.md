# Changing Avatar

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/avatar.blood`
- Look: `crates/raikou-style/avatar_recipe.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/fit_tests.blood`, `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/avatar_recipe_tests.blood`, `crates/raikou-style/badge_recipe_tests.blood`, `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/avatar_panel.blood`

## Uses

None.

## Used by

- [AvatarGroup](../avatar_group/develop.md): `Avatar`, `avatar`, `draw_avatar`, `initials`
- [Persona](../persona/develop.md): `Avatar`, `avatar`

## Looks and sums it calls

- `crates/raikou-core/fit.blood`: `Fit`. Also used by image, lightbox
- `crates/raikou-style/avatar_recipe.blood`: `avatar_recipe`, `avatar_size`, `hue_for_name`. Also used by avatar_group, theme_icon. Its functions are also called by the recipes of alert
- `crates/raikou-style/button_recipe.blood`: `Variant`. Also used by action_icon, alert, button, copy_button, nav_link, theme_icon. Its functions are also called by the recipes of action_icon, avatar, badge, chip, nav_link, pagination

## Watch out for

- The initials are read out as the whole name.

## Inside the file

- `draw_avatar`: Draws an avatar a little smaller than its size, so that an AvatarGroup can put an edge around it.
- `initials`: The first letters of the first two words, or the first two letters of a single word, in capitals.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
