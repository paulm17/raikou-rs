# Changing Typography

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/typography.blood`
- Tests: `crates/raikou-widgets/display_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/heading_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/typography_panel.blood`

## Uses

- [Blockquote](../blockquote/develop.md): `blockquote`
- [Code](../code/develop.md): `code`
- [Divider](../divider/develop.md): `divider`
- [Image](../image/develop.md): `Image`
- [Label](../label/develop.md): `label`, `label_runs`
- [List](../list/develop.md): `List`
- [text_lines](../_shared/text_lines.md): `TextRun`
- [Title](../title/develop.md): `title`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/heading.blood`: `Heading`

## Watch out for

- The space between two parts is the larger of what each of them wants, as in CSS.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
