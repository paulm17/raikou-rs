# Changing Image

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/image.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/text_lines_tests.blood`
- Tests of its look and sums: `crates/raikou-core/fit_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/image_panel.blood`

## Uses

None.

## Used by

- [Typography](../typography/develop.md): `Image`

## Looks and sums it calls

- `crates/raikou-core/fit.blood`: `Fit`. Also used by avatar, lightbox

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
