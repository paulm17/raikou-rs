# RadioGroup

A set of options where only one can be chosen.

**Source:** `crates/raikou-widgets/radio_group.blood` · **Knitted:** uses 4 other widget files, used by none

## Example

```blood
raikou.widgets.radio_group<Msg>(["Daily", "Weekly", "Never"], s.picked).label("Digest")
    .on_change { option => .Pick { option } }.build(mut v, "digest", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `radio_group(options: [str], selected: Option<u64>) -> RadioGroup<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `label: str` | none | A heading above the options. |
| `variant` | `variant: ChoiceVariant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `gap` | `size: ControlSize` | `10.0` | Space between options. Starts at `Xs`. |
| `horizontal` | nothing | off | Puts them side by side. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|u64\| -> M` | none | `message` is given the index of the chosen option and returns what to send. |
| `description` | `words: str` | none | Text under the heading, for more detail. |
| `error` | `words: str` | none | An error message under the options. |
| `required` | nothing | off | Adds a star to the heading. Checking that something is chosen is up to the app. |
| `details` | `words: [str]` | none | Text under each option, in order. |
| `disable` | `index: u64` | none | The option at this index can't be chosen. Call it once for each. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_arrows(mut v: ui.View<M>, key: str, t: Theme, on_arrow: |u64, ui.Id| -> M)`: The same, with arrow keys that choose the next or last option. `on_arrow` is given its index, and an id for `move_focus`.

## Screen readers

Its radio buttons, one after another.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
