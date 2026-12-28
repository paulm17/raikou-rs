# MultiSelect

Picks several of a list of options, and shows the choices as pills.

The list stays open while options are picked. `ui` doesn't tell a control how wide it is, and the pills must know when to start a new line, so a MultiSelect has a width in points.

**Source:** `crates/raikou-widgets/multi_select.blood` · **Knitted:** uses 7 other widget files, used by 3

## Example

```blood
raikou.widgets.multi_select<Msg>("Favourite fruit", ["Apple", "Banana", "Cherry", "Grape", "Mango"], s.picked)
    .placeholder("Pick some")
    .description("Input description")
    .on_toggle { option => .Toggled { option } }
    .build(mut v, "fruit", t, s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays`, passed last to `build`. The app keeps the list of picked options with `toggle_option`.

## Made with

- `multi_select(label: str, options: [str], picked: [u64]) -> MultiSelect<M>`
- `toggle_option(mut picked: Vec<u64>, option: u64)`: Adds `option` to the picked ones, or takes it out. Call it with what `on_toggle` was given.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `searchable` | nothing | off | Adds a field to search the options. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the control. Also marks it as wrong. |
| `placeholder` | `placeholder: str` | `"Choose"` | Faint text shown while nothing is chosen. |
| `required` | nothing | off | Adds a star to the label. Checking the choice is up to the app. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: f32` | `280.0` | Width in points. Starts as 280. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `max` | `max: u64` | none | How many can be picked. The other options are greyed out once there are that many. |
| `on_toggle` | `message: \|u64\| -> M` | none | `message` is given the index of an option that was picked, or taken out again, and returns what to send. The app passes the index to `toggle_option`. |
| `on_clear` | `msg: M` | none | Adds a cross that takes out every choice, in place of the arrows while there are any. The Delete key does the same. The app empties its list when it gets `msg`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, o: Overlays<M>)`

## Screen readers

A button with its label and what is picked.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
