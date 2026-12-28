# Modal

A dialog over a dimmed window. Nothing behind it can be used until it closes.

Open it with `trigger().opens(name)`, and draw it inside `window_root`, after the page.

**Source:** `crates/raikou-widgets/modal.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.button<Msg>("Open modal").build(mut v, "button", t)
raikou.widgets.trigger<Msg>().opens("welcome").attach(mut v, "button", s.floats)
// Directly inside window_root:
raikou.widgets.modal("welcome")
    .title("Introduction")
    .build(mut v, t, s.floats) { mut v =>
        raikou.widgets.label("A modal covers the window until it is closed.").size(.Sm).build(mut v, "words", t)
    }
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays` and `window_root`. Draw it after the page.

## Made with

- `modal(name: str) -> Modal`: `name` is the one its trigger opens.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `title` | `title: str` | none | The title. |
| `size` | `size: ControlSize` | `.Md` | Sets the width, from 320 to 780 points. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `gap` | `size: ControlSize` | `.Md` | Space between the things in it. |
| `centered` | nothing | off | In the middle of the window instead of near the top. |

## Drawing it

- `build(mut v: ui.View<M>, t: Theme, o: Overlays<M>, body: |mut ui.View<M>| -> ())`: Draws nothing while closed.

## Screen readers

A dialog with its title.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
