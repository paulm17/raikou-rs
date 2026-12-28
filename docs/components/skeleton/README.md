# Skeleton

A grey shape that stands in for something still loading.

It pulses, which keeps the window drawing, so show it only while something is loading.

**Source:** `crates/raikou-widgets/skeleton.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.skeleton()
    .width(.Fixed(240.0))
    .height(20.0)
    .build_content(mut v, "skeleton", t) { mut v => raikou.widgets.label("Loaded").build(mut v, "words", t) }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `skeleton() -> Skeleton`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: f32` | `16.0` | Height in points. Starts at 16, about a line of text. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `circle` | nothing | off | A circle as wide as it is tall. Ignores `width` and `radius`. |
| `visible` | `visible: bool` | on | Whether to show the shape. If not, `build` draws nothing and `build_content` draws the content. |
| `animate` | `animate: bool` | on | Whether it pulses. With reduced motion it never does. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_content(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: Shows `body` once `visible` is false. The shape keeps its own size, not the content's, because `ui` can't measure content without drawing it.

## Screen readers

Skipped.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
