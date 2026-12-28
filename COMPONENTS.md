# Writing a component

Every raikou component has the same six parts. Button is the example: copy its shape.

| Part | File |
|---|---|
| Options, constructor, chained functions, `build` | `crates/raikou-widgets/button.blood` |
| Recipe | `crates/raikou-style/button_recipe.blood` |
| Tests | `button_tests.blood` and `button_recipe_tests.blood`, beside the files they test |

Using one looks like this:

```blood
raikou.widgets.button<Msg>("Save").variant(.Light).color(.Teal).on_click(.Save).build(mut v, "save", t)
```

## 1. A struct of options, with defaults

`M` is the app's message type. Leave it out if the component never sends a message, as Label does.

```blood
pub struct Button<M> {
    pub label: str
    pub variant: raikou.style.Variant = .Filled
    pub disabled: bool = false
    pub click: Option<M> = .None
}
```

## 2. A lowercase constructor

It takes only what the component can't do without.

```blood
pub fn button<M>(label: str) -> Button<M> { Button { label: label.clone() } }
```

## 3. One chained function per option

Each takes the builder by `move` and returns it.

```blood
pub fn Button.variant<M>(move b: Button<M>, variant: raikou.style.Variant) -> Button<M> {
    Button { variant, ..b }
}
```

Use the same names everywhere: `variant`, `color`, `size`, `radius`, `width`, `disabled`, `on_click`.

## 4. A recipe

A pure function in `raikou.style`: theme, variant, colour, size and state in, `ui.Style` out. All colour choices live here. Widgets never pick one.

```blood
let look = raikou.style.button_recipe(t, b.variant, b.hue, b.size, b.radius, state)
```

Hover and press colours are part of the style, so `ui` changes them without a rebuild.

## 5. `build`

`build(mut v, key, theme)` draws with the recipe, then attaches the message and accessibility information.

- Attach the message with `v.on_click`. It handles the mouse, Tab, Space and Enter, and gives the button its accessibility role.
- If the component reports a value, its constructor takes the current value and `on_change` takes a block: `.on_change { on => .SetWifi { on } }`. The block runs straight away with the next value, so it can use local variables. The app owns the state.
- If the next value can't be known in advance, as with typing and dragging, `build` takes the block last instead: `.build(mut v, "name", t) { move text => .SetName { text } }`.
- A text field starts with `open_field` and ends with `close_field`, as TextInput does. They draw the label, border, icon, placeholder and error.
- Blood makes everything clickable or draggable a Tab stop. To add a small part that Tab should skip, draw it over the control and handle presses with the control's `v.on_input`, as StepInput does.
- A control with a label beside it starts with `open_choice` and ends with `close_choice`, as Checkbox does.
- For a disabled component, still call `v.on_click`, then `v.describe(ui.DISABLED, "")`. Clicks and focus are blocked, and screen readers still announce it.
- Text inside a clickable component becomes its spoken name. Fully transparent text doesn't count.
- A component with no visible text must ask for a label in its constructor, as ActionIcon does. It gives the label to `v.button_box` at size zero and draws the icon on top.
- If a component also accepts custom content, add `build_content`, with the block as the last argument. Blood rejects passing one block through another, so open the containers in one function and close them in a second, as `open_frame` and `close_frame` do.

## 6. Tests

- **Recipe:** the right theme colours for each variant and state.
- **Widget:** messages from the mouse and the keyboard, nothing sent when disabled, the size, and what a screen reader is told (`w.a11y.node(id)`).

Then add it to `examples/gallery/gallery.blood` and look at it in both themes.
