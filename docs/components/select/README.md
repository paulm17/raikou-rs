# Select

Picks one of a list of options. For one that can be searched, see [Combobox](../combobox/README.md).

The list is drawn by `Overlays`, so it is never cut off by a scroll area.

**Source:** `crates/raikou-widgets/select.blood` · **Knitted:** uses 6 other widget files, used by 2

## Example

```blood
raikou.widgets.select<Msg>("Favourite fruit", ["Apple", "Banana", "Cherry", "Grape", "Mango"], s.picked)
    .placeholder("Pick one")
    .description("Input description")
    .on_change { option => .Picked { option } }
    .build(mut v, "select", t, s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays`, passed last to `build`.

## Made with

- `select(label: str, options: [str], selected: Option<u64>) -> Select<M>`
- `combobox(label: str, options: [str], selected: Option<u64>) -> Select<M>`: A Select that can be searched by typing.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the control. Also marks it as wrong. |
| `placeholder` | `placeholder: str` | `"Choose"` | Faint text shown while nothing is chosen. |
| `required` | nothing | off | Adds a star to the label. Checking the choice is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|u64\| -> M` | none | `message` is given the index of the chosen option and returns what to send. |
| `on_clear` | `msg: M` | none | Adds a cross that empties the Select, in place of the arrows while something is chosen. The Delete and Backspace keys do the same. The app sets `selected` to none when it gets `msg`. |
| `messages` | `clicks: Vec<M>` | none | The same as `on_change`, with the message for each option already made. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, o: Overlays<M>)`

## Screen readers

A button with its label and the chosen option.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
