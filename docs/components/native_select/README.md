# NativeSelect

A Select that always has something chosen, with options in groups.

Mantine's is the browser's own list. This one is drawn by `Overlays`, as every Select here is.

**Source:** `crates/raikou-widgets/native_select.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.native_select<Msg>("Size", ["Small", "Large"], s.size)
    .on_change { option => .PickSize { option } }
    .build(mut v, "size", t, s.floats)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- `Overlays`, passed last to `build` and drawn at the end of the window, as for every Select. In the example it is `s.floats`.

## Made with

- `native_option(label: str) -> NativeOption`
- `native_heading(label: str) -> NativeOption`: Names the options after it. It can't be chosen and isn't counted.
- `native_select(label: str, options: [str], selected: u64) -> NativeSelect<M>`: `selected` is the index of the chosen option.
- `native_select_groups(label: str, options: [NativeOption], selected: u64) -> NativeSelect<M>`: The same, with headings and options that can't be chosen. `selected` doesn't count the headings.

With headings and options that can't be chosen:

```blood
raikou.widgets.native_select_groups<Msg>("Food", [
    raikou.widgets.native_heading("Fruit")
    raikou.widgets.native_option("Apple")
    raikou.widgets.native_option("Mango").disabled(true)
], s.food)
```

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the control. Also marks it as wrong. |
| `required` | nothing | off | Adds a star to the label. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `on_change` | `message: \|u64\| -> M` | none | `message` is given the index of the chosen option, without the headings, and returns what to send. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, o: Overlays<M>)`

## Screen readers

A button with its label and the chosen option.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
