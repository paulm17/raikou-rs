# Trigger

Makes a control show a tooltip or HoverCard, or open a popover, modal, menu or context menu.

Attach it straight after building the control:

    button<Msg>("Filters").build(mut v, "filters", t)
    trigger<Msg>().opens("filters").tooltip("Narrow the list").attach(mut v, "filters", s.overlays)

**Source:** `crates/raikou-widgets/trigger.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.button<Msg>("Filters").build(mut v, "filters", t)
raikou.widgets.trigger<Msg>().opens("filters").tooltip("Narrow the list").attach(mut v, "filters", s.over)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- `Overlays` and `window_root`.

## Made with

- `trigger() -> Trigger<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `opens` | `name: str` | none | Opens the popover or modal with this name. |
| `opens_spotlight` | `name: str` | none | Opens the Spotlight with this name. |
| `menu` | `items: Vec<MenuItem<M>>` | none | Opens a menu under the control. |
| `context_menu` | `items: Vec<MenuItem<M>>` | none | Opens a menu at the pointer on a right click, or with Shift and F10. It can also be attached to a container, which then becomes a Tab stop. |
| `tooltip` | `text: str` | none | A short text shown while the pointer or the keyboard is on the control. |
| `tooltip_side` | `side: Side` | `.Top` | The side it shows on. |
| `hover_card` | `name: str` | none | Shows the HoverCard with this name while the pointer or the keyboard is on the control, in place of any tooltip. |
| `hover_delay` | `open: u64, close: u64` | `0` | Milliseconds before the HoverCard opens, and before it closes. Starts as 0 and 150. The second gives the pointer time to cross from the control to the card. |

## Drawing it

- `attach(mut v: ui.View<M>, key: str, o: Overlays<M>)`: `key` is the key the control was just built with. Skip this for a disabled control.

## Screen readers

It gives its control nothing but what it opens.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
