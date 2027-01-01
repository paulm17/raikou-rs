# VisuallyHidden

Words that only a screen reader gets.

**Source:** `crates/raikou-widgets/visually_hidden.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.visually_hidden("3 unread messages").build(mut v, "unread")
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `visually_hidden(text: str) -> VisuallyHidden`

## Drawing it

- `build(mut v: ui.View<M>, key: str)`: It takes one point, because `ui` hides anything smaller from screen readers. A Stack or Group also leaves its gap beside it.

## Screen readers

Its words. VoiceOver calls it a group.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
