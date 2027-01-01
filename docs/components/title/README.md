# Title

A heading, announced as one by screen readers.

**Source:** `crates/raikou-widgets/title.blood` · **Knitted:** uses 1 other widget file, used by 1

## Example

```blood
raikou.widgets.title("A clear heading")
    .build(mut v, "title", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `title(text: str) -> Title`
- `title_runs(move runs: Vec<TextRun>) -> Title`: A heading in several styles. It needs its `width` to wrap.

Parts with styles of their own are made with [`text_run`](../_shared/text_lines.md#what-apps-can-call).

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `level` | `level: Heading` | `.H1` | The heading level. |
| `color` | `hue: Hue` | `.Body` | Draws the text in one of the theme's colours. Replaces `muted`. |
| `muted` | nothing | `.Body` | Draws the text quieter than body text. Replaces `color`. |
| `size` | `like: Heading` | none | As large as another level. The level itself stays the same. |
| `points` | `pt: f32` | none | Font size in points. Replaces the one of its level or `size`. |
| `align` | `align: ui.TextAlign` | `.Left` | Where each line sits. Except for `.Left`, the title then fills the width it is given. |
| `max_lines` | `lines: u64` | all of them | Shows at most this many lines. Two or more end in "…" only with a `width`. Screen readers hear all of it. |
| `gradient` | `from: Hue, to: Hue` | none | Goes from one colour to the other, from left to right. Replaces `color` and `muted`. It needs its `width` to wrap. |
| `width` | `pt: f32` | none | Wraps the text to this many points. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A heading, but its level isn't given.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
