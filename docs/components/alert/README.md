# Alert

A message that stands out on the page, with an optional title, icon and cross.

The app decides whether to draw it, and stops when it is sent the `on_close` message.

**Source:** `crates/raikou-widgets/alert.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.alert<Msg>("Your trial ends tomorrow.")
    .title("Careful")
    .radius(.Md)
    .icon("star")
    .on_close(.Closed)
    .build(mut v, "alert", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `alert(message: str) -> Alert<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `title` | `title: str` | none | The title. |
| `icon` | `symbol: str` | none | An SF Symbol before the text. |
| `variant` | `variant: Variant` | `.Light` | The same looks as a Button. Starts as `Light`. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `on_close` | `msg: M` | none | Adds a cross, which sends `msg`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_content(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>, move ui.Color| -> ())`: Like `build`, with your own content under the title in place of the message. `body` is given the colour of the icon.

## Screen readers

Its text, read out when it appears.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
