# ThemeScope

Hands a different theme to everything in its block. It paints nothing itself.

**Source:** `crates/raikou-widgets/theme_scope.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.theme_scope().build(mut v, "dark", raikou.style.Theme.dark()) { mut v, move t =>
    raikou.widgets.paper().pad(.Md).build(mut v, "panel", t) { mut v =>
        raikou.widgets.label("Always dark").build(mut v, "words", t)
    }
}
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `theme_scope() -> ThemeScope`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `width` | `width: Length` | `.Fill` | How wide it is. |
| `height` | `height: Length` | `.Hug` | How tall it is. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme, body: |mut ui.View<M>, move Theme| -> ())`: `t` is the theme for the block, which gets its own copy as its second argument.

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
