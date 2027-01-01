# Indicator

A dot or a count on the edge of something, such as unread messages on an Avatar.

The dot hangs over the edge. Anything around it that clips what is inside cuts it off, such as a ScrollArea, so leave a little room there.

**Source:** `crates/raikou-widgets/indicator.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.indicator()
    .build(mut v, "indicator", t) { mut v =>
        raikou.widgets.avatar("Ada Lovelace").size(.Lg).radius(.Sm).build(mut v, "avatar", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `indicator() -> Indicator`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `label` | `label: str` | none | Text in the dot, which grows to fit it. Set a `size` of 16 or more with it. |
| `count` | `count: u64, most: u64 = 99` | none | A number in the dot. Above `most` it says, for example, "99+". |
| `spoken` | `words: str` | none | Says what the dot means, such as "3 unread messages". Only screen readers show it. |
| `place` | `place: IndicatorPlace` | `.TopRight` | Which edge or corner it is on. |
| `inset` | `pt: f32` | `0.0` | Moves the dot in from the edge by this many points. Use it for content with round corners. |
| `size` | `pt: f32` | `10.0` | Height, and width without a label. |
| `color` | `hue: Hue` | `.Primary` | The colour, from the theme's palettes. |
| `radius` | `size: ControlSize` | fully round | Rounding of the corners. |
| `ring` | nothing | off | A ring in the page's colour around the dot. |
| `pulse` | nothing | off | A halo around the dot that comes and goes, for something going on now. The window redraws all the time while it is there. With reduced motion the halo stays. |
| `hidden` | `hidden: bool` | off | Draws only the content. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>| -> ())`: `body` draws what the dot sits on.

## Screen readers

The content, then what `spoken` or `label` says.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
