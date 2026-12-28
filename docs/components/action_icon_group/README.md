# ActionIconGroup

ActionIcons joined into one bar, rounded only at its ends.

**Source:** `crates/raikou-widgets/action_icon_group.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
let icons: Vec<raikou.widgets.ActionIcon<Msg>> = [
    raikou.widgets.action_icon<Msg>("bold", "Bold").variant(.Default).on_click(.Clicked)
    raikou.widgets.action_icon<Msg>("italic", "Italic").variant(.Default).on_click(.Clicked)
    raikou.widgets.action_icon<Msg>("underline", "Underline").variant(.Default).on_click(.Clicked)
]
raikou.widgets.action_icon_group(icons)
    .build(mut v, "group", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `action_icon_group(move icons: Vec<ActionIcon<M>>) -> ActionIconGroup<M>`: Give the icons the same size and radius.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `vertical` | `vertical: bool` | off | Stands it up. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`: Each icon's key is its index.

## Screen readers

A row of separate buttons, each with its own name.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
