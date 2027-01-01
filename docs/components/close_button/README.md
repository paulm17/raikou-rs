# CloseButton

An ActionIcon with a cross, for closing panels and clearing fields.

**Source:** `crates/raikou-widgets/close_button.blood` · **Knitted:** uses 1 other widget file, used by 1

## Example

```blood
raikou.widgets.close_button<Msg>()
    .label("Close settings")
    .radius(.Md)
    .on_click(.Clicked)
    .build(mut v, "close", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `close_button() -> CloseButton<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `label: str` | `"Close"` | Says what it closes, such as "Close settings". Only screen readers show it. |
| `icon` | `symbol: str` | `"xmark"` | An SF Symbol in place of the cross. |
| `size` | `size: ControlSize` | `.Md` | The same sizes as an ActionIcon. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A button called "Close", or what `label` says.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
