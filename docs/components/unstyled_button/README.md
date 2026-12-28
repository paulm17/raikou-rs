# UnstyledButton

Makes any content clickable, and draws nothing of its own but the focus ring.

**Source:** `crates/raikou-widgets/unstyled_button.blood` · **Standalone:** uses no other widget files, used by 1

## Example

```blood
raikou.widgets.unstyled_button<Msg>()
    .radius(.Md)
    .on_click(.Clicked)
    .build(mut v, "plain", t) { mut v => raikou.widgets.badge("Click me").size(.Xl).build(mut v, "badge", t) }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `unstyled_button() -> UnstyledButton<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: Length` | `.Hug` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |
| `radius` | `size: ControlSize` | none | Corners of the focus ring. `.None` uses the theme's radius. |
| `disabled` | `disabled: bool` | off | Ignores clicks. It looks the same, so dim the content yourself. |
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: Text in `body` becomes the button's spoken name.

## Screen readers

A button, named by the text inside it.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
