# AppShell

The frame of a whole app, with a header across the top, a rail down the left and the main area in the rest.

**Source:** `crates/raikou-widgets/app_shell.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.box().height(.Fixed(260.0)).build(mut v, "window") { mut v =>
    raikou.widgets.app_shell()
        .rail(120.0)
        .pad(.Md)
        .build(mut v, "shell", t) { mut v, part =>
            let name = match part { .Header => "Header", .Rail => "Rail", .Main => "Main" }
            raikou.widgets.label(name).build(mut v, "name", t)
        }
}
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `app_shell() -> AppShell`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `header` | `height: f32` | `60.0` | Height of the header, in points. Zero leaves it out. |
| `rail` | `width: f32` | `responsive(300.0)` | Width of the rail, in points. Zero leaves it out. |
| `rail_above` | `size: ControlSize, width: f32` | none | The rail's width when the window is at least as wide as a breakpoint: 576, 768, 992, 1200 or 1408 points. `.rail(0.0).rail_above(.Sm, 240.0)` shows it only where there is room. |
| `pad` | `size: ControlSize` | `16.0` | Space inside the main area. Starts at `Md`. |
| `border` | `border: bool` | on | Whether there are lines between the parts. |
| `has_rail` | `window: f32` | – | Whether the rail shows in a window this wide. If not, the app may want a button that opens a Drawer. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>, ShellPart| -> ())`: Fills its parent. `body` is called for each part that shows, to draw what is in it. The header is a row, and the other two are columns. Whatever is too long is cut off, so use a ScrollArea.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
