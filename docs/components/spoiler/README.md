# Spoiler

Hides what doesn't fit a height, with a link that shows the rest.

`build_text` measures its text and leaves the link out when everything fits. `ui` doesn't say how tall other content is, so with `build` the link is always there: draw short content without a Spoiler.

**Source:** `crates/raikou-widgets/spoiler.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.spoiler<Msg>(s.open)
    .height(60.0)
    .on_toggle(.Toggle)
    .build_text(mut v, "spoiler", t, "The Analytical Engine has no pretensions whatever to originate anything. It can do whatever we know how to order it to perform. It can follow analysis; but it has no power of anticipating any analytical relations or truths.", 300.0)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `spoiler(open: bool) -> Spoiler<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `height` | `pt: f32` | `100.0` | Height in points while closed. Starts at 100. Text is cut after its last whole line. |
| `labels` | `show: str, hide: str` | "Show more", "Show less" | The link while closed, and while open. Starts as "Show more" and "Show less". |
| `size` | `size: ControlSize` | `.Md` | Size of the text and the link. |
| `on_toggle` | `msg: M` | none | The message a click on the link sends. |

## Drawing it

- `build_text(mut v: ui.View<M>, key: str, t: Theme, text: str, width: f32)`: Hides part of `text`, which wraps to `width` points.
- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: Hides part of what `body` draws.

## Screen readers

The content, then a link read as a button.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
