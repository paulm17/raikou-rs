# text_lines

Text in several styles, and gradients, broken into lines here instead of by `ui`. `TextRun` is public.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/text_lines.blood`
- Tests: `crates/raikou-widgets/text_lines_tests.blood`

## Uses

None.

## Used by

- [Code](../code/develop.md): `whole_text`
- [Highlight](../highlight/develop.md): `TextPlan`, `TextRun`, `count_run_lines`, `draw_runs`
- [Indicator](../indicator/develop.md): `whole_text`
- [Label](../label/develop.md): `TextPlan`, `TextRun`, `draw_plain`, `draw_runs`
- [List](../list/develop.md): `TextRun`
- [Title](../title/develop.md): `TextPlan`, `TextRun`, `draw_plain`, `draw_runs`
- [Typography](../typography/develop.md): `TextRun`

## Watch out for

- What is drawn is in pieces, so `whole_text` gives screen readers the text once. Indicator and Code use it too.
- Neighbouring runs in one font are measured together from the start of the line, so that the letters stand as they would in one piece.
- `ui` has no gradient for letters. Each letter is painted in a colour of its own.
- `v.paint_rect` and `v.paint_text` return `false` and draw nothing once the box has a child. Underlines are painted first for that reason, and tests count them.
- `ui` has no italic face, so there is no option for it.

## What apps can call

- `text_run`: Part of a text, with a look of its own. What isn't set is as in the rest of the text.
- `TextRun.color`: Draws it in one of the theme's colours. Replaces `muted`.
- `TextRun.muted`: Draws it quieter than body text. Replaces `color`.
- `TextRun.weight`
- `TextRun.mono`: Every letter as wide as the others. Replaces `weight`.
- `TextRun.underline`
- `TextRun.strike`: Draws a line through it.
- `TextRun.mark`: A coloured fill behind it, like a highlighter pen.
- `TextRun.gradient`: Goes from one colour to the other, from left to right. Replaces `color` and `muted`.

## Inside the file

- `draw_runs`: Draws the runs one after another, as one text.
- `draw_plain`: Draws text in one style, which `ui` breaks into lines.
- `count_run_lines`: How many lines the runs make.
- `whole_text`: Text for screen readers alone, where what is drawn is in pieces.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
