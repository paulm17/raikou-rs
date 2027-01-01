# Overlay

A layer of colour over whatever it is drawn on top of.

It covers the `v.stack` it is drawn in, or the whole window when drawn directly inside `window_root`. Draw it after what it covers.

**Source:** `crates/raikou-widgets/overlay.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
v.stack("picture", ui.Box { w: .Fixed(240.0), h: .Fixed(140.0) }) { mut v =>
    raikou.widgets.label("Under it").build(mut v, "under", t)
    raikou.widgets.overlay().opacity(0.4).center().build_with(mut v, "cover") { mut v =>
        raikou.widgets.button<Msg>("On top").on_click(.Pressed).build(mut v, "on top", t)
    }
}
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Draw it last inside a `v.stack`, or directly inside `window_root` to cover the window.

## Made with

- `overlay() -> Overlay`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `color: ui.Color` | black | The colour. |
| `opacity` | `amount: f32` | `0.6` | How much of the colour shows, from 0 to 1. Starts at 0.6. |
| `gradient` | `from: ui.Color, to: ui.Color, vertical: bool` | none | Fades from one colour to another, downwards if `vertical`. The colour and opacity are then ignored. |
| `blur` | `amount: f32` | `0.0` | Blurs what lies under it, from 0 to 1. Only on a Mac. |
| `radius` | `size: ControlSize` | `0.0` | Rounding of the corners, to match what it covers. |
| `center` | nothing | off | Puts its content in the middle. |
| `click_through` | nothing | off | Lets the mouse and keyboard reach what lies under it. |

## Drawing it

- `build(mut v: ui.View<M>, key: str)`
- `build_with(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`: `body` is drawn on top of the colour.

## Screen readers

Nothing of its own. Unless `click_through` is set, what it covers can no longer be used.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
