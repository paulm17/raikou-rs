# Collapse

Content that is there only while it is open, such as extra options under a switch.

The content fades in. What is under it moves at once, because `ui` can't animate a height that depends on the content.

**Source:** `crates/raikou-widgets/collapse.blood` · **Standalone:** uses no other widget files, used by 2

## Example

```blood
raikou.widgets.label("Always here").build(mut v, "heading", t)
raikou.widgets.collapse(true)
    .build(mut v, "collapse") { mut v =>
        raikou.widgets.paper().border().pad(.Md).build(mut v, "paper", t) { mut v =>
            raikou.widgets.label("Now you see it").build(mut v, "words", t)
        }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `collapse(open: bool) -> Collapse`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `horizontal` | nothing | off | As wide as its content instead of filling the width, for content beside something in a Group. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`: Draws nothing while closed.

## Screen readers

Whatever is inside, only while open.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
