# FileButton

A button that asks the app to open the file picker.

It can't open the picker itself. Its message carries a `FileWish`, which says what can be picked. The app's window loop gives that to `ui.desktop.open_files`. `examples/open_file` shows how.

**Source:** `crates/raikou-widgets/file_button.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.file_button<Msg>(raikou.widgets.button<Msg>("Upload").left_icon("arrow.up"))
    .multiple()
    .accept(["png", "jpg"])
    .build(mut v, "upload", t) { move wish => .Pick { wish } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app's window loop opens the picker with `ui.desktop.open_files`, then calls `raikou.system.take_keyboard`. It lists `ui.desktop` in its `package.blood` with `allow_ffi: true`. `examples/open_file` shows all of it.

## Made with

- `file_button(move button: Button<M>) -> FileButton<M>`: `button` is a Button with any look, and its message is replaced.

In the window loop:

```blood
if std.mem.replace(mut s.asked, .None) is .Some(wish) {
    let options = ui.desktop.OpenFileOptions { allowed_extensions: wish.extensions, allows_multiple: wish.multiple, can_choose_files: !wish.folders, can_choose_directories: wish.folders }
    if try ui.desktop.open_files(options) is .Ok(.Some(paths)) { s.files = paths }
    raikou.system.take_keyboard()
}
```

To ask from something else, such as an ActionIcon, send a `FileWish` yourself.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `multiple` | nothing | off | Lets several files be picked at once. |
| `accept` | `extensions: [str]` | any | Only files with these endings, such as `["png", "jpg"]`. |
| `folders` | nothing | off | Folders instead of files. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, open: |move FileWish| -> M)`: `open` is given what can be picked and returns what to send.

## Screen readers

As its Button.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
