# EmptyState

What to show where there is nothing yet, such as an empty inbox.

**Source:** `crates/raikou-widgets/empty_state.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.empty_state("No messages")
    .description("Messages from your team show up here.")
    .icon("tray")
    .build_with(mut v, "empty", t) { mut v =>
        raikou.widgets.button<Msg>("Write one").on_click(.Write).build(mut v, "write", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `empty_state(title: str) -> EmptyState`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `description` | `words: str` | none | More detail under the title. |
| `icon` | `symbol: str` | none | An SF Symbol above the title, or beside it. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `align` | `align: Align` | `.Center` | `.Center` puts everything in one column. `.Start` and `.End` put the icon to the left or right of the words. |
| `icon_look` | `look: EmptyStateIcon` | `.Plain` | The circle behind the icon: none, grey, or in the colour. |
| `color` | `hue: Hue` | `.Primary` | The colour of an icon that is `.Filled` or `.Light`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`
- `build_with(mut v: ui.View<M>, key: str, t: Theme, actions: |mut ui.View<M>| -> ())`: `actions` draws buttons under the words, side by side.

## Screen readers

The title as a heading, then the description and the buttons. The icon is skipped.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
