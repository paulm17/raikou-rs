# Badge

A small label for a status or a count. It isn't clickable.

**Source:** `crates/raikou-widgets/badge.blood` · **Knitted:** uses 1 other widget file, used by 2

## Example

```blood
raikou.widgets.badge("Badge")
    .build(mut v, "badge", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `badge(label: str) -> Badge`: The label is shown in capitals, as Mantine's is.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `variant` | `variant: BadgeVariant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | Sets the height, padding and text size. |
| `radius` | `size: ControlSize` | fully round | Rounding of the corners. |
| `width` | `width: Length` | `.Hug` | Use `.Fill` for a full-width badge. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the label. |
| `right_icon` | `symbol: str` | none | An SF Symbol after the label. |
| `circle` | nothing | off | As wide as it is tall, for one or two digits. Ignores `width` and `radius`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Plain text, in capitals.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
