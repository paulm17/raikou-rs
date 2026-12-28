# TreeSelect

A Select whose options are a tree, such as folders in folders. Picks one or several.

Right and Left open and close a branch, and so does a click on its arrow. Searching shows what is found with the branches it is in. Which branches are open isn't kept: the list opens at what was picked.

**Source:** `crates/raikou-widgets/tree_select.blood` · **Knitted:** uses 6 other widget files, used by 4

## Example

```blood
raikou.widgets.tree_select<Msg>("Favourite food", [raikou.widgets.tree_node("Fruit", 0), raikou.widgets.tree_node("Apples", 1), raikou.widgets.tree_node("Vegetables", 0), raikou.widgets.tree_node("Peas", 1)], s.picked)
    .placeholder("Pick one")
    .description("Input description")
    .on_pick { option => .Toggled { option } }
    .build(mut v, "food", t, s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays`, passed last to `build`. With `several`, the app uses `toggle_option`.

## Made with

- `tree_select(label: str, nodes: [TreeNode], picked: [u64]) -> TreeSelect<M>`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `several` | nothing | off | Picks any number, shown as pills. The list stays open while they are picked. |
| `searchable` | nothing | off | Adds a field to search the nodes. |
| `all_open` | nothing | off | Starts with every branch open, rather than only those around what was picked. |
| `leaves_only` | nothing | off | Only nodes with nothing inside them can be picked. A click on any other opens it. |
| `hide_label` | nothing | off | Hides the label but keeps it for screen readers. |
| `description` | `description: str` | none | Text under the label, for more detail. |
| `error` | `error: str` | none | An error message under the control. Also marks it as wrong. |
| `placeholder` | `placeholder: str` | `"Choose"` | Faint text shown while nothing is chosen. |
| `required` | nothing | off | Adds a star to the label. Checking the choice is up to the app. |
| `variant` | `variant: FieldVariant` | `.Default` | The look. |
| `size` | `size: ControlSize` | `.Sm` | The size. |
| `radius` | `size: ControlSize` | the theme's radius | Rounding of the corners. |
| `width` | `width: f32` | `280.0` | Width in points. Starts as 280. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |
| `max` | `max: u64` | none | How many can be picked, with `several`. |
| `on_pick` | `message: \|u64\| -> M` | none | `message` is given the index of the node that was picked, and returns what to send. With `several`, the app passes it to `toggle_option`, because it may have been taken out again. |
| `on_clear` | `msg: M` | none | Adds a cross that takes out the choice. The app empties its list when it gets `msg`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, o: Overlays<M>)`

## Screen readers

A button with its label and what is picked.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
