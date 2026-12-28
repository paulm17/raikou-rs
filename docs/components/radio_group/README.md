# RadioGroup

A set of options where only one can be chosen.

**Source:** `crates/raikou-widgets/radio_group.blood` · **Knitted:** uses 1 other widget file, used by none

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

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Its radio buttons, one after another.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
