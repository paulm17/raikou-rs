# Changing Spoiler

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/spoiler.blood`
- Tests: `crates/raikou-widgets/spoiler_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/spoiler_panel.blood`

## Uses

- [Anchor](../anchor/develop.md): `Anchor`
- [Highlight](../highlight/develop.md): `Highlight.count_lines`, `highlight`

## Used by

None.

## Watch out for

- `build_text` measures the text with Highlight's `count_lines`, so the link is there only when needed.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
