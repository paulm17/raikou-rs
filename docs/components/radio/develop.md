# Changing Radio

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/radio.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Look: `crates/raikou-style/radio_recipe.blood`
- Tests: `crates/raikou-widgets/controls_tests.blood`
- Tests of its look and sums: `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/radio_panel.blood`

## Uses

- [choice_row](../_shared/choice_row.md): `ChoiceKey`, `ChoiceRow`, `close_choice`, `close_choice_card`, `open_card_words`, `open_choice`, `open_choice_card`
- [Icon](../icon/develop.md): `icon`

## Used by

- [RadioGroup](../radio_group/develop.md): `Radio`

## Looks and sums it calls

- `crates/raikou-style/choice_recipe.blood`: `ChoiceState`, `ChoiceVariant`, `choice_size`. Also used by checkbox, chip, choice_row, radio_group, switch. Its functions are also called by the recipes of checkbox, radio, switch
- `crates/raikou-style/radio_recipe.blood`: `radio_dot_size`, `radio_recipe`. Also used by radio_group

## Watch out for

- The label, description and error are drawn by [choice_row](../_shared/choice_row.md).
- The circle is drawn by `RadioMark`, which `build`, `build_card` and `build_indicator` share.
- `keys` is set only by RadioGroup, for its arrow keys.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
