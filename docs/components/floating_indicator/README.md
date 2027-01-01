# FloatingIndicator

A highlight that slides from one thing to another, such as the chosen tab.

Draw it first inside the chosen one, which must be a `v.stack`. When another is chosen, draw it there instead, with the same name, and `ui` moves it across.

**Source:** `crates/raikou-widgets/floating_indicator.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
for i in 0..tabs.len() {
    v.stack("$i", ui.Box { w: .Fixed(100.0), h: .Fixed(36.0) }) { mut v =>
        if i == s.chosen { raikou.widgets.floating_indicator("tabs").build(mut v, t) }
        raikou.widgets.center().height(.Fill).build(mut v, "label") { mut v => raikou.widgets.label(tabs[i]).build(mut v, "text", t) }
    }
}
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Draw it in the `v.stack` of the chosen item, and nowhere else.

## Made with

- `floating_indicator(name: str) -> FloatingIndicator`: `name` must differ between the indicators of one window.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `color` | `hue: Hue` | neutral | Fills it with a colour. Without one it is a raised, neutral shape, as in a SegmentedControl. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `speed` | `speed: motion.Token` | `motion.SWIFT` | How fast it moves: one of Blood's `motion` tokens. Starts at `motion.SWIFT`. |

## Drawing it

- `build(mut v: ui.View<M>, t: Theme)`: It fills the `v.stack` it is drawn in.

## Screen readers

Skipped. Say which item is chosen on the item itself.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
