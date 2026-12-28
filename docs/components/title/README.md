# Title

A heading, announced as one by screen readers.

**Source:** `crates/raikou-widgets/title.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.title("A clear heading")
    .build(mut v, "title", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `title(text: str) -> Title`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `level` | `level: Heading` | `.H1` | The heading level. |
| `color` | `hue: Hue` | `.Body` | Draws the text in one of the theme's colours. Replaces `muted`. |
| `muted` | nothing | `.Body` | Draws the text quieter than body text. Replaces `color`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A heading, but its level isn't given.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
