# Rules for every component

How to write or change any component. What is special about one is in its own `develop.md`: find it in the [map](README.md).

Every raikou component has the same seven parts. Button is the example: copy its shape.

| Part | File |
|---|---|
| Options, constructor, chained functions, `build` | `crates/raikou-widgets/button.blood` |
| Recipe | `crates/raikou-style/button_recipe.blood` |
| Tests | `button_tests.blood` and `button_recipe_tests.blood`, beside the files they test |
| Docs | [`docs/components/button/`](button/README.md) |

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
- A link or a button shows a hand, as in Mantine: call `v.cursor(.Pointer)` after `v.on_click`, unless it is disabled.
- For a disabled component, still call `v.on_click`, then `v.describe(ui.DISABLED, "")`. Clicks and focus are blocked, and screen readers still announce it.
- Text inside a clickable component becomes its spoken name. Fully transparent text doesn't count.
- A component with no visible text must ask for a label in its constructor, as ActionIcon does, and give it to `v.describe_label` after closing the button.
- If a component also accepts custom content, add `build_content`, with the block as the last argument. Blood rejects passing one block through another, so open the containers in one function and close them in a second, as `open_frame` and `close_frame` do. The same goes for blocks that use local variables in a function generic over `M`.

- Never give `v.describe` text to a button that takes its name from its content: the text replaces the name.

### Layout

- `ui` has no percentages or wrapping. A component that needs to know a size must be told it, as `Group.build_wrapped` is.
- To overlap something to the left or right, or hang over that edge, call `v.margin_x` with a negative number straight after closing it, as Blockquote does. There is no such margin upwards or downwards.
- For something that changes with the window's width, keep a `raikou.core.Responsive` and read it with `.at(v.width())`. `v.width()` makes `ui` draw again when the window is resized, and `v.vp()` doesn't.

### Arrow keys

Only the app can move the keyboard focus, so there are two ways to support arrow keys:

- **A few separate controls**, as in Tabs, SegmentedControl and Accordion: each control is clickable, and an arrow key sends the id of the next one. The app passes it to `raikou.widgets.move_focus(id, mut cmds)`.
- **A list**, as in Table and Tree: the whole list is one control, and `ListState` says which row is chosen. The app keeps the state and replaces it with each one it is sent. A new kind of list should use `ListState` too, for the wheel, scrollbar and keyboard.

### Motion

- Use `ui`'s own: `transition`, `fade_enter` and `fade_exit` on a style, or `v.spring` for a number that `draw` needs. No timers or animation code of our own.
- `ui` handles reduced motion for all of these. Anything that moves by itself must check `theme.reduced_motion`.
- An app follows the system setting by passing `raikou.system.motion_pref()` to its window and setting `reduced_motion` on its themes. See `examples/gallery/main.blood`.
- Add each new component to the page in `polish_tests.blood`. It checks that the window goes idle, that controls have names, and that text is readable in both themes.

### Anything that floats

`ui` cuts a panel off at the edge of a scroll area, so everything that floats is drawn last, over the whole window, from one value the app owns:

```blood
impl raikou.widgets.OverlayMsg for Msg {
    fn from_overlay(_name: str, move change: raikou.widgets.OverlayChange<Msg>) -> Msg { .Over { change } }
}

pub struct State { pub over: raikou.widgets.Overlays<Msg> = raikou.widgets.overlays<Msg>("main") }

// In `on`:
.Over { change } => s.over.apply(change, mut cmds)

// In `draw`:
raikou.widgets.window_root(mut v) { mut v =>
    raikou.widgets.button<Msg>("Filters").build(mut v, "filters", t)
    raikou.widgets.trigger<Msg>().opens("filters").tooltip("Narrow the list").attach(mut v, "filters", s.over)

    raikou.widgets.popover("filters").build(mut v, t, s.over) { mut v => ... }
    s.over.build(mut v, t)
}
```

- `window_root` holds the whole window. Draw the page first, then popovers, modals and drawers, then call `Overlays.build`.
- `trigger` goes straight after the control it belongs to, with the same key. It opens a popover, modal, menu or context menu, and shows a tooltip or a hover card.
- Select, Combobox, MultiSelect, Autocomplete and MenuBar take the `Overlays` as the last argument of `build`.
- A panel over a dimmed window starts with `open_dialog` and ends with `close_dialog`, as Modal and Drawer do.
- A new floating component should add a kind of `Layer`, not its own state, so that Escape, outside clicks and returning focus keep working the same way.
- A tooltip, a HoverCard and Autocomplete's list are the exceptions. They leave the page usable, so they aren't layers, and each has its own field in `Overlays`.
- Anything with `on_click` or `on_input` is a Tab stop, and a press on it takes the keyboard. If a field should keep the keyboard, give it back with `cmds.focus`, as Autocomplete's list does.

## 6. Tests

- **Recipe:** the right theme colours for each variant and state.
- **Widget:** messages from the mouse and the keyboard, nothing sent when disabled, the size, and what a screen reader is told (`w.a11y.node(id)`).

