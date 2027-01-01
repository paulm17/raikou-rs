# Toggle

A small square button that stays pressed, such as the one for bold text.

**Source:** `crates/raikou-widgets/toggle.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.toggle<Msg>("Bold", s.bold)
    .icon("bold")
    .on_change { on => .Bold { on } }
    .build(mut v, "bold", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `toggle(label: str, active: bool) -> Toggle<M>`: `label` names it, such as "Bold". It is drawn if there is no icon.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `icon` | `symbol: str` | none | An SF Symbol to draw instead of the label. |
| `variant` | `variant: Variant` | `.Filled` | The look while it is on. |
| `color` | `hue: Hue` | `.Primary` | The colour while it is on. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `auto_width` | nothing | off | As wide as what is in it, instead of square. Use it for words. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|bool\| -> M` | nothing happens | `message` is given the new state and returns what to send. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_content(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>, move ui.Color| -> ())`: `body` is drawn after the icon or the label, in the colour it is given.

## Screen readers

A switch with its label, on or off.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
