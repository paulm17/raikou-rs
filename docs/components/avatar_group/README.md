# AvatarGroup

Avatars in a row, each partly over the one before.

**Source:** `crates/raikou-widgets/avatar_group.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
let people: Vec<raikou.widgets.Avatar> = [
    raikou.widgets.avatar("Ada Lovelace").color_from_name()
    raikou.widgets.avatar("Grace Hopper").color_from_name()
    raikou.widgets.avatar("Alan Turing").color_from_name()
]
raikou.widgets.avatar_group(people)
    .more(5)
    .build(mut v, "people", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `avatar_group(move avatars: Vec<Avatar>) -> AvatarGroup`: Give the avatars the same size and radius.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `overlap` | `size: ControlSize` | `.Sm` | How far each avatar reaches over the one before: 10, 12, 16, 20 or 32 points. |
| `more` | `count: u64` | 0 | Ends the row with how many more people there are, such as "+5". Nothing for 0. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`: Each avatar's key is its index.

## Good to know

- Each avatar has a thin edge in the page's background colour. On a Paper or anything else of another colour, the edge shows.

## Screen readers

A row of separate pictures, each with the person's name. The last says "5 more".

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
