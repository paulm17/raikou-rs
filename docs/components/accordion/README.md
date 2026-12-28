# Accordion

Headings that open to show more. The app keeps which are open.

**Source:** `crates/raikou-widgets/accordion.blood` · **Knitted:** uses 3 other widget files, used by 2

## Example

```blood
let fruit: Vec<raikou.widgets.AccordionItem> = [
    raikou.widgets.accordion_item("Apples")
    raikou.widgets.accordion_item("Bananas")
    raikou.widgets.accordion_item("Broccoli")
]
let about: [str; 3] = [
    "Crisp and refreshing fruit, great for snacking or baking."
    "Naturally sweet fruit, rich in potassium."
    "A green vegetable packed with vitamins and fiber."
]
raikou.widgets.accordion<Msg>(move fruit, s.open)
    .on_change { move items => .Open { items } }
    .build(mut v, "accordion", t, { id => .Focus { id } }) { mut v, i =>
        raikou.widgets.label(about[i]).size(.Sm).build(mut v, "about", t)
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps which items are open, and passes the id it is sent to `raikou.widgets.move_focus`.

## Made with

- `accordion_item(label: str) -> AccordionItem`
- `accordion(move items: Vec<AccordionItem>, open: [u64]) -> Accordion<M>`

## Options of AccordionItem

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `icon` | `symbol: str` | none | An SF Symbol before the label. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## Options of Accordion

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `multiple` | nothing | off | Lets several items stay open. Call it before `on_change`. |
| `variant` | `variant: AccordionVariant` | `.Default` | The look. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `chevron_left` | nothing | off | Puts the arrow before the label. |
| `chevron_size` | `size: f32` | `16.0` | Width and height of the arrow in points. |
| `chevron_rotation` | `on: bool` | on | `false` keeps the arrow pointing down while its item is open. |
| `on_change` | `message: \|move Vec<u64>\| -> M` | none | `message` is given the indices that should be open next. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, on_move: |ui.Id| -> M, body: |mut ui.View<M>, u64| -> ())`: `on_move` is given an id for `move_focus` when an arrow key is pressed on a heading. `body` draws what is inside the item with the given index, and is called only for open ones.

## Screen readers

A button for each heading, expanded or not.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
