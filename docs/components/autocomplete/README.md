# Autocomplete

A TextInput that suggests ways to finish the text. Any text is allowed; use a Combobox to only allow the options.

The list opens when the field gets the keyboard, and shows the options that contain the text. Nothing is highlighted until Up or Down is pressed, so Enter leaves what was typed alone. It is drawn by `Overlays`, so it is never cut off by a scroll area.

**Source:** `crates/raikou-widgets/autocomplete.blood` · **Knitted:** uses 5 other widget files, used by 1

## Example

```blood
raikou.widgets.autocomplete<Msg>("Favourite fruit", ["Apple", "Banana", "Cherry", "Grape", "Mango"], s.text)
    .placeholder("Type or pick one")
    .description("Input description")
    .build(mut v, "autocomplete", t, s.floats) { move text => .Typed { text } }
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays`, passed to `build` before the change block. The app's message must be `Storable`.

## Made with

- `autocomplete(label: str, options: [str], text: str) -> Autocomplete<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the field. Also marks the field as wrong. |
| `placeholder` | `placeholder: str` | none | Faint text shown while the field is empty. |
| `required` | nothing | off | Adds a star to the label. Checking that there is something is up to the app. |
| `left_icon` | `symbol: str` | none | An SF Symbol before the text. |
| `right_icon` | `symbol: str` | none | An SF Symbol at the right end of the field. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, o: Overlays<M>, on_change: |move str| -> M)`: `on_change` is given the new text, whether typed or picked, and returns what to send.

## Screen readers

A text field with its label and text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