Then add it to `examples/gallery/gallery.blood` and look at it in both themes. Give it a page in `examples/playground/panels` too, listed in `app.blood` and `samples.blood`.

## 7. Docs

Each component has a folder here, named like its source file:

- `README.md`: what it does, an example, every option, and what the app must do.
- `develop.md`: its files, what it uses, what uses it, and what to watch out for.
- `tbd.md`: what isn't done, sorted as the [main list](tbd.md) explains.

Then add or change its row in the [map](README.md), and the component's gap in the [comparison](../comparison.md).

`scripts/check_docs.sh` fails if a folder, row or option is missing, or if "Uses" and "Used by" don't match the code. It can't tell whether a description is still true.

## Before a commit

```sh
blood check
blood test
blood lint
sh scripts/check_layers.sh
sh scripts/check_docs.sh
blood run gallery.main
```

To save the gallery as an image without opening a window:

```sh
blood build gallery.main -o /tmp/gallery
/tmp/gallery --headless-render /tmp/gallery.png --frames 4
```

## Where code goes

| Package | Holds | May use |
|---|---|---|
| `crates/raikou-core` | Sizes, lengths, and sums that draw nothing | nothing |
| `crates/raikou-style` | Themes, palettes and recipes | core |
| `crates/raikou-system` | macOS settings, and files dropped from Finder. Optional for apps | nothing |
| `crates/raikou-widgets` | Every component | core, style |
| `crates/raikou-playground` | The playground's shell | core, style, widgets |
| `examples` | The gallery, the playground, and the file picker and drag and drop examples | everything |

Blood doesn't enforce this. `scripts/check_layers.sh` does.

## Option types

| Type | Values | In |
|---|---|---|
| `ControlSize` | `.Xs`, `.Sm`, `.Md`, `.Lg`, `.Xl` | `crates/raikou-core/size.blood` |
| `Length` | `.Hug`, `.Fill`, `.Fixed` | `crates/raikou-core/size.blood` |
| `Hue` | `.Primary`, `.Dark`, `.Gray`, `.Red`, `.Pink`, `.Grape`, `.Violet`, `.Indigo`, `.Blue`, `.Cyan`, `.Teal`, `.Green`, `.Lime`, `.Yellow`, `.Orange` | `crates/raikou-style/palette.blood` |
| `Variant` | `.Filled`, `.Light`, `.Outline`, `.Subtle`, `.Transparent`, `.White`, `.Default`, `.Gradient` | `crates/raikou-style/button_recipe.blood` |
| `BadgeVariant` | `.Filled`, `.Light`, `.Outline`, `.Dot`, `.Transparent`, `.White`, `.Default`, `.Gradient` | `crates/raikou-style/badge_recipe.blood` |
| `FieldVariant` | `.Default`, `.Filled`, `.Unstyled` | `crates/raikou-style/field_recipe.blood` |
| `ChoiceVariant` | `.Filled`, `.Light`, `.Outline` | `crates/raikou-style/choice_recipe.blood` |
| `AccordionVariant` | `.Default`, `.Contained`, `.Filled`, `.Separated` | `crates/raikou-style/accordion_recipe.blood` |
| `TabsVariant` | `.Default`, `.Outline`, `.Pills` | `crates/raikou-style/tabs_recipe.blood` |
| `Underline` | `.Hover`, `.NotHover`, `.Always`, `.Never` | `crates/raikou-style/anchor_recipe.blood` |
| `TextWeight` | `.Light`, `.Regular`, `.Medium`, `.Semibold`, `.Bold` | `crates/raikou-style/label_recipe.blood` |
| `TextTone` | `.Body`, `.Muted`, `.Colored`, `.Exact` | `crates/raikou-style/label_recipe.blood` |
| `Heading` | `.H1`, `.H2`, `.H3`, `.H4`, `.H5`, `.H6` | `crates/raikou-core/heading.blood` |
| `Side` | `.Top`, `.Bottom`, `.Left`, `.Right` | `crates/raikou-core/placement.blood` |
| `Align` | `.Start`, `.Center`, `.End` | `crates/raikou-core/placement.blood` |
| `SlideAlign` | `.Start`, `.Center`, `.End` | `crates/raikou-core/slides.blood` |
| `Fit` | `.Cover`, `.Contain`, `.Stretch` | `crates/raikou-core/fit.blood` |

`.Fixed` takes points, as in `.Fixed(240.0)`. Sizes in points:

| | `Xs` | `Sm` | `Md` | `Lg` | `Xl` |
|---|--:|--:|--:|--:|--:|
| Height of buttons and inputs | 30 | 36 | 42 | 50 | 60 |
| Text | 12 | 14 | 16 | 18 | 20 |
| Icons | 14 | 16 | 18 | 20 | 22 |
| Gaps and padding | 10 | 12 | 16 | 20 | 32 |
| Corner radius | 2 | 4 | 8 | 16 | 32 |
| Window width for a breakpoint | 576 | 768 | 992 | 1200 | 1408 |
