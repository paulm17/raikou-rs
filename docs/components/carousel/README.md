# Carousel

Slides seen one at a time or a few together, moved by dragging, swiping on a trackpad, its buttons, its dots or the arrow keys.

The app keeps a `SlideState`, as `slide_track.blood` shows, and draws each slide in the block. A button in a slide takes its message from `slide.on_click`, so that a drag can start on it:

```blood
raikou.widgets.carousel(3, 480.0, 240.0).indicators(true).build(mut v, t, s.photos) { move slide, mut v =>
    raikou.widgets.button<Msg>("Open").build(mut v, "open", t)
    slide.on_click(mut v, Msg.Open { index: slide.index })
}
```

Slides out of sight aren't drawn.

**Source:** `crates/raikou-widgets/carousel.blood` · **Knitted:** uses 2 other widget files, used by 1

## Example

```blood
raikou.widgets.carousel(6, 420.0, 220.0)
    .slide_size(0.6)
    .gap(.Md)
    .indicators(true)
    .build(mut v, t, s.slides) { move slide, mut v =>
    draw_slide(slide.index, mut v, t)
}
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps a `SlideState`, and its message implements `SlideMsg`.

## Made with

- `carousel(count: u64, width: f32, height: f32) -> Carousel`: `width` and `height` are in points, because `ui` can't tell a component how much room it has.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `slide_size` | `share: f32` | `1.0` | The share of the carousel each slide takes. A half shows two at a time, gap included. |
| `slide_points` | `pt: f32` | none | Length of each slide in points, along the way they move. |
| `gap` | `size: ControlSize` | none | Space between. |
| `align` | `align: SlideAlign` | `.Center` | Where a slide smaller than the carousel stops. The first and last never leave a gap at the ends. |
| `per_move` | `slides: u64` | `1` | How many slides one move passes. |
| `vertical` | nothing | off | Slides move up and down. |
| `controls` | `shown: bool` | on | Whether to draw the previous and next buttons. |
| `control_size` | `pt: f32` | `26.0` | Width and height of the previous and next buttons in points. |
| `controls_offset` | `size: ControlSize` | `.Sm` | Room between those buttons and the edge. |
| `indicators` | `shown: bool` | off | Whether to draw a dot for each place it can stop. |

## Drawing it

- `build(mut v: ui.View<M>, t: Theme, s: SlideState, body: |move Slide, mut ui.View<M>| -> ())`: Draws it under the state's name. `body` draws one slide, which is as large as the slide's place.

## Screen readers

Its slides, and "Slide 2 of 5" each time it moves.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
