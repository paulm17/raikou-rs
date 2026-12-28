# ActionIcon

A square button that shows only an icon. An ActionIconGroup joins several together.

**Source:** `crates/raikou-widgets/action_icon.blood` · **Knitted:** uses 2 other widget files, used by 5

## Example

```blood
raikou.widgets.action_icon<Msg>("heart.fill", "Like")
    .on_click(.Clicked)
    .build(mut v, "like", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `action_icon(symbol: str, label: str) -> ActionIcon<M>`: `symbol` is an SF Symbol. `label` names the action for screen readers, such as "Delete".

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `variant` | `variant: Variant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | Sets the width, height and icon size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `loading` | `loading: bool` | off | Swaps the icon for a loading indicator and ignores clicks. |
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A button, named by its required label.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
