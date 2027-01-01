# Stat

One important number with its name, and how much it has changed.

It can also count down. The app keeps a `Countdown`, which sends a message each time the text changes.

**Source:** `crates/raikou-widgets/stat.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.stat("Revenue")
    .value(13456.0)
    .format(raikou.core.NumberFormat { separator: "," })
    .prefix("$$")
    .change(12.4)
    .build(mut v, "revenue", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `stat(label: str) -> Stat`: `label` is the caption above the number. Give it a `value`, `words` or `time_left`.
- `countdown(ms: u64, mut cmds: ui.Cmds<M>, move tick: M, every_ms: u64 = 1000) -> Countdown`: Starts counting down from `ms`. `tick` is sent every second, or every `every_ms`.

## Counting down

Keep a `Countdown` in the app's state and give it to `time_left`:

```blood
.Start => s.left = raikou.widgets.countdown(90000, mut cmds, .Tick)
.Tick => if s.left.tick(mut cmds, .Tick) { s.finished = true }
```

`tick` returns true when the time is up. If the format shows parts of a second, pass a smaller `every_ms`, such as 50.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `value` | `value: f64` | none | The number. `format` says how it is written. |
| `words` | `words: str` | none | Text instead of a number, such as "12k" or "N/A". |
| `time_left` | `left: Countdown, format: str = "HH:mm:ss"` | none | Time that is left. `format` is as in `"D [days] HH:mm:ss"`, where `S` is a part of a second. |
| `format` | `move format: NumberFormat` | all digits, no separators | How the number is written: its separators and its decimals. |
| `prefix` | `words: str` | none | Smaller text before the number, such as `"$$"`. |
| `suffix` | `words: str` | none | Smaller text after the number, such as `"%"`. |
| `change` | `percent: f64` | none | How much it changed, in percent. It is rounded to one decimal, and shown as in "+12.4%". |
| `change_words` | `words: str` | the percentage | Other text for the change, such as "+12 this week". `change` still sets the arrow and the colour. |
| `good` | `good: StatGood` | `.Up` | Which way is an improvement, shown in green. The other way is red, and with `.None` both are grey. |
| `arrow` | `arrow: bool` | on | Whether the change has an arrow. |
| `change_labels` | `up: str, down: str, same: str` | "increase", "decrease", "no change" | What a screen reader says after the change when it goes up, down or nowhere. |
| `animate` | nothing | off | Counts to a new number instead of jumping there. |
| `loading` | `loading: bool` | off | Shows a grey shape instead of the number, and leaves the change out. |
| `color` | `hue: Hue` | the text's | Colours the number. |
| `icon` | `symbol: str` | none | An SF Symbol beside it. |
| `size` | `size: ControlSize` | `.Md` | The size. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

The label, the number, and the change with its direction, such as "+12.4% increase".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
