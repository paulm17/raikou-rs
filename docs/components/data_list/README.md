# DataList

Names and their values, such as the details of an order.

**Source:** `crates/raikou-widgets/data_list.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.data_list(["Order", "Status"])
    .lines()
    .build(mut v, "order", t, ["#1234", "Sent"])
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `data_list(names: [str]) -> DataList`

`build_content` draws anything as a value, such as a Badge.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `.Sm` | The size of the text. |
| `gap` | `size: ControlSize` | `.Sm` | Space between the items. Starts at `Sm`. |
| `vertical` | nothing | off | Puts each value under its name instead of beside it. |
| `lines` | nothing | off | Draws a line between the items. |
| `name_width` | `pt: f32` | `120.0` | Width in points that the names get beside their values. A longer name wraps. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, values: [str])`: `values` go with the names, in the same order.
- `build_content(mut v: ui.View<M>, key: str, t: Theme, value: |mut ui.View<M>, u64| -> ())`: `value` draws what goes with the name at the given index, such as a Badge.

## Screen readers

The name and then the value, as plain text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
