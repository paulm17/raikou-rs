# Timeline

Things that happened in order, joined by a line, with the ones reached in colour.

**Source:** `crates/raikou-widgets/timeline.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
let items: Vec<raikou.widgets.TimelineItem> = [
    raikou.widgets.timeline_item("New branch")
    raikou.widgets.timeline_item("Commits")
    raikou.widgets.timeline_item("Pull request")
]
raikou.widgets.timeline(move items, .Some(1))
    .build(mut v, "timeline", t) { mut v, i =>
        raikou.widgets.label("Note ${i + 1}").muted().build(mut v, "note", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `timeline_item(title: str) -> TimelineItem`
- `timeline(move items: Vec<TimelineItem>, active: Option<u64>) -> Timeline`

## Options of TimelineItem

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `icon` | `symbol: str` | none | An SF Symbol in the bullet. Give the Timeline a `bullet` of about 24 with it. |
| `color` | `hue: Hue` | none | The colour of this item once it is reached, and of the line under it. |
| `line` | `line: LineStyle` | `.Solid` | The line under it: solid, dashed or dotted. |

## Options of Timeline

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `bullet` | `pt: f32` | `20.0` | Width of the bullets, in points. |
| `line` | `pt: f32` | `4.0` | Width of the line, in points. |
| `radius` | `size: ControlSize` | circles | Rounding of the corners. |
| `align_right` | nothing | off | Puts the line on the right, and the words to the left of it. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>, u64| -> ())`: `body` is given an item's index, and draws what goes under its title.

## Screen readers

Plain text.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
