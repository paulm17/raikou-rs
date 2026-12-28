# Tabs

Titles that switch between panels. The app draws the open panel itself.

**Source:** `crates/raikou-widgets/tabs.blood` · **Knitted:** uses 2 other widget files, used by 1

## Example

```blood
let items: Vec<raikou.widgets.Tab> = [
    raikou.widgets.tab("Gallery").icon("photo")
    raikou.widgets.tab("Messages").icon("bubble.left")
    raikou.widgets.tab("Settings").icon("gearshape")
]
raikou.widgets.tabs(move items, s.active)
    .build(mut v, "tabs", t) { active, id => .Show { active, id } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app draws the open panel, and passes the id it is sent to `raikou.widgets.move_focus`.

## Made with

- `tab(label: str) -> Tab`
- `tabs(move items: Vec<Tab>, active: u64) -> Tabs`
- `move_focus(id: ui.Id, mut cmds: ui.Cmds<M>)`: Moves the keyboard to `id`, or leaves it alone if `id` is none. Call it with the id that Tabs and Accordion send, so that their arrow keys work.

## Options of Tab

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `icon` | `symbol: str` | none | An SF Symbol before the label. |
| `right_icon` | `symbol: str` | none | An SF Symbol after the label. |
| `badge` | `badge: Badge` | none | A Badge after the label, such as a count. Screen readers say it after the label. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Options of Tabs

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `variant` | `variant: TabsVariant` | `.Default` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `vertical` | nothing | off | One above the other. Put the panel beside them in a horizontal Stack. |
| `grow` | nothing | off | Shares the whole width between the tabs. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |u64, ui.Id| -> M)`: `on_change` is given the index of the tab to open, and an id for `move_focus`.

## Screen readers

A button for each tab, selected or not.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
