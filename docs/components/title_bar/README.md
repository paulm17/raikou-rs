# TitleBar

The bar along the top of a window, behind its close, minimise and zoom buttons.

`ui` windows draw no bar of their own: the buttons float over whatever the app puts there. Draw this first in the window, across its whole width, and everything else under it. The Mac handles dragging and double clicks, so don't put controls on it.

**Source:** `crates/raikou-widgets/title_bar.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.title_bar("Notes").build(mut v, "bar", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `title_bar(title: str) -> TitleBar`

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`: `raikou.style.TITLE_BAR_H` points tall.

## Screen readers

Skipped. The window's own title is read instead.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
