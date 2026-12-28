# Drawer

A panel along one side of the window, over the rest of it. Nothing behind it can be used until it closes.

Open it with `trigger().opens(name)`, and draw it inside `window_root`, after the page.

**Source:** `crates/raikou-widgets/drawer.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.button<Msg>("Open drawer").build(mut v, "button", t)
raikou.widgets.trigger<Msg>().opens("settings").attach(mut v, "button", s.floats)
// Directly inside window_root:
raikou.widgets.drawer("settings")
    .title("Settings")
    .build(mut v, t, s.floats) { mut v =>
        raikou.widgets.label("A drawer covers one side of the window.").size(.Sm).build(mut v, "words", t)
    }
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays` and `window_root`. Draw it after the page.

## Made with

- `drawer(name: str) -> Drawer`: `name` is the one its trigger opens.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `title` | `title: str` | none | The title. |
| `side` | `side: Side` | `.Left` | The side of the window it is on. Starts at the left. |
| `size` | `size: ControlSize` | `.Md` | Sets the width, from 320 to 780 points, or the height of one at the top or bottom. It never grows past the window. |
| `gap` | `size: ControlSize` | `.Md` | Space between the things in it. |

## Drawing it

- `build(mut v: ui.View<M>, t: Theme, o: Overlays<M>, body: |mut ui.View<M>| -> ())`: Draws nothing while closed. Put a ScrollArea in it if the content may be longer than the window.

## Screen readers

A dialog with its title.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
