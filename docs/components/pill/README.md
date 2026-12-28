# Pill

A small rounded label for one of several values, with a cross if it can be taken out. MultiSelect and TagsInput draw what was picked with it.

**Source:** `crates/raikou-widgets/pill.blood` · **Knitted:** uses 2 other widget files, used by 2

## Example

```blood
raikou.widgets.pill<Msg>("React")
    .on_remove(.Remove)
    .build(mut v, "pill", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `pill(text: str) -> Pill<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `contrast` | nothing | off | For a pill on a grey background: white in light, and the page's colour in dark. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_remove` | `msg: M` | none | Shows a cross, and sends this when it is clicked. |
| `measure` | `mut v: ui.View<N>` | – | How wide it will be, for `Group.build_wrapped`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Its text. The cross is not a Tab stop inside a MultiSelect or TagsInput.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
