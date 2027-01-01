# Changing EmptyState

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/empty_state.blood`
- Look: `crates/raikou-style/empty_state_recipe.blood`
- Tests: `crates/raikou-widgets/display_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/placement_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/empty_state_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/placement.blood`: `Align`
- `crates/raikou-style/empty_state_recipe.blood`: `EmptyStateIcon`, `empty_state_gap`, `empty_state_icon`, `empty_state_icon_size`, `empty_state_recipe`

## Watch out for

- With `.End` the icon is drawn after the words, so that it ends up on the right.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
