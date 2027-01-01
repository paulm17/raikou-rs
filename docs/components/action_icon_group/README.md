# ActionIconGroup

ActionIcons joined into one bar, rounded only at its ends.

**Source:** `crates/raikou-widgets/action_icon_group.blood` · **Knitted:** uses 2 other widget files, used by none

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
| `text_before` | `index: u64, words: str` | none | Words before the icon at this index, such as a count. The number of icons puts them at the end. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`: Each icon's key is its index.

## Screen readers

A row of separate buttons, each with its own name.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
