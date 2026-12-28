# PinInput

A short code, such as one sent by text message, with a box for each character.

The app owns the code. It is one field to the keyboard and to screen readers, so pasting works.

**Source:** `crates/raikou-widgets/pin_input.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.pin_input("Code", s.code)
    .build(mut v, "pin", t) { move code, _filled => .Code { code } }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `pin_input(label: str, code: str) -> PinInput`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `length` | `count: u64` | `4` | How many characters there are, from 1 to 12. Starts at 4. |
| `kind` | `kind: PinKind` | `.Digits` | What can be typed. Starts as digits. |
| `placeholder` | `placeholder: str` | `"○"` | Shown faintly in every empty box. |
| `error` | `error: bool` | off | Marks the code as wrong. Saying why is up to the app. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_change: |move str, bool| -> M)`: `on_change` is given the new code and whether it has just been filled in, and returns what to send.

## Screen readers

One text field with its label.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
