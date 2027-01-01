# Changing Group

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/group.blood`
- Tests: `crates/raikou-widgets/layout_tests.blood`, `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/group_panel.blood`

## Uses

- [Stack](../stack/develop.md): `Stack`

## Used by

- [Chip, ChipGroup](../chip/develop.md): `wrap_lines`
- [Flex](../flex/develop.md): `WrapShape`, `wrapped`
- [Grid](../grid/develop.md): `wrap_lines`
- [MultiSelect](../multi_select/develop.md): `wrap_lines`

## Watch out for

- `wrap_lines` also places the cells of Grid, the chips of ChipGroup and the pills of MultiSelect.
- `wrap_lines` allows a hair of slack, so that rounding never starts a new line. Keep it.
- `wrapped` draws the lines of Group and Flex. `grown` gives a child its equal share.

## Inside the file

- `wrap_lines`: Where each line ends: one past the index of its last child. Every line has at least one child.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
