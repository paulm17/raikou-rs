# Changing Center

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/center.blood`
- Tests: `crates/raikou-widgets/floating_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/center_panel.blood`

## Uses

None.

## Used by

None.

## Watch out for

- It is a plain row with both alignments set to the middle, so several children sit side by side.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
