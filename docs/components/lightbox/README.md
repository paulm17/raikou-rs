# Lightbox

Pictures over the whole window, one at a time.

Draw it inside `window_root`, after the page. It opens by name like a Modal, and its slides are a `SlideState` with the same name, as for a Carousel:

```blood
raikou.widgets.lightbox("photos", [
    raikou.widgets.lightbox_picture(s.beach, ui.Size { w: 1200.0, h: 800.0 }).label("A beach").caption("Last summer")
]).zoom(true).build(mut v, t, s.photos, s.over)

.OpenPhoto { index } => {
    s.photos.go_to(index)
    s.over.open("photos", mut cmds)
}
```

The app uploads the pictures first, as for Image.

**Source:** `crates/raikou-widgets/lightbox.blood` · **Knitted:** uses 4 other widget files, used by none

## Example

```blood
raikou.widgets.button<Msg>("Show the pictures").build(mut v, "button", t)
raikou.widgets.trigger<Msg>().opens("photos").attach(mut v, "button", s.floats)
// Directly inside window_root. Each is a raikou.widgets.lightbox_picture(id, size):
raikou.widgets.lightbox<Msg>("photos", pictures(s.picture))
    .thumbnails(true)
    .zoom(true)
    .on_fullscreen(.Fullscreen)
    .on_download(.Download)
    .build(mut v, t, s.photos, s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays`, `window_root`, and a `SlideState` with the same name. The message implements `OverlayMsg` and `SlideMsg`. The app uploads the pictures first.

## Made with

- `lightbox_picture(id: ui.ImageId, size: ui.Size) -> LightboxSlide`: `size` is the uploaded picture's own size. It is drawn smaller if it must be, but never larger.
- `lightbox_custom() -> LightboxSlide`: A slide that `Lightbox.build_custom` draws.
- `lightbox(name: str, move slides: Vec<LightboxSlide>) -> Lightbox<M>`: `name` is the one its trigger opens.

## Options of LightboxSlide

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `words: str` | none | What a screen reader says for the picture. |
| `caption` | `words: str` | none | One line under the slide. |
| `thumbnail` | `id: ui.ImageId, size: ui.Size` | none | A smaller picture for the row of thumbnails. |

## Options of Lightbox

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `thumbnails` | `on: bool` | off | A row of small pictures at the bottom, with a button and the T key to hide it. |
| `zoom` | `on: bool` | off | Lets the user enlarge a picture with a double-click, the wheel, a button or the Z key, and then drag it about. |
| `max_zoom` | `times: f32` | `3.0` | The most times its size a picture is enlarged. |
| `on_fullscreen` | `message: M` | none | Adds a button, and the F key, that send this. The app answers with `cmds.fullscreen()`. |
| `on_download` | `message: M` | none | Adds a button that sends this. Nothing here can save the file: the app must. |

## Drawing it

- `Lightbox.build(mut v: ui.View<M>, t: Theme, s: SlideState, o: Overlays<M>)`: Draws nothing while closed.
- `Lightbox.build_custom(mut v: ui.View<M>, t: Theme, s: SlideState, o: Overlays<M>, body: |move Slide, mut ui.View<M>| -> ())`: Like `build`. `body` draws each slide made with `lightbox_custom`, in the whole of its place.

## Screen readers

A dialog. Each picture's label, and "Slide 2 of 5" each time it moves.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
