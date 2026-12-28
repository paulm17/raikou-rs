# Popover

A panel with your own content, beside the control that opened it.

Open it with `trigger().opens(name)`, and draw it inside `window_root`, after the page.

**Source:** `crates/raikou-widgets/popover.blood` · **Knitted:** uses 2 other widget files, used by 1

## Example

```blood
raikou.widgets.button<Msg>("Open popover").build(mut v, "button", t)
raikou.widgets.trigger<Msg>().opens("about").attach(mut v, "button", s.floats)
// Directly inside window_root:
raikou.widgets.popover("about")
    .build(mut v, t, s.floats) { mut v =>
        raikou.widgets.label("This opens beside its button.").size(.Sm).build(mut v, "words", t)
    }
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays` and `window_root`. Draw it after the page, and open it with a [trigger](../trigger/README.md).

## Made with

- `popover(name: str) -> Popover`: `name` is the one its trigger opens.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: f32` | `260.0` | Width in points. |
| `side` | `side: Side` | `.Bottom` | The side it opens on, unless there is more room on the other. |
| `align` | `align: Align` | `.Center` | Where it lines up. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `gap` | `size: ControlSize` | `.Xs` | Space between the things in it. |
| `expected_height` | `height: f32` | `200.0` | Roughly how tall the content is. It decides when to open on the other side. |
| `arrow` | nothing | off | Adds an arrow that points at the control. A panel to the left or right of its control must be at least `expected_height` tall, or the arrow may miss it. |

## Drawing it

- `build(mut v: ui.View<M>, t: Theme, o: Overlays<M>, body: |mut ui.View<M>| -> ())`: Draws nothing while closed.

## Screen readers

A panel holding whatever is in it.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
