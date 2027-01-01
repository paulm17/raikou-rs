# Dropzone

An area to drop files on from Finder. It lights up while files are over it.

It can't see the files itself. The app asks `raikou.system.file_drag` for them in its window loop. `examples/drag_drop` shows all of it.

**Source:** `crates/raikou-widgets/dropzone.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.dropzone<Msg>("photos", "Photos")
    .description("Drop files here")
    .icon("photo")
    .build(mut v, "photos", t, s.drop) { move state => .Zone { state } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Keep one `DropState` per window, and replace it with each one it is sent.
- Run its own window loop, as `examples/drag_drop/main.blood` does, and call `raikou.system.file_drag` once in each turn. It provides `raikou.system.Drops`, and lists `raikou.system` in its `package.blood` with `allow_ffi: true`.
- On `.Over` and `.Left`, set `dragging` in the `DropState`.
- On `.Dropped`, set `dragging` to false, and look at `zone` to see which Dropzone the files are for. It is `.None` if they were dropped somewhere else.

## Made with

- `dropzone(name: str, label: str) -> Dropzone<M>`: `name` is what `zone` holds while the mouse is over it.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `description` | `description: str` | none | Fainter text under the label. |
| `icon` | `symbol: str` | `"square.and.arrow.down"` | The SF Symbol above the label. |
| `height` | `height: f32` | `140.0` | Height in points. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `disabled` | `disabled: bool` | off | Files can't be dropped on it: it is never the `zone`. |
| `on_click` | `msg: M` | none | Sent when it is clicked, or Enter or Space is pressed. Use it to open the file picker, so that files can be chosen without a mouse. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, s: DropState, on_change: |move DropState| -> M)`: `on_change` is given the state to keep.

## Screen readers

With `on_click`, a button with its label and description. Without it, only the texts are read.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
