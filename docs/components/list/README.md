# List

Lines of text with a dot, a number or an icon before each one. For rows that can be picked use Table or Tree.

**Source:** `crates/raikou-widgets/list.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
let steps: Vec<raikou.widgets.ListItem> = [
    raikou.widgets.list_item("Clone the project")
    raikou.widgets.list_item("Install what it needs")
    raikou.widgets.list_item("The toolchain").depth(1)
    raikou.widgets.list_item("The packages").depth(1)
    raikou.widgets.list_item("Run it")
]
raikou.widgets.list(move steps)
    .build(mut v, "list", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `list_item(text: str) -> ListItem`
- `list(move items: Vec<ListItem>) -> List`

## Options of ListItem

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `icon` | `symbol: str` | none | An SF Symbol in place of the list's marker. |
| `color` | `hue: Hue` | none | The colour of this item's icon. |
| `depth` | `depth: u64` | `0` | Puts it in a list inside the item above. 0 is the outermost list, 1 the one inside it. |

## Options of List

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `ordered` | nothing | off | Numbers instead of dots. A list inside another counts from 1 again. |
| `start` | `number: u64` | `1` | The number of the first item. |
| `icon` | `symbol: str` | none | An SF Symbol in place of the dots or numbers. |
| `color` | `hue: Hue` | none | The colour of the icons. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `gap` | `size: ControlSize` | none | Space between items. Starts at none. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Plain text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
