# MenuBar

A row of titles that each open a menu, as at the top of a desktop app.

**Source:** `crates/raikou-widgets/menu_bar.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.menu_bar<Msg>()
    .menu("File", [raikou.widgets.menu_item<Msg>("New").shortcut("⌘N").on_click(.Save)])
    .menu("Edit", [raikou.widgets.menu_item<Msg>("Undo").shortcut("⌘Z").on_click(.Save)])
    .build(mut v, "menus", t, s.over)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- `Overlays` and `window_root`.

## Made with

- `menu_bar() -> MenuBar<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `menu` | `title: str, items: Vec<MenuItem<M>>` | none | Adds a menu after the others. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, o: Overlays<M>)`: Every title gets a Tab stop. Enter, Space or Down opens its menu; then Left and Right, or moving the pointer, switch to the others.

## Screen readers

A button for each title, and for each row of its menu.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
