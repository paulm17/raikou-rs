# Container

Centres a page's content and keeps it from growing too wide.

**Source:** `crates/raikou-widgets/container.blood` · **Standalone:** uses no other widget files, used by none

## Example

```blood
raikou.widgets.container()
    .size(.Xs)
    .pad(.Md)
    .build(mut v, "container") { mut v =>
        raikou.widgets.paper().border().pad(.Md).build(mut v, "paper", t) { mut v =>
            raikou.widgets.label("Centred, and never too wide").build(mut v, "words", t)
        }
    }
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `container() -> Container`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `size` | `size: ControlSize` | `.Md` | The greatest width: 540, 720, 960, 1140 or 1320 points, padding included. |
| `fluid` | `fluid: bool` | off | As wide as its parent, whatever the size. |
| `pad` | `size: ControlSize` | `16.0` | Space on the left and right. Starts at `Md`. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, body: |mut ui.View<M>| -> ())`

## Screen readers

Nothing of its own.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
