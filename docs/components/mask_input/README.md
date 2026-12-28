# MaskInput

A TextInput that keeps what is typed to a pattern, such as a phone number's.

The app keeps a `MaskState`, which holds the pattern, and passes it every edit:

```blood
.Phone { edit } => if s.phone.apply(edit) { /* it has just been filled in */ }
```

In a pattern `9` is any digit, `a` any letter, `*` either, and everything else is itself.

**Source:** `crates/raikou-widgets/mask_input.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.mask_input<Msg>("Phone", s.phone)
    .description("Ten digits")
    .placeholder("(212) 555-0100")
    .radius(.Md)
    .build(mut v, "phone", t) { move edit => .Phone { edit } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps a `MaskState` and passes it each `MaskEdit`.

## Made with

- `mask_state(pattern: str) -> MaskState`: Starts empty.
- `mask_input(label: str, state: MaskState) -> MaskInput<M>`

## What `MaskState` can do

- `text()`: The text as it is shown, with the pattern's own characters.
- `typed()`: Only what was typed.
- `complete()`: Whether every place is filled in.
- `set(text: str)`: Replaces what is there, with or without the pattern's own characters. It can't be undone.
- `apply(edit: MaskEdit)`: Returns whether every place in the pattern has just been filled in.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the field. Also marks the field as wrong. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the field is empty, such as an example. |
| `required` | nothing | off | Adds a star to the label. Checking the value is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `right_icon` | `symbol: str` | none | An SF Symbol at the right end of the field. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_edit: |move MaskEdit| -> M)`: `on_edit` is given what was done and returns what to send.

## Screen readers

A text field with its label and text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
