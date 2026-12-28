# Tooltip

A short text beside a control, shown while the pointer or the keyboard is on it. It is made with a [Trigger](../trigger/README.md).

**Source:** `crates/raikou-widgets/trigger.blood` · **Part of:** [Trigger](../trigger/README.md)

## Example

```blood
raikou.widgets.button<Msg>("Hover me").build(mut v, "button", t)
raikou.widgets.trigger<Msg>()
    .tooltip("Tooltip")
    .attach(mut v, "button", s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays`, and the whole window inside `window_root`.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `tooltip` | `text: str` | none | A short text shown while the pointer or the keyboard is on the control. |
| `tooltip_side` | `side: Side` | `.Top` | The side it shows on. |

## Screen readers

Its text is read out when it appears, but isn't tied to its control.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
