# Portal

Draws its content over the whole window, outside the page's layout and scroll areas.

Call it directly inside `window_root`, after the page. Later ones are drawn over earlier ones.

**Source:** `crates/raikou-widgets/portal.blood` · **Standalone:** uses no other widget files, used by 1

## Example

```blood
raikou.widgets.window_root(mut v) { mut v =>
    draw_page(s, mut v, t)
    raikou.widgets.portal().build(mut v, "notes") { mut v => draw_notes(s, mut v, t) }
    s.over.build(mut v, t)
}
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Call it directly inside `window_root`, after the page and before `Overlays.build`.

## Made with

- `portal() -> Portal`

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`: The page can still be used wherever `body` draws nothing.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
