# LoadingIndicator

A spinning arc for work of unknown length.

**Source:** `crates/raikou-widgets/loading_indicator.blood` · **Standalone:** uses no other widget files, used by 5

## Example

```blood
raikou.widgets.loading_indicator()
    .build(mut v, "loading", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `loading_indicator() -> LoadingIndicator`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `36.0` | The size. |
| `points` | `size: f32` | `36.0` | Width and height in points, for sizes off the ladder. |
| `kind` | `kind: LoadingKind` | `.Oval` | A spinning arc, or a light running over bars or dots. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `ink` | `color: ui.Color` | none | Draws in exactly this colour. |
| `label` | `label: str` | `"Loading"` | What a screen reader says. Empty means the indicator is decoration and is skipped. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A picture with its label. VoiceOver says "group".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
