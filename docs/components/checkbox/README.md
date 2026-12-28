# Checkbox

A tick box with a label. The app owns the state and passes it in on every draw.

**Source:** `crates/raikou-widgets/checkbox.blood` · **Knitted:** uses 1 other widget file, used by 2

## Example

```blood
raikou.widgets.checkbox<Msg>("I agree to sell my privacy", s.checked)
    .on_change { checked => .Toggled { checked } }
    .build(mut v, "checkbox", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `checkbox(label: str, checked: bool) -> Checkbox<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `indeterminate` | `indeterminate: bool` | off | Shows a dash, for a box that stands for a list where only some items are ticked. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the label. Also marks the control as wrong. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `variant` | `variant: ChoiceVariant` | `.Filled` | The look. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `label_left` | nothing | off | Puts the label before the control instead of after it. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|bool\| -> M` | none | `message` is given the new state and returns what to send. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A switch, checked or not. VoiceOver says "checkbox".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
