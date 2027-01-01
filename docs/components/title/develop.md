# Changing Title

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/title.blood`
- Look: `crates/raikou-style/label_recipe.blood`
- Look: `crates/raikou-style/title_recipe.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/text_lines_tests.blood`
- Tests of its look and sums: `crates/raikou-core/heading_tests.blood`, `crates/raikou-style/label_recipe_tests.blood`, `crates/raikou-style/surface_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/title_panel.blood`

## Uses

- [text_lines](../_shared/text_lines.md): `TextPlan`, `TextRun`, `draw_plain`, `draw_runs`

## Used by

- [Typography](../typography/develop.md): `title`

## Looks and sums it calls

- `crates/raikou-core/heading.blood`: `Heading`
- `crates/raikou-style/label_recipe.blood`: `TextTone`. Also used by anchor, highlight, icon, label. Its functions are also called by the recipes of anchor, icon, title
- `crates/raikou-style/title_recipe.blood`: `title_recipe`

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
