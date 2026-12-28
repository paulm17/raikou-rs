# Stepper

Numbered steps, such as those of a long form, showing which are done.

The app keeps the current step and draws its content itself, as with Tabs.

**Source:** `crates/raikou-widgets/stepper.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.stepper<Msg>([
    raikou.widgets.step("Account").description("Your email")
    raikou.widgets.step("Payment").description("Card")
    raikou.widgets.step("Finish")
], s.active)
    .on_change { step => .Go { step } }
    .build(mut v, "stepper", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps the current step and draws its content.

## Made with

- `step(label: str) -> Step`
- `stepper(move steps: Vec<Step>, active: u64) -> Stepper<M>`: `active` is the index of the current step. Past the last one, every step is done.

## Options of Step

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `description` | `description: str` | none | Quieter text under the label. |
| `icon` | `symbol: str` | none | An SF Symbol in place of the number. A finished step shows a tick instead. |
| `loading` | `loading: bool` | off | Shows a loading indicator in place of the number, icon or tick. |

## Options of Stepper

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | Sets the size of the circles and the text. |
| `radius` | `size: ControlSize` | circles | Rounding of the corners. |
| `vertical` | nothing | off | One step under the other. Use it where there isn't room for them side by side. |
| `on_change` | `message: \|u64\| -> M` | none | Lets the user click a step to go to it. `message` is given its index and returns what to send. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Each step's name and whether it is done.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
