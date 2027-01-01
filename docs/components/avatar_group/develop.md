# Changing AvatarGroup

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/avatar_group.blood`
- Look: `crates/raikou-style/avatar_recipe.blood`
- Tests: `crates/raikou-widgets/avatar_group_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/avatar_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/avatar_group_panel.blood`

## Uses

- [Avatar](../avatar/develop.md): `Avatar`, `avatar`, `draw_avatar`, `initials`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/avatar_recipe.blood`: `avatar_size`. Also used by avatar, theme_icon. Its functions are also called by the recipes of alert

## Watch out for

- The overlap is a negative `v.margin_x`, called straight after each avatar is closed. Later avatars are drawn over earlier ones.
- The edge is inside the avatar's size, as in Mantine, so the picture is 4 points smaller than in an Avatar alone.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
