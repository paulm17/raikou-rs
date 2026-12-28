# ThemeIcon

An icon on a coloured square. It isn't clickable; for that use ActionIcon.

**Source:** `crates/raikou-widgets/theme_icon.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.theme_icon("star.fill")
    .radius(.Md)
    .build(mut v, "icon", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `theme_icon(symbol: str) -> ThemeIcon`: `symbol` is an SF Symbol.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `variant` | `variant: Variant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | The same sizes as an ActionIcon. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `label` | `label: str` | none | What a screen reader says. Empty means the icon is decoration and is skipped. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A picture with its label, or skipped without one.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
