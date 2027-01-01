# NumberFormatter

A number as text, with its thousands split and a prefix or suffix.

For the text alone, without drawing it, call `NumberFormatter.text`.

**Source:** `crates/raikou-widgets/number_formatter.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.number_formatter(s.total)
    .prefix("$$")
    .separator(",")
    .decimals(2, true)
    .build(mut v, "total", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `number_formatter(value: f64) -> NumberFormatter`

`NumberFormatter.text()` gives the text without drawing it. `raikou.core.NumberFormat` is the same without a component, and Stat takes one.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `separator` | `mark: str` | none | Splits the thousands with this, such as `","`. |
| `groups` | `groups: NumberGroups` | `.Thousand` | Where the separators go: every three digits, or as in India or China. |
| `decimals` | `most: u64, fixed: bool = false` | all of them | Most digits after the decimal point. `fixed` adds zeros until there are that many. |
| `point` | `mark: str` | `"."` | The decimal point. Starts as `"."`. |
| `prefix` | `words: str` | none | Goes before the number, such as `"$$"`. A minus sign comes before it. |
| `suffix` | `words: str` | none | Goes after the number, such as `" kg"`. |
| `allow_negative` | `allow: bool` | on | Whether a number under zero keeps its minus sign. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `weight` | `weight: TextWeight` | `.Regular` | How bold it is. |
| `color` | `hue: Hue` | the body text's | The colour, from the theme's palettes. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

The number as it is written.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
