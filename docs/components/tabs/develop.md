# Changing Tabs

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/tabs.blood`
- Look: `crates/raikou-style/tabs_recipe.blood`
- Tests: `crates/raikou-widgets/structure_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/structure_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/tabs_panel.blood`

## Uses

- [Badge](../badge/develop.md): `Badge`, `Badge.natural_width`
- [Icon](../icon/develop.md): `icon`

## Used by

- [Accordion](../accordion/develop.md): `step_index`
- [RadioGroup](../radio_group/develop.md): `step_index`
- [SegmentedControl](../segmented_control/develop.md): `step_index`

## Looks and sums it calls

- `crates/raikou-style/tabs_recipe.blood`: `TabState`, `TabsVariant`, `tab_height`, `tab_recipe`, `tabs_line`, `tabs_line_color`

## Watch out for

- `move_focus` lives here, and `step_index` is also used by Accordion.

## Inside the file

- `step_index`: The nearest index that `skip` doesn't rule out, going round at the ends.
- `Tab.has_right`: Whether something follows the label.
- `edge_line`: A line along the bottom of the stack it is in, or down its right side.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
