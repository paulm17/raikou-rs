# Changing Chip, ChipGroup

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/chip.blood`
- Look: `crates/raikou-style/chip_recipe.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Tests: `crates/raikou-widgets/chip_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/chip_recipe_tests.blood`, `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/chip_panel.blood`

## Uses

- [Checkbox](../checkbox/develop.md): `draw_tick`
- [Group](../group/develop.md): `wrap_lines`
- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/chip_recipe.blood`: `chip_height`, `chip_padding`, `chip_recipe`, `chip_tick`, `chip_tick_gap`
- `crates/raikou-style/choice_recipe.blood`: `ChoiceState`, `ChoiceVariant`. Also used by checkbox, choice_row, radio, radio_group, switch. Its functions are also called by the recipes of checkbox, radio, switch

## Watch out for

- Its width is the same on or off, so chips never move when one is clicked.
- `single` only changes what screen readers say. The app decides what a click does.
- The tick is Checkbox's `draw_tick`, and wrapping is Group's `wrap_lines`.

## Inside the file

- `chip_width`: The same whether it is on or off, so that chips never move when one is clicked.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
