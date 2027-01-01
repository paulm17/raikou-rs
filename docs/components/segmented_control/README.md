# SegmentedControl

A few options side by side, where one is always chosen.

**Source:** `crates/raikou-widgets/segmented_control.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.segmented_control("Library", ["Raikou", "Mantine", "Chakra"], s.picked)
    .build(mut v, "library", t) { option, id => .Picked { option, id } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app passes the id it is sent to `raikou.widgets.move_focus`, or the arrow keys don't move the keyboard.

## Made with

- `segmented_control(label: str, options: [str], active: u64) -> SegmentedControl`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | the neutral look | Fills the chosen option with a colour. |
| `size` | `size: ControlSize` | `.Sm` | Sets the height, padding and text size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Hug` | Every option has the same width. Use `.Fill` to share out the whole width. |
| `vertical` | nothing | off | One option above the other. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `icons` | `symbols: [str]` | none | An SF Symbol before each option, in order. |
| `icons_only` | nothing | off | Shows only the icons. An option without one keeps its text. Screen readers still say them all. |
| `disable` | `index: u64` | none | The option at this index can't be chosen. Call it once for each. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |u64, ui.Id| -> M)`: `on_change` is given the index of the option to choose, and an id for `move_focus`.

## Screen readers

A button for each option, with the control's label and whether it is chosen.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
