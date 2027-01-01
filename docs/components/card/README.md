# Card

A Paper made of parts, some padded and some reaching its edges.

Mantine's sections cancel the card's padding. `ui` has no negative margins upwards or downwards, so here each part adds its own padding instead, and the card is told about its parts before it draws them.

**Source:** `crates/raikou-widgets/card.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
let line = raikou.widgets.card_section().border().padded()
let parts: Vec<raikou.widgets.CardPart> = [line, raikou.widgets.card_content(), line]
raikou.widgets.card(parts)
    .pad(.Md)
    .radius(.Md)
    .shadow(.Sm)
    .border()
    .build(mut v, "card", t) { mut v, i =>
        raikou.widgets.label(["Header", "The card's content", "Footer"][i]).build(mut v, "words", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `card_content() -> CardPart`: Ordinary content, with the card's padding around it.
- `card_section() -> CardPart`: Reaches the card's edges, for a picture or a coloured strip.
- `card(move parts: Vec<CardPart>) -> Card`

## Options of CardPart

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `border` | nothing | off | A line above and below, except at the ends of the card and between two bordered sections, which share one. Only for sections. |
| `padded` | nothing | on | Adds the card's padding inside a section. |

## Options of Card

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |
| `pad` | `size: ControlSize` | `16.0` | Space around each padded part. Starts at `Md`. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `shadow` | `size: ControlSize` | none | Draws a shadow. |
| `border` | nothing | off | Draws an outline. |
| `horizontal` | nothing | off | Puts the parts side by side. Each is as wide as its content, except the last, which takes what is left. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>, u64| -> ())`: `body` draws what is inside the part with the given index.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
