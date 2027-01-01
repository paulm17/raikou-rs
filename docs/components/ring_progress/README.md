# RingProgress

One or more amounts as parts of a ring, with room for words or an icon in the middle.

**Source:** `crates/raikou-widgets/ring_progress.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
let sections: Vec<raikou.widgets.RingSection> = [
    raikou.widgets.ring_section(40.0, .Blue).label("Documents")
    raikou.widgets.ring_section(20.0, .Orange).label("Apps")
]
raikou.widgets.ring_progress("Storage", move sections)
    .build_with(mut v, "ring", t) { mut v =>
        raikou.widgets.label("Used").truncate().build(mut v, "label", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `ring_section(value: f32, hue: Hue) -> RingSection`
- `ring_progress(label: str, move sections: Vec<RingSection>) -> RingProgress`

## Options of RingSection

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `words: str` | none | What this part is, such as "Photos". Only screen readers say it. |
| `tooltip` | `words: str` | none | Shown while the pointer is on this part. The ring must be drawn with `build_tips`. |

## Options of RingProgress

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `pt: f32` | `120.0` | Width and height in points. |
| `thickness` | `pt: f32` | `12.0` | Width of the line in points, up to a quarter of the ring. |
| `round_ends` | nothing | off | Rounds the two ends of the filled part. |
| `gap` | `degrees: f32` | `0.0` | Leaves this many degrees empty between the sections. |
| `animate` | nothing | off | Moves to new values instead of jumping there. |

## Drawing it

- `RingProgress.build(mut v: ui.View<M>, key: str, t: Theme)`
- `RingProgress.build_with(mut v: ui.View<M>, key: str, t: Theme, middle: |mut ui.View<M>| -> ())`: `middle` draws what goes inside the ring, centred.
- `RingProgress.build_tips(mut v: ui.View<M>, key: str, t: Theme, floats: Overlays<M>, middle: |mut ui.View<M>| -> ())`: The same, with the tooltips of its sections. `floats` is the app's `Overlays`.

## Screen readers

A picture with its label and each section's.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
