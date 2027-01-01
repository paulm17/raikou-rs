# Sortable

A list whose rows are put in order by dragging them. A line shows where the row will land.

**Source:** `crates/raikou-widgets/sortable.blood` · **Knitted:** uses 2 other widget files, used by none

## Example

```blood
raikou.widgets.sortable("Tasks")
    .build(mut v, "tasks", t, s.tasks, s.sort) { change => .Sort { change } }

// In `on`:
.Sort { change } => s.sort.apply(change, mut s.tasks)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- Keep the rows and a `SortState`, and pass each change to `apply`, which moves the row. The rows can be of any type; `build` takes their texts.

## Made with

- `sortable(label: str) -> Sortable`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `row_height` | `height: f32` | `36.0` | Height of every row in points. |
| `disabled` | `disabled: bool` | off | Ignores the mouse and the keyboard. |

## What `SortState` can do

- `apply(change: SortChange, mut items: Vec<T>)`: Keeps the new state, and moves the row if one was dropped. `SortChange.moved` says from where to where.

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, items: [str], s: SortState, on_change: |SortChange| -> M)`

## Keyboard

The up and down arrows choose a row. With Alt they move it. Escape puts back a row that is being dragged.

## Screen readers

A list with its label, the chosen row and its place, such as "Tasks, Buy milk, 1 of 5".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
