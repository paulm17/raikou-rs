# Changing Checkbox

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/checkbox.blood`
- Look: `crates/raikou-style/checkbox_recipe.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Tests: `crates/raikou-widgets/controls_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/checkbox_panel.blood`

## Uses

- [choice_row](../_shared/choice_row.md): `ChoiceRow`, `close_choice`, `close_choice_card`, `open_card_words`, `open_choice`, `open_choice_card`
- [Icon](../icon/develop.md): `icon`

## Used by

- [Chip, ChipGroup](../chip/develop.md): `draw_tick`
- [ChoiceGroup](../choice_group/develop.md): `Checkbox`
- [ColorPicker](../color_picker/develop.md): `draw_tick`

## Looks and sums it calls

- `crates/raikou-style/checkbox_recipe.blood`: `checkbox_recipe`
- `crates/raikou-style/choice_recipe.blood`: `ChoiceState`, `ChoiceVariant`, `choice_size`. Also used by chip, choice_row, radio, radio_group, switch. Its functions are also called by the recipes of checkbox, radio, switch

## Watch out for

- The label, description and error are drawn by [choice_row](../_shared/choice_row.md). Draw only the box between `open_choice` and `close_choice`.
- `draw_tick` is also used by Chip and ColorPicker.
- The box is drawn by `CheckMark`, which `build`, `build_card` and `build_indicator` share.
- Something clickable inside a card is a button in a button. It works with the mouse, but keep cards to text and pictures.

## Inside the file

- `draw_tick`: Mantine's tick, which it draws on a 10 by 7 grid.
- `draw_dash`: Mantine's dash, which it draws on a 32 by 6 grid.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
