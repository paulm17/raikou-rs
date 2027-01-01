# Blockquote

Words from somewhere else, with a line down the side, and where they come from.

**Source:** `crates/raikou-widgets/blockquote.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.blockquote("The Analytical Engine weaves algebraic patterns, just as the Jacquard loom weaves flowers and leaves.")
    .cite("– Ada Lovelace")
    .icon("info.circle")
    .build(mut v, "quote", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `blockquote(text: str) -> Blockquote`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `cite` | `words: str` | none | Who said it, or where it is from. Shown under the text. |
| `icon` | `symbol: str` | none | An SF Symbol in a circle over the top left corner. Leave 20 points free to the left of the quote, where half of it hangs. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Plain text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
