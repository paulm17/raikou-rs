# Divider

A thin line between things, with an optional label when horizontal.

**Source:** `crates/raikou-widgets/divider.blood` · **Knitted:** uses 1 other widget file, used by 2

## Example

```blood
raikou.widgets.divider().label("Account").build(mut v, "line", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `divider() -> Divider`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `vertical` | nothing | off | Stands the line up, as tall as the Group it is in. A vertical divider shows no label. |
| `size` | `size: ControlSize` | `.Xs` | The size. |
| `color` | `hue: Hue` | none | The colour, from the theme's palettes. |
| `line` | `line: LineStyle` | `.Solid` | Solid, dashed or dotted. |
| `label` | `label: str` | none | The label. |
| `label_position` | `position: LabelPosition` | `.Center` | Where the label sits on the line. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_around(mut v: ui.View<M>, key: str, t: Theme, content: |mut ui.View<M>| -> ())`: Draws the line around your own content, in place of a label. `content` should be as wide as what is in it. Does nothing for a vertical divider but draw the line.

## Screen readers

Skipped, apart from the label's text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
