# Breadcrumbs

The pages above this one, as links in a line.

**Source:** `crates/raikou-widgets/breadcrumbs.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
let trail: Vec<raikou.widgets.Crumb<Msg>> = [
    raikou.widgets.crumb<Msg>("Home").on_click(.Open { page: 0 })
    raikou.widgets.crumb<Msg>("Library").on_click(.Open { page: 1 })
    raikou.widgets.crumb<Msg>("Breadcrumbs")
]
raikou.widgets.breadcrumbs<Msg>(move trail)
    .build(mut v, "trail", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `crumb(text: str) -> Crumb<M>`: Without `on_click` it is plain text, as the page the user is on should be.
- `breadcrumbs(move crumbs: Vec<Crumb<M>>) -> Breadcrumbs<M>`

## Options of Crumb

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Options of Breadcrumbs

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `separator` | `text: str` | `"/"` | The text between crumbs. Starts as a slash. |
| `separator_icon` | `symbol: str` | none | An SF Symbol between crumbs, in place of text. |
| `color` | `hue: Hue` | `.Primary` | The colour of the links. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `gap` | `size: ControlSize` | `10.0` | Space on each side of a separator. Starts at `Xs`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Links, read as buttons, and plain text for the current page.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
