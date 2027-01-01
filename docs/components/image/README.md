# Image

A picture the app has already uploaded to its window.

**Source:** `crates/raikou-widgets/image.blood` · **Standalone:** uses no other widget files, used by 1

## Example

```blood
raikou.widgets.image(s.picture, ui.Size { w: 480.0, h: 240.0 })
    .width(240.0)
    .height(160.0)
    .radius(.Md)
    .label("A white disc on a blend of blue and pink")
    .build(mut v, "image")
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app uploads the picture to its window first, so it needs its own window loop. See `examples/gallery/main.blood`.

## Made with

- `image(id: ui.ImageId, picture: ui.Size) -> Image`: `picture` is the uploaded picture's size. Without `width` or `height` it draws at that size.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `pt: f32` | none | Width in points. The height follows the picture's proportions unless `height` is also set. |
| `height` | `pt: f32` | none | Height in points. The width follows the picture's proportions unless `width` is also set. |
| `fit` | `fit: Fit` | `.Cover` | Matters only when both `width` and `height` are set. |
| `radius` | `size: ControlSize` | `0.0` | Rounding of the corners. |
| `label` | `label: str` | none | What a screen reader says. Empty means the picture is decoration and is skipped. |
| `fallback` | `id: ui.ImageId, picture: ui.Size` | none | The picture to draw while there is none, which is when the image's own id is `ui.ImageId.none()`. `picture` is its size. |
| `area` | nothing | – | The space the image takes up. |

## Drawing it

- `build(mut v: ui.View<M>, key: str)`

## Screen readers

A picture with its label, or skipped without one. VoiceOver says "group".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
