# Label

A run of text. It wraps when its container is narrower than one line.

**Source:** `crates/raikou-widgets/label.blood` · **Knitted:** uses 1 other widget file, used by 11

## Example

```blood
raikou.widgets.label("Raikou is a set of interface parts for Blood. It copies the look of Mantine, and keeps the code short.")
    .build(mut v, "label", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `label(text: str) -> Label`
- `label_runs(move runs: Vec<TextRun>) -> Label`: Text in several styles, such as `[text_run("Press "), text_run("Enter").weight(.Bold)]`.

Parts with styles of their own are made with [`text_run`](../_shared/text_lines.md#what-apps-can-call).

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Body` | Draws the text in one of the theme's colours. Replaces `muted`. |
| `muted` | nothing | `.Body` | Draws the text quieter than body text. Replaces `color`. |
| `ink` | `color: ui.Color` | `.Body` | Draws in exactly this colour, such as the one a Button hands its custom content. |
| `size` | `size: ControlSize` | `.Md` | Mantine's text defaults to `Md`, one step above its controls. |
| `weight` | `weight: TextWeight` | `.Regular` | How bold the text is. |
| `mono` | nothing | off | Every letter as wide as the others, for code and numbers. Replaces `weight`. |
| `capitals` | nothing | off | Shows the text in capitals. |
| `align` | `align: ui.TextAlign` | `.Left` | Where each line sits. Except for `.Left`, the label then fills the width it is given. |
| `truncate` | nothing | off | Keeps the text on one line, ending in "…" where it doesn't fit. Screen readers hear all of it. |
| `max_lines` | `lines: u64` | all of them | Shows at most this many lines. Two or more end in "…" only with a `width`, because `ui` adds it only to a single line. Screen readers hear all of it. |
| `gradient` | `from: Hue, to: Hue` | none | Goes from one colour to the other, from left to right. Replaces `color` and `muted`. |
| `width` | `pt: f32` | none | Wraps the text to this many points. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

Plain text, always the whole of it even when it is cut short.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
