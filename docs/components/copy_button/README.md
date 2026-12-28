# CopyButton

Copies something, and shows a tick for a moment.

`ui` lets only the window loop write to the clipboard, so the app keeps a `CopyState` and its loop writes what was copied:

```blood
.Copy => s.link.keep("https://mantine.dev", mut cmds, .CopyDone)
.CopyDone => s.link.done()

// In the window loop:
if s.link.take() is .Some(text) { let _ = ui.engine.host_clipboard_write(r.window_handle(ui.app.MAIN), text) }
```

**Source:** `crates/raikou-widgets/copy_button.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.copy_button<Msg>(s.link.copied())
    .on_copy(.Copy)
    .build(mut v, "copy", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps a `CopyState`, and adds one line to its window loop that writes `take()` to the clipboard.

## Made with

- `copy_button(copied: bool) -> CopyButton<M>`: `copied` shows the tick. Pass it `CopyState.copied`.

## What `CopyState` can do

- `keep(text: str, mut cmds: ui.Cmds<M>, done: M)`: Remembers `text` for the window loop, and sends `done` after a second.
- `done()`: Call it when the message given to `keep` arrives.
- `copied()`: Something was copied a moment ago.
- `take()`: What to write to the clipboard, once.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `labels` | `before: str, after: str` | "Copy", "Copied" | The label before and after a click. Starts as "Copy" and "Copied". |
| `icon_only` | nothing | off | Only an icon. Screen readers still say the label. |
| `variant` | `variant: Variant` | `.Filled` | The look. |
| `color` | `hue: Hue` | `.Primary` | The colour before a click. After it the button is teal. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_copy` | `msg: M` | none | The message a click sends. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A button called "Copy", then "Copied".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
