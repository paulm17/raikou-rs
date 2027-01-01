# ColorSwatch

A small sample of one colour, with squares behind it if you can see through it.

**Source:** `crates/raikou-widgets/color_swatch.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.color_swatch<Msg>(t.tones(.Teal).filled)
    .label("Teal")
    .on_click(.Chose { hue: .Teal })
    .build(mut v, "teal", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Give a swatch that can be clicked a `label`, or a screen reader only says "button".

## Made with

- `color_swatch(color: ui.Color) -> ColorSwatch<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `label: str` | none | What a screen reader says, such as "Dark red". Give one to a swatch that can be clicked. |
| `size` | `pt: f32` | `28.0` | Width and height in points. |
| `radius` | `size: ControlSize` | fully round | Rounding of the corners. |
| `shadow` | `shadow: bool` | on | Whether it has a faint edge, so that a colour like the page's still shows. |
| `on_click` | `move msg: M` | none | The message a click sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_with(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: `body` is drawn in the middle, such as a tick.

## Screen readers

An image with its label, or a button if it can be clicked. Without either it is skipped.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
