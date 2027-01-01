# Chip, ChipGroup

A rounded button that is on or off. A ChipGroup picks one or several from a set.

**Source:** `crates/raikou-widgets/chip.blood` · **Knitted:** uses 3 other widget files, used by none

## Example

```blood
raikou.widgets.chip_group<Msg>(["React", "Svelte", "Vue"], s.picked)
    .on_change { option => .Pick { option } }
    .build(mut v, "chips", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `chip(label: str, checked: bool) -> Chip<M>`
- `chip_group(options: [str], picked: [u64]) -> ChipGroup<M>`

## Options of Chip

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `variant` | `variant: ChoiceVariant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour when it is on. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | fully round | Rounding of the corners. |
| `icon` | `symbol: str` | a tick | An SF Symbol in place of the tick. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|bool\| -> M` | none | `message` is given the new state and returns what to send. |

## Options of ChipGroup

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `single` | nothing | off | Only one can be on, like radio buttons. This changes what a screen reader says; the app still decides what a click does. |
| `variant` | `variant: ChoiceVariant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | none | Rounding of the corners. |
| `icon` | `symbol: str` | a tick | An SF Symbol in place of the tick. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `width` | `pt: f32` | one line | Starts a new line where a chip doesn't fit in this many points. Without it there is one line. |
| `on_change` | `message: \|u64\| -> M` | none | `message` is given the index of the clicked option. If several can be on, pass it to `toggle_option`. |

## Drawing it

- `Chip.build(mut v: ui.View<M>, key: str, t: Theme)`
- `ChipGroup.build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A switch or a radio button, named by its label.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
