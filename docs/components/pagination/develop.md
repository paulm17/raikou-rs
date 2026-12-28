# Changing Pagination

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/pagination.blood`
- Look: `crates/raikou-style/pagination_recipe.blood`
- Tests: `crates/raikou-widgets/pagination_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/page_range_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/pagination_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/page_range.blood`: `page_range`
- `crates/raikou-style/pagination_recipe.blood`: `PageState`, `page_button_size`, `page_recipe`

## Watch out for

- Which numbers show is worked out in `crates/raikou-core/page_range.blood`.
- Previous and next have a fixed size, or their hidden words would widen them.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
