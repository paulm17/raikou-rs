# Typography

A page of text, with the space around each part that an article needs.

Mantine's styles the HTML it is given. `ui` has no HTML, so this takes the parts one by one.

**Source:** `crates/raikou-widgets/typography.blood` · **Knitted:** uses 8 other widget files, used by none

## Example

```blood
raikou.widgets.typography([
    raikou.widgets.heading_part(.H2, "The Analytical Engine")
    raikou.widgets.paragraph_part("It was a design for a general computer.")
    raikou.widgets.quote_part("It weaves algebraic patterns.", "– Ada Lovelace")
]).build(mut v, "article", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `heading_part(level: Heading, text: str) -> TextPart`
- `paragraph_part(text: str) -> TextPart`
- `quote_part(text: str, cite: str = "") -> TextPart`: Leave `cite` empty for a quote without a source.
- `list_part(move list: List) -> TextPart`
- `code_part(text: str) -> TextPart`: Lines of code in a grey block.
- `image_part(move image: Image) -> TextPart`
- `line_part() -> TextPart`: A thin line across.
- `typography(move parts: Vec<TextPart>) -> Typography`
- `mixed_part(move runs: Vec<TextRun>, width: f32) -> TextPart`: A paragraph with bold words, code or colours in it. It wraps at `width` points.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `.Md` | The size of paragraphs and lists. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Each part as its own component does: headings as headings, and so on.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
