# Combobox

A [Select](../select/README.md) with a field to search its options by typing. Only the options are allowed; for free text use [Autocomplete](../autocomplete/README.md).

**Source:** `crates/raikou-widgets/select.blood` · **Part of:** [Select](../select/README.md)

## Example

```blood
raikou.widgets.combobox<Msg>("Favourite fruit", ["Apple", "Banana", "Cherry", "Grape", "Mango"], s.picked)
    .placeholder("Pick one")
    .description("Input description")
    .on_change { option => .Picked { option } }
    .build(mut v, "combobox", t, s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays`, passed last to `build`.

## Options

Made with `combobox(label, options, selected)`. It has every option of a [Select](../select/README.md#options).

## Screen readers

A button with its label and the chosen option. Its list has a search field.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
