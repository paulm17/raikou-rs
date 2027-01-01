# StepInput

A number that can be typed, or stepped with the arrow keys or arrow buttons.

The app keeps the text, not the number, so that half-typed values such as "1." survive. Read the number with `step_value`.

**Source:** `crates/raikou-widgets/step_input.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.step_input<Msg>("Guests", s.text)
    .placeholder("How many?")
    .description("Input description")
    .build(mut v, "guests", t) { move text => .Typed { text } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps the text, not a number, so that a half-typed "1." isn't lost. Read it with `step_value`.

## Made with

- `step_input(label: str, text: str) -> StepInput<M>`
- `step_value(text: str) -> Option<f64>`: The number in a StepInput's text, or `.None` if it is empty or half typed.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `min` | `min: f64` | none | Lowest number allowed. It is applied when the field loses the keyboard. |
| `max` | `max: f64` | none | Highest number allowed. It is applied when the field loses the keyboard. |
| `step` | `step: f64` | `1.0` | How far one press of an arrow moves. Shift, Page Up and Page Down move ten times as far. |
| `decimals` | `decimals: u8` | `0` | Digits allowed after the point. Starts at 0, for whole numbers. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers, as in a search box. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the field. Also marks the field as wrong. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the field is empty. |
| `required` | nothing | off | Adds a star to the label. Checking the value is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `prefix` | `words: str` | none | Quiet text at the start of the field, such as `"$$"`. It isn't part of the number. |
| `suffix` | `words: str` | none | Quiet text at the end of the field, such as `"kg"`. It isn't part of the number. |
| `hide_arrows` | nothing | off | Draws no arrow buttons. The arrow keys still work. |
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
