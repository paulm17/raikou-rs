# JsonInput

A TextInput for JSON. It says where the first mistake is, and can show the JSON tidied under the field.

It is one line, because typing doesn't reach longer fields in `ui`. JSON of several lines can be pasted; its line breaks become spaces. `raikou.core.check_json` does the same check for the app.

**Source:** `crates/raikou-widgets/json_input.blood` · **Knitted:** uses 3 other widget files, used by none

## Example

```blood
raikou.widgets.json_input<Msg>("Settings", s.text)
    .description("Pasting several lines works")
    .radius(.Md)
    .tidied()
    .build(mut v, "json", t) { move text => .Typed { text } }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `json_input(label: str, text: str) -> JsonInput<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `tidied` | nothing | off | Shows the JSON under the field while it is good, on several lines. |
| `messages` | `invalid: str, unfinished: str` | its own messages | What to say about a mistake, with `{at}` where its place goes, and about JSON that stops too early. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | The app's own error, such as a setting that doesn't exist. It replaces `invalid`. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the field is empty. |
| `required` | nothing | off | Adds a star to the label. Checking that there is something is up to the app. |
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
