# ChoiceGroup

Several Checkboxes or Switches under one label, where any number can be on.

Mantine has a Checkbox.Group and a Switch.Group. Make them with `checkbox_group` and `switch_group`.

**Source:** `crates/raikou-widgets/choice_group.blood` · **Knitted:** uses 3 other widget files, used by 1

## Example

```blood
raikou.widgets.checkbox_group<Msg>(["Email", "Text message", "Post"], s.ways)
    .label("How to reach you")
    .on_change { option => .Way { option } }
    .build(mut v, "ways", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- When `on_change` sends an index, call `raikou.widgets.toggle_option(mut s.ways, option)`.

## Made with

- `checkbox_group(options: [str], picked: [u64]) -> ChoiceGroup<M>`
- `switch_group(options: [str], picked: [u64]) -> ChoiceGroup<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `label: str` | none | A heading above the options. |
| `description` | `words: str` | none | Text under the heading, for more detail. |
| `error` | `words: str` | none | An error message under the options. |
| `required` | nothing | off | Adds a star to the heading. Checking that something is on is up to the app. |
| `details` | `words: [str]` | none | Text under each option, in order. |
| `disable` | `index: u64` | none | The option at this index can't be changed. Call it once for each. |
| `most` | `count: u64` | any number | Once this many are on, the others can't be turned on. |
| `variant` | `variant: ChoiceVariant` | `.Filled` | Only Checkboxes have variants. |
| `color` | `hue: Hue` | none | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `gap` | `size: ControlSize` | `10.0` | Space between options. Starts at `Xs`. |
| `horizontal` | nothing | off | Puts them side by side. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|u64\| -> M` | nothing happens | `message` is given the index of the clicked option. Pass it to `toggle_option`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

The heading, then each checkbox or switch with its state.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
