# field_frame

What every text field shares: label, required star, description, border, icon, placeholder, error and good news. Apps use it through [Input](../input/README.md).

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/field_frame.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/fields_tests.blood`

## Uses

- [LoadingIndicator](../loading_indicator/develop.md): `loading_indicator`

## Used by

- [Autocomplete](../autocomplete/develop.md): `close_field`, `open_field`
- [ChoiceGroup](../choice_group/develop.md): `field_note`
- [DateInput](../date_input/develop.md): `FieldFrame`, `close_field`, `open_field`
- [FileInput](../file_input/develop.md): `FieldFrame`, `close_field`, `open_field`
- [Input](../input/develop.md): `FieldFrame`, `close_field`, `close_field_words`, `open_field`, `open_field_words`
- [JsonInput](../json_input/develop.md): `FieldFrame`, `close_field`, `field_note`, `open_field`
- [MaskInput](../mask_input/develop.md): `close_field`, `open_field`, `same_change`
- [MultiSelect](../multi_select/develop.md): `FieldFrame`, `close_field`, `open_field`
- [Select](../select/develop.md): `FieldFrame`, `close_field`, `open_field`
- [StepInput](../step_input/develop.md): `FieldFrame`, `close_field`, `open_field`
- [TagsInput](../tags_input/develop.md): `FieldFrame`, `close_field`, `open_field`
- [Textarea](../textarea/develop.md): `FieldFrame`, `FieldLines`, `OpenField`, `close_field`, `open_field`, `same_change`
- [TextInput](../text_input/develop.md): `FieldFrame`, `OpenField`, `close_field`, `open_field`

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldLook`, `FieldState`, `FieldVariant`, `field_inset`, `field_line`, `field_padding`, `field_recipe`. Also used by autocomplete, date_input, file_input, input_label, json_input, mask_input, multi_select, overlay_list, pin_input, select, step_input, tags_input, textarea, text_input, tree_select. Its functions are also called by the recipes of pin

## Watch out for

- Call `open_field`, then `v.field` with the returned `name` and `spec`, then `close_field`.
- `ui` draws an empty field's spoken name as its placeholder. That is made transparent, and the real placeholder is drawn on top.
- The caret is as tall as the space inside the padding, so leave it one line. With `lines` set it has its own height.
- `lines` is for text of several lines, as in Textarea. Icons and the placeholder then stay beside the first line.
- `mono` is for letters of one width, as in JsonInput.
- Handle presses on crosses and arrows in the field's own `v.on_input`. A separate button would be a Tab stop.
- `prefix`, `suffix`, `loading`, `success` and `left_room` are used only by TextInput, StepInput and Input so far.
- The suffix sits before whatever `right` keeps free, such as arrows.
- A new option here isn't seen by apps until each field passes it on.

## Inside the file

- `open_field`: Starts the frame. Call `v.field` next, with the returned `name` and `spec`. `right` is the space to keep free after the text.
- `close_field`: Draws what sits on top of the field, then the error under it.
- `open_field_words`, `close_field_words`: Only the column with the label above and the notes below. `Input.build_wrapper` uses them alone.
- `same_change`: Compares two edits, for messages that hold one. `ui` can't.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
