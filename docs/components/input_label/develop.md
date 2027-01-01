# Changing InputLabel

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/input_label.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: none of its own
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: not shown
- Playground: no page of its own

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldState`, `field_recipe`. Also used by autocomplete, date_input, field_frame, file_input, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- It exists because Slider and others draw no label. Mantine's `Input` is the closest thing to it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Update this folder and its row in the [map](../README.md).
