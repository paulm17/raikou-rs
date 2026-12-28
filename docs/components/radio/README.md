# Radio

One option of several, with a label. RadioGroup lays out a whole set.

**Source:** `crates/raikou-widgets/radio.blood` · **Knitted:** uses 1 other widget file, used by 1

## Example

```blood
raikou.widgets.radio<Msg>("Send me the news", s.checked)
    .on_select(.Toggled { checked: !s.checked })
    .build(mut v, "radio", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `radio(label: str, selected: bool) -> Radio<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the label. Also marks the control as wrong. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `variant` | `variant: ChoiceVariant` | `.Filled` | The look. |
| `label_left` | nothing | off | Puts the label before the control instead of after it. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_select` | `msg: M` | none | Sent when this option is clicked, even if it is already selected. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A radio button, with its state also said in words. VoiceOver says "group".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
