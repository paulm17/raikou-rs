# Changing List

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/list.blood`
- Tests: `crates/raikou-widgets/list_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/text_lines_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/list_panel.blood`

## Uses

- [Icon](../icon/develop.md): `icon`
- [Label](../label/develop.md): `label`, `label_runs`
- [text_lines](../_shared/text_lines.md): `TextRun`

## Used by

- [Typography](../typography/develop.md): `List`

## Watch out for

- Going further in starts counting from 1, and coming back out carries on.

## Inside the file

- `List.numbers`: The number of each item. Going further in starts from 1, and coming back out carries on.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
