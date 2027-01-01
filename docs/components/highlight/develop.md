# Changing Highlight

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/highlight.blood`
- Look: `crates/raikou-style/label_recipe.blood`
- Look: `crates/raikou-style/mark_recipe.blood`
- Tests: `crates/raikou-widgets/highlight_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/text_lines_tests.blood`
- Tests of its look and sums: `crates/raikou-core/highlight_tests.blood`, `crates/raikou-style/label_recipe_tests.blood`, `crates/raikou-style/mark_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/highlight_panel.blood`

## Uses

- [text_lines](../_shared/text_lines.md): `TextPlan`, `TextRun`, `count_run_lines`, `draw_runs`

## Used by

- [Spoiler](../spoiler/develop.md): `Highlight.count_lines`, `highlight`

## Looks and sums it calls

- `crates/raikou-core/highlight.blood`: `WordSearch`, `find_words`
- `crates/raikou-style/label_recipe.blood`: `TextShape`, `TextTone`, `label_recipe`. Also used by anchor, icon, label, title. Its functions are also called by the recipes of anchor, icon, title
- `crates/raikou-style/mark_recipe.blood`: `mark_recipe`. Also used by mark

## Watch out for

- It turns the text into runs, and [text_lines](../_shared/text_lines.md) breaks them into lines and draws them.
- Finding words is done in `crates/raikou-core/highlight.blood`, which has its own tests.

## Inside the file

- `Highlight.count_lines`: How many lines the text makes in its width.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
