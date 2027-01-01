# LoadingOverlay

Wraps content, and dims and blocks it while it is busy.

Meanwhile nothing in it can be clicked, typed in or reached with Tab. The rest of the window still works.

**Source:** `crates/raikou-widgets/loading_overlay.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.loading_overlay(true)
    .radius(.Md)
    .build(mut v, "overlay", t) { mut v =>
        raikou.widgets.paper().border().pad(.Xl).build(mut v, "paper", t) { mut v =>
            raikou.widgets.button<Msg>("Can't be clicked while busy").build(mut v, "button", t)
        }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `loading_overlay(busy: bool) -> LoadingOverlay`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `.Md` | Sets the size of the loading indicator. |
| `color` | `hue: Hue` | `.Primary` | Colours the loading indicator. |
| `kind` | `kind: LoadingKind` | `.Oval` | A spinning arc, bars or dots. |
| `dim` | `strength: f32` | `0.75` | How much the content is covered, from 0 to 1. Starts at 0.75. |
| `radius` | `size: ControlSize` | none | Rounds the dimmed area, to match what it covers. |
| `label` | `label: str` | `"Loading"` | What a screen reader says while it is busy. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`

## Screen readers

Its label while busy. The controls inside are read as dimmed.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
