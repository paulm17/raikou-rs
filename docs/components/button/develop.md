# Changing Button

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/button.blood`
- Look: `crates/raikou-style/button_recipe.blood`
- Tests: `crates/raikou-widgets/button_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/avatar_recipe_tests.blood`, `crates/raikou-style/badge_recipe_tests.blood`, `crates/raikou-style/button_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/button_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [LoadingIndicator](../loading_indicator/develop.md): `loading_indicator`

## Used by

- [ButtonGroup](../button_group/develop.md): `Button`
- [CopyButton](../copy_button/develop.md): `Button`
- [DownloadTrigger](../download_trigger/develop.md): `Button`
- [FileButton](../file_button/develop.md): `Button`

## Looks and sums it calls

- `crates/raikou-style/button_recipe.blood`: `ButtonLook`, `ButtonState`, `Variant`, `button_height`, `button_padding_x`, `button_recipe`. Also used by action_icon, alert, avatar, copy_button, nav_link, theme_icon. Its functions are also called by the recipes of action_icon, avatar, badge, chip, nav_link, pagination

## Watch out for

- This is the reference component. A change to its shape should also go in the shared [rules](../develop.md), and probably into other components.
- While loading, the label is almost transparent, not removed: the button keeps its width, and `ui` drops fully transparent text from the spoken name.
- `build` and `build_content` share `open_frame` and `close_frame`, because Blood rejects passing one block through another.
- `variant_colors` in its recipe also colours other components. Check them after a colour change.
- `corners` is set only by [ButtonGroup](../button_group/develop.md), which rounds just the ends of its bar.

## Inside the file

- `open_frame`: Starts the button. What is drawn next, until `close_frame`, is its content.
- `close_frame`: Adds the loading indicator, then the button's message, shortcuts and accessibility.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
