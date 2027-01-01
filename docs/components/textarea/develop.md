# Changing Textarea

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/textarea.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/textarea_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/more.blood`
- Playground: `examples/playground/panels/textarea_panel.blood`

## Uses

- [field_frame](../_shared/field_frame.md): `FieldFrame`, `FieldLines`, `close_field`, `open_field`, `same_change`

## Used by

- [JsonInput](../json_input/develop.md): `Textarea`, `Textarea.into_frame`, `TextareaEdit`, `TextareaState`, `TextareaState.replacing`, `draw_editor`, `textarea`

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldVariant`. Also used by autocomplete, date_input, field_frame, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- It is Blood's `v.editor` over a `ui.SharedDocument`. Typing, the caret, selecting, undo and scrolling to the caret are all Blood's.
- `ui` refuses an edit made to older text than the document has now, and one meant for another document. That is why every state needs its own name.
- `build` borrows the state, so that a long text and its history aren't copied on every draw.
- The height is set by the frame's smallest and largest height, and the editor fills it. Don't give the editor a height of its own.
- `on_enter` is an ordinary `v.on_key`, which comes before the editor's own Enter.

## Inside the file

- `tidy_lines`: `SharedDocument` tidies what is typed, but not what it starts with.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
