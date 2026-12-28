# Changing ScrollArea

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/scroll_area.blood`
- Tests: `crates/raikou-widgets/fields_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/scroll_area_panel.blood`

## Uses

None.

## Used by

None.

## Watch out for

- `v.on_click` does nothing on a scroll container. Wrap it when it needs a click.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
