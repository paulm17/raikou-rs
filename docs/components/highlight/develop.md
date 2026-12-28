# Changing Highlight

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/highlight.blood`
- Look: `crates/raikou-style/label_recipe.blood`
- Look: `crates/raikou-style/mark_recipe.blood`
- Tests: `crates/raikou-widgets/highlight_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/highlight_tests.blood`, `crates/raikou-style/label_recipe_tests.blood`, `crates/raikou-style/mark_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/highlight_panel.blood`

## Uses

None.

## Used by

- [Indicator](../indicator/develop.md): `whole_text`
- [Spoiler](../spoiler/develop.md): `Highlight.count_lines`, `highlight`

## Looks and sums it calls

- `crates/raikou-core/highlight.blood`: `Span`, `find_words`, `mark_pieces`, `split_words`, `wrap_words`
- `crates/raikou-style/label_recipe.blood`: `TextShape`, `TextTone`, `label_recipe`. Also used by anchor, icon, label, title. Its functions are also called by the recipes of anchor, icon, title
- `crates/raikou-style/mark_recipe.blood`: `mark_recipe`. Also used by mark

## Watch out for

- What is drawn is in pieces, so `whole_text` gives screen readers the text once. Indicator uses it too.
- Pieces are measured from the start of the line, so that the letters stand as they would in one piece.
- Finding words and breaking lines is done in `crates/raikou-core/highlight.blood`, which has its own tests.

## Inside the file

- `Highlight.count_lines`: How many lines the text makes in its width.
- `whole_text`: Text for screen readers alone, where what is drawn is in pieces. It is too small and faint to see, and takes no room in a stack.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
