# Icon

An SF Symbol, such as `gearshape`. SF Symbols exist only on Apple systems.

**Source:** `crates/raikou-widgets/icon.blood` · **Standalone:** uses no other widget files, used by 26

## Example

```blood
raikou.widgets.icon("gearshape").label("Settings").build(mut v, "gear", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `icon(symbol: str) -> Icon`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `ink` | `color: ui.Color` | `.Body` | Draws in exactly this colour, such as the one a Button hands its custom content. |
| `size` | `size: ControlSize` | `18.0` | Matches the icon to a control or label of this size. |
| `points` | `size: f32` | `18.0` | Side length in points, for sizes off the ladder. |
| `color` | `hue: Hue` | `.Body` | Draws the icon in one of the theme's colours. Replaces `muted`. |
| `muted` | nothing | `.Body` | Draws the icon quieter than body text. Replaces `color`. |
| `label` | `label: str` | none | What a screen reader says. Empty means the icon is decoration and is skipped. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A picture with its label, or skipped without one. VoiceOver says "group".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
