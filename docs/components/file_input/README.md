# FileInput

A field that shows the chosen files, and asks the app to open the file picker.

It can't open the picker itself. The app does that from its window loop with `ui.desktop.open_files`, then takes the keyboard back. `examples/open_file` shows how.

**Source:** `crates/raikou-widgets/file_input.blood` · **Knitted:** uses 3 other widget files, used by none

## Example

```blood
// After .Open, call ui.desktop.open_files from the window loop.
raikou.widgets.file_input<Msg>("Attachments", s.files)
    .description("One or several files")
    .placeholder("Choose files")
    .radius(.Md)
    .left_icon("paperclip")
    .on_clear(.Clear)
    .build(mut v, "files", t, .Open)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app opens the picker from its own window loop with `ui.desktop.open_files`, then calls `raikou.system.take_keyboard`. It lists `ui.desktop` in its `package.blood` with `allow_ffi: true`. `examples/open_file` shows all of it.

## Made with

- `file_input(label: str, files: [str]) -> FileInput<M>`
- `file_name(path: str) -> str`: The last part of a path: `/notes/plan.md` gives `plan.md`.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the control. Also marks it as wrong. |
| `placeholder` | `placeholder: str` | `"Choose a file"` | Faint text shown while there are no files. |
| `required` | nothing | off | Adds a star to the label. Checking that there is a file is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_clear` | `msg: M` | none | Adds a cross that empties the field while it has files. The Delete and Backspace keys do the same. The app empties its list when it gets `msg`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, move open: M)`: `open` is sent when the field is clicked, or Enter or Space is pressed. The app then opens the picker.

## Screen readers

A button with its label and the names of the files.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
