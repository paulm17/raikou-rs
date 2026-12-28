# HoverCard

A panel that opens while the pointer or the keyboard is on a control, such as a preview of a person's profile. Unlike a Popover it doesn't stop the page from being used.

Open it with `trigger().hover_card(name)`, and draw it inside `window_root`, after the page. The keyboard can open it but not move into it, so put nothing in it that is found nowhere else.

**Source:** `crates/raikou-widgets/hover_card.blood` · **Knitted:** uses 3 other widget files, used by none

## Example

```blood
raikou.widgets.button<Msg>("Ada Lovelace").build(mut v, "button", t)
raikou.widgets.trigger<Msg>().hover_card("about").attach(mut v, "button", s.floats)
// Directly inside window_root:
raikou.widgets.hover_card("about")
    .build(mut v, t, s.floats) { mut v =>
        raikou.widgets.label("The first programmer.").size(.Sm).build(mut v, "words", t)
    }
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays` and `window_root`. Draw it after the page, and open it with `trigger().hover_card(name)`.

## Made with

- `hover_card(name: str) -> HoverCard`: `name` is the one its trigger opens.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: f32` | `260.0` | Width in points. |
| `side` | `side: Side` | `.Bottom` | The side it opens on, unless there is more room on the other. |
| `align` | `align: Align` | `.Center` | Where it lines up. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `gap` | `size: ControlSize` | `.Xs` | Space between the things in it. |
| `expected_height` | `height: f32` | `200.0` | Roughly how tall the content is. It decides when to open on the other side. |
| `arrow` | nothing | off | Adds an arrow, with the same limit as a Popover's. |

## Drawing it

- `build(mut v: ui.View<M>, t: Theme, o: Overlays<M>, body: |mut ui.View<M>| -> ())`: Draws nothing while closed.

## Screen readers

A panel holding whatever is in it.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
