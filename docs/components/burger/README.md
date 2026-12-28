# Burger

A button with three lines that turn into a cross while what it opens is open.

**Source:** `crates/raikou-widgets/burger.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.burger<Msg>("Menu", s.opened)
    .color(.Blue)
    .on_click(.Toggle)
    .build(mut v, "burger", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `burger(label: str, opened: bool) -> Burger<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | the text colour | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `line` | `pt: f32` | goes with the size | Thickness of the lines in points. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A button with its label.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
