# Changing Code

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/code.blood`
- Look: `crates/raikou-style/code_recipe.blood`
- Tests: `crates/raikou-widgets/code_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`, `crates/raikou-widgets/text_lines_tests.blood`
- Tests of its look and sums: `crates/raikou-style/code_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/code_panel.blood`

## Uses

- [text_lines](../_shared/text_lines.md): `whole_text`

## Used by

- [Typography](../typography/develop.md): `code`

## Looks and sums it calls

- `crates/raikou-style/code_recipe.blood`: `code_recipe`. Also used by kbd

## Watch out for

- `ui` paints no background behind text, so the box around it has the fill.
- JsonInput shows its tidied JSON with a Code block.
- `build_scrolling` paints its lines, because `ui` can't move a box sideways. The app keeps how far they are moved.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
