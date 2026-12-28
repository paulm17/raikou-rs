# Pagination

Buttons for the pages of a long list, with gaps where there are too many to show.

The app keeps the current page, counted from 1, and replaces it with the one it is sent.

**Source:** `crates/raikou-widgets/pagination.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.pagination(12, s.page)
    .radius(.Md)
    .build(mut v, "pages", t) { page => .Go { page } }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `pagination(total: u64, page: u64) -> Pagination`: `total` is the number of pages, and `page` the current one, counted from 1.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `siblings` | `count: u64` | `1` | How many pages to show on each side of the current one. |
| `boundaries` | `count: u64` | `1` | How many pages to show at each end. |
| `color` | `hue: Hue` | `.Primary` | Colours the current page. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `arrows` | `arrows: bool` | on | Whether there are buttons for the previous and next page. |
| `numbers` | `numbers: bool` | on | Whether there are buttons for the pages themselves. Without them, only previous and next are left. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |u64| -> M)`: `on_change` is given the page to go to.

## Screen readers

A button for each page, and for previous and next.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
