# TextInput

One line of text. The app owns the text and passes it in on every draw.

**Source:** `crates/raikou-widgets/text_input.blood` · **Knitted:** uses 1 other widget file, used by 3

## Example

```blood
raikou.widgets.text_input<Msg>("Your name", s.text)
    .placeholder("Ada Lovelace")
    .description("Input description")
    .build(mut v, "name", t) { move text => .Typed { text } }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `text_input(label: str, text: str) -> TextInput<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers, as in a search box. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the field. Also marks the field as wrong. |
| `success` | `words: str` | none | Good news under the field, such as "That name is free", which also makes the field green. An error hides it. |
| `loading` | `loading: bool` | off | Shows a loading indicator at the right end, in place of the icon. The field still works. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the field is empty. |
| `required` | nothing | off | Adds a star to the label. Checking the value is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `right_icon` | `symbol: str` | none | An SF Symbol at the right end of the field. |
| `read_only` | `read_only: bool` | off | Shows the text without letting it be changed. The field still takes the keyboard, so a screen reader can read it. `ui` doesn't let the text of such a field be selected. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |move str| -> M)`: `on_change` is given the new text and returns what to send.
- `build_sides(mut v: ui.View<M>, key: str, t: Theme, left: f32, right: f32, on_change: |move str| -> M, side: |mut ui.View<M>, FieldSide| -> ())`: The same, with your own content at the ends of the field, such as a button. `left` and `right` are how many points to keep for each. `side` draws the one it is given, and isn't called for one of 0.

## Screen readers

A text field with its label and text. An error is separate text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
