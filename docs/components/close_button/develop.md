# Changing CloseButton

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/close_button.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Tests: `crates/raikou-widgets/small_buttons_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/close_button_panel.blood`

## Uses

- [ActionIcon](../action_icon/develop.md): `ActionIcon`, `draw_action_icon`

## Used by

- [Notification](../notification/develop.md): `close_button`

## Looks and sums it calls

- `crates/raikou-style/action_icon_recipe.blood`: `close_button_recipe`. Also used by action_icon, action_icon_group, alert, file_input, lightbox, multi_select, select, tags_input, theme_icon

## Watch out for

- Fields draw a cross with `close_button_recipe`, but not with this component: a separate button would be a Tab stop.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
