# ProgressBar

How much of a task is done.

**Source:** `crates/raikou-widgets/progress_bar.blood` · **Standalone:** uses no other widget files, used by 1

## Example

```blood
raikou.widgets.progress_bar(0.5)
    .build(mut v, "progress", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `progress_bar(value: f32) -> ProgressBar`: `value` runs from 0 to 1.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `size` | `size: ControlSize` | `.Md` | Sets the bar's height. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `label` | `label: str` | `"Progress"` | What a screen reader says before the percentage. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A picture with its label and the percentage. VoiceOver says "group".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
