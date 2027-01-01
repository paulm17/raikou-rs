# Changing SegmentedControl

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/segmented_control.blood`
- Look: `crates/raikou-style/segmented_control_recipe.blood`
- Tests: `crates/raikou-widgets/segmented_control_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/segmented_control_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [Tabs](../tabs/develop.md): `step_index`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/segmented_control_recipe.blood`: `SEGMENT_INSET`, `SegmentState`, `segment_height`, `segment_label_recipe`, `segment_padding`, `segmented_control_recipe`

## Watch out for

- It asks `v.is_hovered` for each option, because the words are drawn under the buttons and not in them.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
