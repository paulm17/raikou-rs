# Flex

A Stack whose direction is an option, with Mantine's defaults: a row without gaps.

**Source:** `crates/raikou-widgets/flex.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.flex()
    .gap(.Md)
    .build(mut v, "flex") { mut v =>
        raikou.widgets.button<Msg>("One").build(mut v, "1", t)
        raikou.widgets.button<Msg>("Two").size(.Lg).build(mut v, "2", t)
        raikou.widgets.button<Msg>("Three").build(mut v, "3", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `flex() -> Flex`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `direction` | `direction: Direction` | `.Row` | In a row or a column. |
| `gap` | `size: ControlSize` | none | Space between children. None unless set. |
| `align` | `align: ui.Align` | `.Start` | Where children sit across the direction. To stretch one, give it `.Fill` instead. |
| `justify` | `justify: ui.Justify` | `.Start` | Where children sit along the direction when there is room to spare. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
