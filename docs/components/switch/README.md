# Switch

Turns one setting on or off. The app owns the state and passes it in on every draw.

**Source:** `crates/raikou-widgets/switch.blood` · **Knitted:** uses 2 other widget files, used by 1

## Example

```blood
raikou.widgets.switch<Msg>("Send me the news", s.checked)
    .on_change { checked => .Toggled { checked } }
    .build(mut v, "switch", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `switch(label: str, checked: bool) -> Switch<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `track_labels` | `on: str, off: str` | none | Short text inside the track for each state, such as "ON" and "OFF". The track widens to fit. |
| `thumb_dot` | `shown: bool` | on | Whether the thumb has a dot in the track's colour. It does by default. |
| `thumb_icons` | `on: str, off: str` | a dot | SF Symbols in the thumb for each state, in place of its dot. An empty one shows the dot. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the label. Also marks the control as wrong. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | fully round | Rounding of the corners. |
| `label_left` | nothing | off | Puts the label before the control instead of after it. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|bool\| -> M` | none | `message` is given the new state and returns what to send. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A switch, checked or not.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
