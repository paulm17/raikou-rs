# Changing Collapse

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/collapse.blood`
- Tests: `crates/raikou-widgets/feedback_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/amounts_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/collapse_panel.blood`

## Uses

None.

## Used by

- [Accordion](../accordion/develop.md): `appearing`
- [NavLink](../nav_link/develop.md): `appearing`

## Watch out for

- `appearing` is the shared fade for something that has just appeared. Accordion and NavLink use it.

## Inside the file

- `appearing`: A fade when something appears. Reduced motion keeps it, since nothing moves.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
