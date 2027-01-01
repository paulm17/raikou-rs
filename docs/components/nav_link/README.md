# NavLink

A link in a sidebar, with an icon, a description, and links inside it.

The app keeps which link is active and which are open. For links inside a link use `build_with`.

**Source:** `crates/raikou-widgets/nav_link.blood` · **Knitted:** uses 3 other widget files, used by none

## Example

```blood
raikou.widgets.nav_link<Msg>("Settings")
    .left_icon("gearshape")
    .active(true)
    .open(s.open)
    .on_click(.Toggle)
    .build_with(mut v, "settings", t) { mut v =>
        raikou.widgets.nav_link<Msg>("Security").on_click(.Clicked).build(mut v, "security", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps which link is active and which are open.

## Made with

- `nav_link(label: str) -> NavLink<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `description` | `words: str` | none | Quieter text under the label. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the label. |
| `right_icon` | `symbol: str` | none | An SF Symbol at the far end. A link with links inside it shows an arrow after it. |
| `right_text` | `words: str` | none | Quiet text at the far end, such as a count. |
| `active` | `active: bool` | off | The user is on this page. |
| `open` | `open: bool` | no links inside it | Shows an arrow, and the links inside it while `open`. Draw those with `build_with`. |
| `variant` | `variant: Variant` | `.Light` | How the active link looks. Mantine uses `.Light`, `.Filled` and `.Subtle`. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `radius` | `size: ControlSize` | square | Rounding of the corners. |
| `indent` | `size: ControlSize` | `.Lg` | How far in the links inside it start. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_with(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: `body` draws the links inside it, and is called only while it is open.
- `build_side(mut v: ui.View<M>, key: str, t: Theme, side: |mut ui.View<M>| -> (), body: |mut ui.View<M>| -> ())`: `side` draws anything at the far end, such as a Badge. Text in it joins the link's spoken name. `body` is as in `build_with`.

## Screen readers

A button, named by its label and description, and expanded or not.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
