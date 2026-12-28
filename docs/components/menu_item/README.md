# Menu (MenuItem)

A row in a MenuBar, a context menu, or any other menu.

**Source:** `crates/raikou-widgets/menu_item.blood` · **Standalone:** uses no other widget files, used by 9

## Example

```blood
raikou.widgets.button<Msg>("Open menu").build(mut v, "button", t)
raikou.widgets.trigger<Msg>()
    .menu([
        raikou.widgets.menu_item<Msg>("Rename").icon("pencil").on_click(.Picked)
        raikou.widgets.menu_item<Msg>("Duplicate").icon("doc.on.doc").on_click(.Picked)
        raikou.widgets.menu_item<Msg>("Share").on_click(.Picked)
        raikou.widgets.menu_item<Msg>("Archive").icon("archivebox").on_click(.Picked)
        raikou.widgets.menu_divider<Msg>()
        raikou.widgets.menu_item<Msg>("Delete").icon("trash").danger().on_click(.Picked)
    ])
    .attach(mut v, "button", s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays` and `window_root`. Open a menu with `trigger().menu([...])`, or as part of a MenuBar.

## Made with

- `menu_item(label: str) -> MenuItem<M>`
- `menu_divider() -> MenuItem<M>`: A line between two groups of items.
- `menu_heading(label: str) -> MenuItem<M>`: Small text above a group of items.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `icon` | `symbol: str` | none | An SF Symbol before the label. |
| `shortcut` | `keys: str` | none | Text on the right, such as "⌘C". It is only shown: the app still has to listen for the keys. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `danger` | nothing | off | Draws the item in red, for something that can't be undone. |
| `on_click` | `message: M` | none | The message a click, Space or Enter sends. |
| `opens` | `name: str` | none | Opens the popover or modal with this name. |
| `submenu` | `items: Vec<MenuItem<M>>` | none | Opens another menu beside this one. |

## Drawing it

## Screen readers

A button for each row.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
