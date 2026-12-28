# DateInput

A TextInput for a date, typed as `YYYY-MM-DD`. There is no calendar.

It takes only digits and dashes, and says so when no such day exists. Leaving the field fills in what is clear, so `2024-2-9` becomes `2024-02-09`, and empties it if part of the date is missing. Read the text with `raikou.core.parse_date`.

**Source:** `crates/raikou-widgets/date_input.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.date_input<Msg>("Date of birth", s.text)
    .description("As YYYY-MM-DD")
    .radius(.Md)
    .build(mut v, "date", t) { move text => .Typed { text } }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `date_input(label: str, text: str) -> DateInput<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `invalid` | `message: str` | `"There is no such date"` | The message for a day that doesn't exist, such as February 30. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | The app's own error, such as a date that is too late. It replaces `invalid`. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the field is empty. |
| `required` | nothing | off | Adds a star to the label. Checking that there is a date is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `right_icon` | `symbol: str` | none | An SF Symbol at the right end of the field. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |move str| -> M)`: `on_change` is given the new text and returns what to send.

## Screen readers

A text field with its label and text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
