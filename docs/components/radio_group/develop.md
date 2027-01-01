# Changing RadioGroup

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/radio_group.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Look: `crates/raikou-style/radio_recipe.blood`
- Tests: `crates/raikou-widgets/controls_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: no page of its own

## Uses

- [choice_row](../_shared/choice_row.md): `ChoiceKey`, `choice_id`
- [ChoiceGroup](../choice_group/develop.md): `GroupWords`
- [Radio](../radio/develop.md): `Radio`
- [Tabs](../tabs/develop.md): `step_index`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/choice_recipe.blood`: `ChoiceVariant`. Also used by checkbox, chip, choice_row, radio, switch. Its functions are also called by the recipes of checkbox, radio, switch
- `crates/raikou-style/radio_recipe.blood`: `radio_group_recipe`. Also used by radio

## Watch out for

- It takes the option's index, and builds one message for each option in `on_change`.
- `build` has no arrow keys, because moving the keyboard takes an id that the app passes to `move_focus`. `build_arrows` sends it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
