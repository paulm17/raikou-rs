# Changing ButtonGroup

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/button_group.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Tests: `crates/raikou-widgets/choice_group_tests.blood`
- Tests of its look and sums: `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/choices.blood`
- Playground: `examples/playground/panels/button_group_panel.blood`

## Uses

- [Badge](../badge/develop.md): `Badge.natural_width`
- [Button](../button/develop.md): `Button`

## Used by

- [ActionIconGroup](../action_icon_group/develop.md): `GroupText`, `JoinedBar.draw_texts`, `joined_bar`, `joined_corners`

## Looks and sums it calls

- `crates/raikou-style/button_recipe.blood`: `button_height`, `button_padding_x`, `group_text_recipe`

## Watch out for

- ActionIconGroup uses `JoinedBar` too, so check both.
- Outlines meet by moving the second button one point left. `ui` has no such margin upwards, so in a column each button is in a box one point too low for it.
- In a column the width is measured, because the buttons must all be as wide as the widest.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
