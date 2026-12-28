# Mark

Words with a coloured fill behind them, like a highlighter pen. To mark words inside a longer text, use Highlight.

**Source:** `crates/raikou-widgets/mark.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.mark("Highlighted")
    .build(mut v, "mark", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `mark(text: str) -> Mark`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Yellow` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | The size. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Plain text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
