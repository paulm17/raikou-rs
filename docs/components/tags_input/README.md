# TagsInput

A text field that turns what is typed into pills. Enter or a comma adds one; its cross, or Backspace in an empty field, takes one out. It can suggest tags as an Autocomplete does.

The app keeps a `TagsState`, and stores the new one it is given. As with a MultiSelect, the pills must know when to start a new line, so a TagsInput has a width in points.

**Source:** `crates/raikou-widgets/tags_input.blood` · **Knitted:** uses 7 other widget files, used by none

## Example

```blood
raikou.widgets.tags_input("Languages", s.tags)
    .placeholder("Add a language")
    .description("Input description")
    .build(mut v, "languages", t, s.floats) { move state => .Tags { state } }
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- The app keeps a `TagsState`. `Overlays` goes to `build` before the change block, even without suggestions.

## Made with

- `tags_state(tags: [str]) -> TagsState`
- `tags_input(label: str, state: TagsState) -> TagsInput`

## What `TagsState` can do

- `has(words: str)`: `words` is already one of the tags, in capitals or not.
- `add(words: str, max: u64)`: Adds a tag, unless it is empty, already there, or one more than `max`.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `suggestions` | `options: [str]` | none | A list to pick from while typing. Any other text can still be added. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the field. Also marks the field as wrong. |
| `placeholder` | `placeholder: str` | none | Faint text shown while there are no tags. |
| `required` | nothing | off | Adds a star to the label. Checking that there is a tag is up to the app. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `clearable` | nothing | off | Shows a cross at the end that takes out every tag. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `pt: f32` | `280.0` | In points. Starts at 280. |
| `max` | `count: u64` | `1000` | The most tags there can be. More than that are left out. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, o: Overlays<M>, on_change: |move TagsState| -> M)`: `on_change` is given the new state and returns what to send.

## Screen readers

A text field with its label and tags.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
