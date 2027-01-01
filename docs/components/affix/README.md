# Affix

Keeps its content in one place in the window while the page scrolls, such as a button to go back to the top.

Call it directly inside `window_root`, after the page.

**Source:** `crates/raikou-widgets/affix.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.window_root(mut v) { mut v =>
    draw_page(s, mut v, t)
    raikou.widgets.affix().bottom(20.0).right(20.0).build(mut v, "up") { mut v =>
        raikou.widgets.button<Msg>("Back to top").on_click(.Top).build(mut v, "button", t)
    }
}
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Call it directly inside `window_root`, after the page.

## Made with

- `affix() -> Affix`: Sits in the bottom right corner until told otherwise.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `top` | `pt: f32` | free | Points from the top edge. |
| `left` | `pt: f32` | free | Points from the left edge. With `right` as well, the content gets all the width between them. |
| `bottom` | `pt: f32` | free | Points from the bottom edge. With `top` as well, the content gets all the height between them. |
| `right` | `pt: f32` | free | Points from the right edge. |
| `within_portal` | `within: bool` | on | `false` keeps it inside the `v.stack` it is drawn in, instead of over the window. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`

## Screen readers

Nothing of its own; what is inside speaks for itself.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
