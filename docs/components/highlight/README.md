# Highlight

Text with some of its words marked, such as the results of a search.

`ui` doesn't say where it breaks lines, so this breaks them itself and must be told its width. Without `width` the text is one line, cut off where it doesn't fit.

**Source:** `crates/raikou-widgets/highlight.blood` · **Knitted:** uses 1 other widget file, used by 1

## Example

```blood
raikou.widgets.highlight("The theme is there to be themed: change the colours, and the rest follows.", ["the"])
    .width(300.0)
    .build(mut v, "highlight", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `highlight(text: str, words: [str]) -> Highlight`: Marks every place where one of `words` stands in `text`, in capitals or not.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `word` | `word: str, hue: Hue` | none | Marks this word too, in a colour of its own. |
| `color` | `hue: Hue` | `.Yellow` | The colour of the marks. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `muted` | nothing | `.Body` | Draws the text itself quieter than body text. |
| `whole_words` | nothing | off | Marks "the" but not the start of "there". |
| `match_case` | nothing | off | "the" doesn't mark "The". |
| `match_accents` | nothing | off | "cafe" doesn't mark "café". |
| `width` | `pt: f32` | one line | Wraps the text to this many points. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

The whole text in one piece.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
