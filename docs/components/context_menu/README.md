# ContextMenu

A [menu](../menu_item/README.md) that opens at the pointer on a right click, or with Shift+F10. It is made with a [Trigger](../trigger/README.md).

**Source:** `crates/raikou-widgets/trigger.blood` · **Part of:** [Trigger](../trigger/README.md)

## Example

```blood
raikou.widgets.paper().pad(.Xl).border().build(mut v, "area", t) { mut v =>
    raikou.widgets.label("Right-click here").build(mut v, "words", t)
}
raikou.widgets.trigger<Msg>()
    .context_menu([
        raikou.widgets.menu_item<Msg>("Rename").icon("pencil").on_click(.Picked)
        raikou.widgets.menu_item<Msg>("Duplicate").icon("doc.on.doc").on_click(.Picked)
        raikou.widgets.menu_item<Msg>("Share").on_click(.Picked)
        raikou.widgets.menu_item<Msg>("Archive").icon("archivebox").on_click(.Picked)
        raikou.widgets.menu_divider<Msg>()
        raikou.widgets.menu_item<Msg>("Delete").icon("trash").danger().on_click(.Picked)
    ])
    .attach(mut v, "area", s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays` and `window_root`.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `context_menu` | `items: Vec<MenuItem<M>>` | none | Opens a menu at the pointer on a right click, or with Shift and F10. It can also be attached to a container, which then becomes a Tab stop. |

## Screen readers

A button for each row.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
