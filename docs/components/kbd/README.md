# Kbd

The name of a key, drawn as the key. For a shortcut, put several in a Group.

**Source:** `crates/raikou-widgets/kbd.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.group().gap(.Xs).build(mut v, "shortcut") { mut v =>
    raikou.widgets.kbd("⌘").build(mut v, "command", t)
    raikou.widgets.kbd("K").build(mut v, "letter", t)
}
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `kbd(text: str) -> Kbd`: `text` is what is written on the key, such as "⌘" or "Enter".

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `.Sm` | The size. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Plain text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
