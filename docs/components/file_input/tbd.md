# FileInput: still open

What the marks mean, and what applies to every component, is in the [main list](../tbd.md).

## To do

- VoiceOver hasn't been tried.

## Blocked by Blood

- The window freezes while the picker is open, because the picker blocks the app.
- Only macOS has a picker. `ui.desktop` returns an error on Linux.

## Undecided

- Files can't be dropped on the field itself. The app can take files dropped anywhere on its window, as `examples/open_file` does, or use a [Dropzone](../dropzone/README.md).
- Names that don't fit are cut off, and the way they are drawn can't be changed.
- It doesn't know the kinds of file allowed, or whether several can be picked. Those are the app's to pass to the picker.
