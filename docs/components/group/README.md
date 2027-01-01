# Group

Children side by side, centred on one line.

`ui` rows can't wrap. `build_wrapped` splits the children into rows itself, so it must be told how wide everything is.

**Source:** `crates/raikou-widgets/group.blood` · **Knitted:** uses 1 other widget file, used by 4

## Example

```blood
let widths: [f32; 4] = [100.0, 120.0, 100.0, 150.0]
raikou.widgets.group()
    .gap(.Md)
    .build_wrapped(mut v, "group", 320.0, widths) { mut v, i =>
        raikou.widgets.button<Msg>("Button ${i + 1}").width(.Fixed(widths[i])).build(mut v, "$i", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `group() -> Group`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `gap` | `size: ControlSize` | `16.0` | Space between children. Starts at `Md`. |
| `align` | `align: ui.Align` | `.Center` | Where it lines up. |
| `justify` | `justify: ui.Justify` | `.Start` | Where children sit along the line when there is room to spare. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `grow` | nothing | off | Shares the line out equally between the children. Needs `build_each` or `build_wrapped`, and children with a `.Fill` width. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`
- `build_wrapped(mut v: ui.View<M>, key: str, available: f32, widths: [f32], child: |mut ui.View<M>, u64| -> ())`: Like `build_each`, but starts a new line whenever the next child doesn't fit. `available` is the width the group has, and `widths` the width of each child, in points. `child` draws the one with the given index, which must not be wider than it said.
- `build_each(mut v: ui.View<M>, key: str, count: u64, child: |mut ui.View<M>, u64| -> ())`: Draws `count` children. `child` draws the one with the given index.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
