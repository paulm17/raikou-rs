# Changing ActionIconGroup

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/action_icon_group.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Tests: `crates/raikou-widgets/small_buttons_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/action_icon_group_panel.blood`

## Uses

- [ActionIcon](../action_icon/develop.md): `ActionIcon`, `draw_action_icon`
- [ButtonGroup](../button_group/develop.md): `GroupText`, `JoinedBar.draw_texts`, `joined_bar`, `joined_corners`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `ActionIconLook`, `action_icon_size`. Also used by action_icon, alert, close_button, file_input, lightbox, multi_select, select, tags_input, theme_icon

## Watch out for

- Where two outlines meet, the second is drawn over the first, so that they look like one line.
- How pieces join, and the words between them, are in `JoinedBar` of [ButtonGroup](../button_group/develop.md).

## Inside the file

- `joined_corners`: Rounds only the corners of piece `index` that are at an end of the bar.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
