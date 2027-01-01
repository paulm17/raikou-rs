# ButtonGroup

Buttons joined into one bar, rounded only at its ends.

**Source:** `crates/raikou-widgets/button_group.blood` · **Knitted:** uses 2 other widget files, used by 1

## Example

```blood
raikou.widgets.button_group<Msg>([
    raikou.widgets.button<Msg>("Back").variant(.Default).on_click(.Back)
    raikou.widgets.button<Msg>("Next").variant(.Default).on_click(.Next)
]).text_before(1, "3 of 8").build(mut v, "pages", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `button_group(move buttons: Vec<Button<M>>) -> ButtonGroup<M>`: Give the buttons the same size and radius.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `vertical` | `vertical: bool` | off | One button under another, all as wide as the widest. |
| `text_before` | `index: u64, words: str` | none | Words before the button at this index. The number of buttons puts them at the end. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`: Each button's key is its index. A button's own `width` is ignored.

## Screen readers

Its buttons and words, one after another.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
