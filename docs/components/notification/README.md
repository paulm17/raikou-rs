# Notification

A card with news for the user, such as "Saved".

It is only the card. The app decides where it goes and when it leaves, for example with `cmds.after`, and stops drawing it when it is sent the `on_close` message.

**Source:** `crates/raikou-widgets/notification.blood` · **Knitted:** uses 3 other widget files, used by none

## Example

```blood
raikou.widgets.notification<Msg>("All 12 files are safe.")
    .title("Backed up")
    .radius(.Md)
    .border()
    .on_close(.Closed)
    .build(mut v, "notification", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app places it, and removes it, for example with `cmds.after`.

## Made with

- `notification(message: str) -> Notification<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `title` | `title: str` | none | The title. |
| `icon` | `symbol: str` | none | An SF Symbol in a coloured circle, in place of the bar down the side. |
| `loading` | `loading: bool` | off | Shows a loading indicator in place of the icon or bar. |
| `color` | `hue: Hue` | `.Primary` | Colours the bar, or the circle behind the icon. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `border` | nothing | off | Draws an outline. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `on_close` | `msg: M` | none | Adds a cross, which sends `msg`. |
| `close_icon` | `symbol: str` | `"xmark"` | An SF Symbol in place of the cross. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Its title and message, read out when it appears.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
