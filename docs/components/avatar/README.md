# Avatar

A person's picture, or their initials, or an icon when neither is known. An [AvatarGroup](../avatar_group/README.md) overlaps several.

**Source:** `crates/raikou-widgets/avatar.blood` · **Standalone:** uses no other widget files, used by 2

## Example

```blood
raikou.widgets.avatar("Ada Lovelace")
    .radius(.Xl)
    .build(mut v, "avatar", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## What the app must do

- For a picture, the app uploads it to its window first, as for Image.

## Made with

- `avatar(name: str) -> Avatar`: Leave `name` empty for someone unknown.

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `image` | `id: ui.ImageId, picture: ui.Size` | none | Shows a picture the app has uploaded to its window. `picture` is the picture's own size. |
| `icon` | `symbol: str` | `"person.fill"` | The SF Symbol to show when there is no picture and no name. |
| `variant` | `variant: Variant` | `.Light` | The look. |
| `color` | `hue: Hue` | `.Gray` | The colour, from the theme's palettes. |
| `color_from_name` | nothing | `.Gray` | Picks the colour from the name, so that each person keeps theirs. Replaces `color`. |
| `size` | `size: ControlSize` | `.Md` | 16, 26, 38, 56 or 84 points. |
| `radius` | `size: ControlSize` | a circle | Rounding of the corners. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

A picture with the person's name.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
