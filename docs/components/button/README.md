# Button

Sends a message when clicked, or when Space or Enter is pressed while it has focus.

**Source:** `crates/raikou-widgets/button.blood` · **Knitted:** uses 2 other widget files, used by 1

## Example

```blood
raikou.widgets.button<Msg>("Button")
    .on_click(.Clicked)
    .build(mut v, "button", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `button(label: str) -> Button<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `variant` | `variant: Variant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Sm` | Sets the height, padding and text size. |
| `compact` | `compact: bool` | off | Shorter and narrower at the same text size, to fit beside text. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Hug` | Use `.Fill` for a full-width button. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the label. |
| `right_icon` | `symbol: str` | none | An SF Symbol after the label. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `loading` | `loading: bool` | off | Swaps the label for a loading indicator and ignores clicks. The width doesn't change. |
| `default_action` | nothing | off | Enter anywhere in the window presses this button. |
| `cancel_action` | nothing | off | Escape anywhere in the window presses this button. |
| `on_click` | `msg: M` | none | The message a click, Space or Enter sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_content(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>, move ui.Color| -> ())`: Like `build`, with your own content in place of the label and icons. The block's second argument is the colour to draw in. Text in the block becomes the button's spoken name.

## Screen readers

A button, named by its label or by the text of its own content.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
