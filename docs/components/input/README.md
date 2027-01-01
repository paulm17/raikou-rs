# Input

The label, border, icons and notes of a text field, around a control of your own.

Every text field here is made with the same frame. Use `build` for something typed in, such as `v.field`, and `build_wrapper` for anything else that needs a label and an error.

**Source:** `crates/raikou-widgets/input.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.input("Search")
    .left_icon("magnifyingglass")
    .placeholder("Anything")
    .build(mut v, "search", t, s.query.is_empty()) { mut v, move name, spec =>
        v.field("input", name, s.query, spec) { move text => .Query { text } }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `input(label: str) -> Input`

Around a control that isn't typed in:

```blood
raikou.widgets.input("Volume").error("Too loud").build_wrapper(mut v, "volume", t) { mut v =>
    raikou.widgets.slider<Msg>("Volume", s.volume).build(mut v, "slider", t) { value => .Volume { value } }
}
```

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `words: str` | none | Text under the label, for more detail. |
| `error` | `words: str` | none | An error message under the field. Also marks the field as wrong. |
| `success` | `words: str` | none | Good news under the field, which also makes it green. An error hides it. |
| `placeholder` | `words: str` | none | Faint text shown while the field is empty. |
| `required` | nothing | off | Adds a star to the label. Checking the value is up to the app. |
| `disabled` | `disabled: bool` | off | Greys it out. Mark your own control as disabled too. |
| `loading` | `loading: bool` | off | Shows a loading indicator at the right end. |
| `left_icon` | `words: str` | none | An SF Symbol before the text. |
| `right_icon` | `words: str` | none | An SF Symbol at the right end. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, empty: bool, body: |mut ui.View<M>, move str, ui.FieldSpec| -> ())`: Draws the whole frame. `body` is given the spoken name and the look to pass to `v.field` or `v.text_field`. `empty` says whether there is no text yet, which shows the placeholder.
- `build_wrapper(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: Draws only the label, description, error and good news, around any control. Give that control the same label, since a screen reader doesn't connect the two.

## Screen readers

The field with its label. The words under it are read after it.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
