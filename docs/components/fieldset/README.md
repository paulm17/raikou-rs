# Fieldset

A frame around fields that belong together, with their name on its top edge.

**Source:** `crates/raikou-widgets/fieldset.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.fieldset("Address")
    .gap(.Md)
    .build(mut v, "address", t) { mut v =>
        raikou.widgets.text_input<Msg>("Street", s.street).build(mut v, "street", t) { move text => .Street { text } }
        raikou.widgets.text_input<Msg>("City", s.city).build(mut v, "city", t) { move text => .City { text } }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `fieldset(legend: str) -> Fieldset`: `legend` names the group. Leave it empty for a plain frame.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `variant` | `variant: FieldsetVariant` | `.Default` | `.Unstyled` has no frame, only the name above the fields. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `gap` | `size: ControlSize` | none | Space between the fields. |
| `disabled` | `disabled: bool` | off | Fades everything inside, and nothing in it can be clicked, typed in or reached with Tab. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: `body` draws the fields.

## Screen readers

A group with its name.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
