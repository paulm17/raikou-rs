# Changing Anchor

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/anchor.blood`
- Look: `crates/raikou-style/anchor_recipe.blood`
- Look: `crates/raikou-style/label_recipe.blood`
- Tests: `crates/raikou-widgets/small_buttons_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/label_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/anchor_panel.blood`

## Uses

- [Label](../label/develop.md): `label`
- [UnstyledButton](../unstyled_button/develop.md): `UnstyledButton`, `close_unstyled`, `open_unstyled`

## Used by

- [Breadcrumbs](../breadcrumbs/develop.md): `anchor`
- [Spoiler](../spoiler/develop.md): `Anchor`

## Looks and sums it calls

- `crates/raikou-style/anchor_recipe.blood`: `Underline`, `underline_inset`, `underline_recipe`
- `crates/raikou-style/label_recipe.blood`: `TextWeight`, `tone_color`. Also used by highlight, icon, label, title. Its functions are also called by the recipes of anchor, icon, title

## Watch out for

- The underline is a drawn line, not a text style.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
