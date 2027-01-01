# Code

A piece of code, in letters of one width. Inside a line, or as a block of several lines.

**Source:** `crates/raikou-widgets/code.blood` · **Knitted:** uses 1 other widget file, used by 1

## Example

```blood
raikou.widgets.code("let name = \"Ada\"\nlet born = 1815")
    .build(mut v, "code", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `code(text: str) -> Code`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `block` | nothing | off | Fills the width it is given and keeps the line breaks in the text. Longer lines wrap. |
| `color` | `hue: Hue` | a neutral grey | The colour, from the theme's palettes. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_scrolling(mut v: ui.View<M>, key: str, t: Theme, moved: f32, on_scroll: |f32| -> M)`: A block whose long lines go on past its edge. Scrolling sideways over it, or pressing the arrow keys after a click, sends how far to move the text. The app keeps that and passes it as `moved`, which starts at 0.

## Screen readers

Plain text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
