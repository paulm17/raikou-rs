# Changing Label

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/label.blood`
- Look: `crates/raikou-style/label_recipe.blood`
- Tests: `crates/raikou-widgets/label_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/text_lines_tests.blood`
- Tests of its look and sums: `crates/raikou-style/label_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: `examples/playground/panels/label_panel.blood`

## Uses

- [text_lines](../_shared/text_lines.md): `TextPlan`, `TextRun`, `draw_plain`, `draw_runs`

## Used by

- [Anchor](../anchor/develop.md): `label`
- [Blockquote](../blockquote/develop.md): `label`
- [DataList](../data_list/develop.md): `label`
- [dialog](../_shared/dialog.md): `label`
- [Divider](../divider/develop.md): `label`
- [Dropzone](../dropzone/develop.md): `label`
- [Fieldset](../fieldset/develop.md): `label`
- [List](../list/develop.md): `label`
- [Mark](../mark/develop.md): `label`
- [NumberFormatter](../number_formatter/develop.md): `Label`, `label`
- [Typography](../typography/develop.md): `label`

## Looks and sums it calls

- `crates/raikou-style/label_recipe.blood`: `TextShape`, `TextTone`, `TextWeight`, `label_recipe`, `text_height`. Also used by anchor, highlight, icon, title. Its functions are also called by the recipes of anchor, icon, title

## Watch out for

- The space above and below a line stays outside the part that is cut off, or the next line would show in it.
- `label_recipe` is also used by Highlight, and `tone_color` by many recipes. Check them all after a colour change.
- With a `width`, a gradient or runs, [text_lines](../_shared/text_lines.md) breaks the lines. Without, `ui` does.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
