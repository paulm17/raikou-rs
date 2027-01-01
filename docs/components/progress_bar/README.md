# ProgressBar

How much of a task is done, or how a whole is shared out.

**Source:** `crates/raikou-widgets/progress_bar.blood` · **Knitted:** uses 2 other widget files, used by 1

## Example

```blood
raikou.widgets.progress_bar(0.5)
    .build(mut v, "progress", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `progress_bar(value: f32) -> ProgressBar`: `value` runs from 0 to 1.
- `progress_section(value: f32, hue: Hue) -> ProgressSection`
- `progress_bar_sections(move sections: Vec<ProgressSection>) -> ProgressBar`: A bar with several parts after one another.

## Options of ProgressSection

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `words: str` | none | Words drawn in the section, such as "Photos". It needs a thick bar. Screen readers say them too. |
| `tooltip` | `words: str` | none | Shown while the pointer is on the section. The bar must be drawn with `build_tips`. |
| `striped` | nothing | off | Slanted stripes. |
| `animated` | nothing | off | Stripes that fade in and out. The window redraws all the time while they are there. |

## Options of ProgressBar

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Primary` | The colour of a bar with one part. |
| `size` | `size: ControlSize` | `.Md` | Sets the bar's height. |
| `points` | `pt: f32` | `8.0` | Height in points, for sizes off the ladder. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `vertical` | `height: f32` | lies flat | Stands it upright, this many points tall. It fills from the bottom, and `size` is then its width. |
| `label` | `label: str` | `"Progress"` | What a screen reader says before the percentage. |
| `striped` | nothing | off | Slanted stripes on the filled part. |
| `animated` | nothing | off | Stripes that fade in and out. The window redraws all the time while they are there. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_tips(mut v: ui.View<M>, key: str, t: Theme, floats: Overlays<M>)`: The same, with the tooltips of its sections. `floats` is the app's `Overlays`.

## Screen readers

A picture with its label and the percentage, or the name and percentage of every section. VoiceOver says "group".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
