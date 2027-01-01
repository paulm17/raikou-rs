# DownloadTrigger

A button that saves something to a file.

It can't save by itself. The app keeps a `DownloadState`, and its window loop asks where to save with `ui.desktop.save_file`. `examples/open_file` shows how:

```blood .Save => s.report.keep("report.csv", text)

// In the window loop: if s.report.take() is .Some(file) { save(file) } ```

**Source:** `crates/raikou-widgets/download_trigger.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.download_trigger<Msg>(raikou.widgets.button<Msg>("Save").on_click(.Save), s.report)
    .build(mut v, "save", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Keep a `DownloadState` in the state. Call `keep` when the button's message arrives, or `prepare` first if the data takes a while to make.
- The app's window loop takes the file, asks where to save it with `ui.desktop.save_file` and writes it, then calls `raikou.system.take_keyboard`. It lists `ui.desktop` in its `package.blood` with `allow_ffi: true`. `examples/open_file` shows all of it.

## Made with

- `download_trigger(move button: Button<M>, state: DownloadState) -> DownloadTrigger<M>`: `button` is a Button with any look. Its message should call `keep`, or `prepare` if the data takes a while.

In the app:

```blood
.Save => s.report.keep("report.csv", text)

// In the window loop:
if s.report.take() is .Some(file) {
    if try ui.desktop.save_file(ui.desktop.SaveFileOptions { default_name: .Some(file.name.clone()) }) is .Ok(.Some(path)) { std.sys.Fs.write(path, file.data)? }
    raikou.system.take_keyboard()
}
```

`keep_bytes` takes bytes instead of text. If the data can't be made, call `fail` to end the loading. What to do when it is saved, or fails, goes in the same place.

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

As its Button. While it is loading it is dimmed.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
