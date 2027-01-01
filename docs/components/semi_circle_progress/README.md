# SemiCircleProgress

How far something is, as half a ring, with room for words.

**Source:** `crates/raikou-widgets/semi_circle_progress.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.semi_circle_progress("Storage", 40.0)
    .animate()
    .build_with(mut v, "storage", t) { mut v => raikou.widgets.label("40%").build(mut v, "text", t) }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `semi_circle_progress(label: str, value: f32) -> SemiCircleProgress`: `value` is from 0 to 100. `label` says what it measures, such as "Storage".

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `pt: f32` | `200.0` | Width in points. It is half as tall. |
| `thickness` | `pt: f32` | `12.0` | Width of the line in points. |
| `down` | nothing | off | Turns it upside down, like a bowl. |
| `from_right` | nothing | off | Fills it from the right. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `track` | `color: ui.Color` | a faint grey | The colour of the part that isn't filled. |
| `label_place` | `place: SemiLabelPlace` | `.Bottom` | Where `build_with` puts its words. |
| `animate` | nothing | off | Moves to a new value instead of jumping there. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_with(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: `body` draws the words inside the half ring.

## Screen readers

An image with its label and the percentage.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
