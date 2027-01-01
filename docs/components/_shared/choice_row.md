# choice_row

What Checkbox, Radio and Switch share: the clickable row, the label, the description and the error.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/choice_row.blood`
- Look: `crates/raikou-style/choice_recipe.blood`
- Tests: `crates/raikou-widgets/controls_tests.blood`, `crates/raikou-widgets/choice_group_tests.blood`

## Uses

None.

## Used by

- [Checkbox](../checkbox/develop.md): `ChoiceRow`, `close_choice`, `close_choice_card`, `open_card_words`, `open_choice`, `open_choice_card`
- [Radio](../radio/develop.md): `ChoiceKey`, `ChoiceRow`, `close_choice`, `close_choice_card`, `open_card_words`, `open_choice`, `open_choice_card`
- [RadioGroup](../radio_group/develop.md): `ChoiceKey`, `choice_id`
- [Switch](../switch/develop.md): `ChoiceRow`, `close_choice`, `open_choice`

## Looks and sums it calls

- `crates/raikou-style/choice_recipe.blood`: `choice_text`. Also used by checkbox, chip, radio, radio_group, switch. Its functions are also called by the recipes of checkbox, radio, switch

## Watch out for

- Call `open_choice`, draw only the box, circle or track, then call `close_choice` with the control's width.
- The label on the button is only for screen readers, so its text takes no space.
- A radio button's state is also said in words, because on a Mac `ui` tells VoiceOver it is a plain group.

## Inside the file

- `open_choice_card`, `open_card_words`, `close_choice_card`: The same as a card that is clicked as a whole. Draw the box or circle between the first two.
- `choice_id`: The id of the part that takes the keyboard, for `move_focus`.
- `ChoiceKey`: A key that moves to another option. Only RadioGroup gives any.
- `open_choice`: Starts the row. Draw only the box, circle or track before calling `close_choice`.
- `radio_words`: On a Mac, `ui` tells VoiceOver that a radio button is a plain group, so its state is said in words.
- `close_choice`: Adds the text around the control. `control_width` lines the description up with the label.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
