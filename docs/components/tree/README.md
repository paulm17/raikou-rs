# Tree

A list whose rows open to show more rows, such as files in folders. Only the rows in view are drawn.

**Source:** `crates/raikou-widgets/tree.blood` · **Knitted:** uses 3 other widget files, used by 1

## Example

```blood
let files: Vec<raikou.widgets.TreeNode> = [
    raikou.widgets.tree_node("crates", 0).icon("folder").color(.Blue)
    raikou.widgets.tree_node("raikou-widgets", 1).icon("folder").color(.Blue)
    raikou.widgets.tree_node("button.blood", 2).icon("doc").color(.Teal)
    raikou.widgets.tree_node("tree.blood", 2).icon("doc").color(.Teal)
    raikou.widgets.tree_node("examples", 0).icon("folder").color(.Blue)
    raikou.widgets.tree_node("gallery", 1).icon("folder").color(.Blue)
    raikou.widgets.tree_node("README.md", 0).icon("doc").color(.Teal)
]
raikou.widgets.tree("Files")
    .height(240.0)
    .build(mut v, "files", t, files, s.files) { move state => .Files { state } }
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- The app keeps a `TreeState`. If rows are added or removed, it must update the open and chosen ones, which are kept by position.

## Made with

- `tree_node(label: str, depth: u64) -> TreeNode`
- `tree(label: str) -> Tree`

## Options of TreeNode

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `icon` | `symbol: str` | none | An SF Symbol before the label. |
| `color` | `hue: Hue` | none | Colours the icon. |

## What `TreeState` can do

- `is_open(node: u64)`: Whether this node is open.
- `set_open(node: u64, open: bool)`: Opens or closes a node.
- `open_all(count: u64)`: Opens every node, given how many there are.
- `close_all()`: Closes every node.

## Options of Tree

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `height` | `height: f32` | `320.0` | Height in points. |
| `row_height` | `height: f32` | `30.0` | Height of each row in points. |

## Drawing it

- `Tree.build(mut v: ui.View<M>, key: str, t: Theme, nodes: [TreeNode], s: TreeState, on_change: |move TreeState| -> M)`: `on_change` is given the state to keep.
- `Tree.build_content(mut v: ui.View<M>, key: str, t: Theme, nodes: [TreeNode], s: TreeState, body: |mut ui.View<M>, u64| -> (), on_change: |move TreeState| -> M)`: Like `build`, with your own content after each row's arrow, in place of the icon and label. `body` is given the index of the node to draw. Rows keep the height set by `row_height`, and what doesn't fit is cut off. The nodes' labels are still read out when one is chosen.

## Screen readers

A list with its label, and which row is chosen.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
