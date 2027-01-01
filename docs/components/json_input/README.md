# JsonInput

A [Textarea](../textarea/README.md) for JSON. It says where the first mistake is, and can tidy the JSON when the user leaves the box.

The app keeps a `TextareaState` and passes it every edit, as for a Textarea:

```blood
pub json: raikou.widgets.TextareaState = raikou.widgets.textarea_state("settings", "{}")

.Edit { edit } => { let _ = s.json.apply(edit) }
```

**Source:** `crates/raikou-widgets/json_input.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.json_input<Msg>("Settings")
    .description("Tidied when you leave the box")
    .autosize(2, .Some(10))
    .tidied()
    .build(mut v, "json", t, s.json) { move edit => .Edit { edit } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Keep a `TextareaState` with its own name, and pass it every `TextareaEdit`. What it can do, and how to use it in a second window, is in [Textarea](../textarea/README.md).
- Call `raikou.core.check_json(s.json.text())` before using the JSON. It does the same check, and gives the tidied JSON, so `s.json.set(tidy)` can tidy it from a button.

## Made with

- `json_input(label: str) -> JsonInput<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `tidied` | nothing | off | Tidies good JSON when the user leaves the box: one value a line, two spaces a level. It can be undone. |
| `messages` | `invalid: str, unfinished: str` | its own messages | What to say about a mistake, with `{line}` and `{at}` where its line and character go, and about JSON that stops too early. |
| `rows` | `rows: u32` | 2 | Always this many lines tall. Longer text scrolls. |
| `autosize` | `least: u32, most: Option<u32>` | off | As tall as the text, from `least` lines up to `most`, and then it scrolls. `.None` never stops growing. Replaces `rows`. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | The app's own error, such as a setting that doesn't exist. It replaces `invalid`. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the box is empty. |
| `required` | nothing | off | Adds a star to the label. Checking that there is something is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the first line. |
| `right_icon` | `symbol: str` | none | An SF Symbol at the right end of the first line. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, state: TextareaState, on_edit: |move TextareaEdit| -> M)`: `on_edit` is given what was done and returns what to send.

## Screen readers

A text field with its label and text. An error is separate text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
