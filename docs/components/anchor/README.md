# Anchor

A text link on one line. What it opens is up to the app.

`ui` has no link role, so screen readers call it a button.

**Source:** `crates/raikou-widgets/anchor.blood` · **Knitted:** uses 2 other widget files, used by 2

## Example

```blood
raikou.widgets.anchor<Msg>("Read the guide")
    .on_click(.Clicked)
    .build(mut v, "link", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `anchor(text: str) -> Anchor<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `weight` | `weight: TextWeight` | `.Regular` | How bold the text is. |
| `underline` | `underline: Underline` | `.Hover` | When the line under it shows. |
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A button, because `ui` has no link role.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
