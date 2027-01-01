# Textarea

Text of several lines. Enter starts a new line, or sends the text as in a chat box, and Tab moves on to the next control.

The app keeps a `TextareaState`, which holds the text, the caret and what can be undone, and passes it every edit:

```blood
pub notes: raikou.widgets.TextareaState = raikou.widgets.textarea_state("notes", "")

.Notes { edit } => { let _ = s.notes.apply(edit) }
```

**Source:** `crates/raikou-widgets/textarea.blood` · **Knitted:** uses 1 other widget file, used by 1

## Example

```blood
raikou.widgets.textarea<Msg>("Notes")
    .description("Enter starts a new line")
    .placeholder("Anything we should know?")
    .autosize(2, .Some(6))
    .build(mut v, "notes", t, s.notes) { move edit => .Notes { edit } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Keep a `TextareaState` for each Textarea, each with its own name, and pass it every `TextareaEdit`. Moving the caret is an edit too.
- In any window but the first, start it with `textarea_state_in`. In the wrong window the box is empty and can't be typed in.
- With `on_enter`, send the text and then empty the box with `set("")`. Ignore the message if the box is empty: holding Enter down sends it again.

## Made with

- `textarea_state(name: str, text: str) -> TextareaState`: `name` must be different for every Textarea in the app.
- `textarea_state_in(window: u64, name: str, text: str) -> TextareaState`: For another window. `ui` numbers windows from 1, in the order they were opened.
- `textarea(label: str) -> Textarea<M>`

## What `TextareaState` can do

- `text()`: The text. Lines end with `\n`, however they ended when they were typed or pasted.
- `is_empty()`: Whether there is no text.
- `set(text: str)`: Replaces all of the text. The user can undo it.
- `apply(edit: TextareaEdit)`: Returns whether the text changed.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `rows` | `rows: u32` | 2 | Always this many lines tall. Longer text scrolls. |
| `autosize` | `least: u32, most: Option<u32>` | off | As tall as the text, from `least` lines up to `most`, and then it scrolls. `.None` never stops growing. Replaces `rows`. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the box. Also marks it as wrong. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the box is empty. |
| `required` | nothing | off | Adds a star to the label. Checking the value is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the first line. |
| `right_icon` | `symbol: str` | none | An SF Symbol at the right end of the first line. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_enter` | `move msg: M` | starts a line | Enter sends this message instead of starting a line. Shift and Enter start one. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, state: TextareaState, on_edit: |move TextareaEdit| -> M)`: `on_edit` is given what was done and returns what to send.

## Screen readers

A text field with its label and text. An error is separate text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
