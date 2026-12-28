# Spotlight

A search field over the page that finds and runs the app's actions. It opens with Cmd+K, or Ctrl+K outside the Mac.

Draw it inside `window_root`, after the page. Draw it while it is closed too, since that is what listens for the shortcut:

```blood
raikou.widgets.spotlight<Msg>("actions", [
    raikou.widgets.spotlight_action<Msg>("Home").description("Go to the start page").icon("house").on_click(.GoHome)
    raikou.widgets.spotlight_action<Msg>("Settings").keywords(["preferences"]).group("App").on_click(.OpenSettings)
]).build(mut v, t, s.over)
```

**Source:** `crates/raikou-widgets/spotlight.blood` · **Knitted:** uses 5 other widget files, used by none

## Example

```blood
raikou.widgets.button<Msg>("Find an action").build(mut v, "button", t)
raikou.widgets.trigger<Msg>().opens_spotlight("find").attach(mut v, "button", s.floats)
// Directly inside window_root. Each action is a raikou.widgets.spotlight_action<Msg>("Home"):
raikou.widgets.spotlight("find", actions())
    .build(mut v, t, s.floats)
s.floats.build(mut v, t)
```

`t` is the theme, `s` the app's state and `v` the view. `s.floats` is the app's `Overlays`.

## What the app must do

- `Overlays` and `window_root`. Draw it while it is closed too, since that is what listens for the shortcut.

## Made with

- `spotlight_action(label: str) -> SpotlightAction<M>`
- `spotlight(name: str, move actions: Vec<SpotlightAction<M>>) -> Spotlight<M>`: `name` is the one for `trigger().opens_spotlight(name)` and `Overlays.open_spotlight`.

## Options of SpotlightAction

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `description` | `words: str` | none | Small text under the label. It is searched too. |
| `icon` | `symbol: str` | none | An SF Symbol before the label. |
| `right_text` | `words: str` | none | Text at the right, such as "⌘,". It is only shown: the app still has to listen for the keys. |
| `keywords` | `words: [str]` | none | Words that find the action without being shown. |
| `group` | `name: str` | none | Puts the action under this heading, with the others that have the same one. |
| `on_click` | `message: M` | none | The message a click, Space or Enter sends. |

## Options of Spotlight

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `placeholder` | `words: str` | `"Search"` | Faint text shown while it is empty. |
| `nothing_found` | `words: str` | `"Nothing found"` | Shown when no action matches. |
| `limit` | `most: u64` | no limit | The most actions to show at a time. |
| `width` | `pt: f32` | `600.0` | Width in points. It never grows past the window. |
| `max_height` | `pt: f32` | `400.0` | Its greatest height in points, after which the actions scroll. |
| `shortcut` | `letter: Option<u32>` | `.Some('k')` | The lowercase letter that opens and closes it with Cmd or Ctrl, or `.None` for no shortcut. |
| `mark_matches` | `on: bool` | off | Colours the searched letters in each label. |

## What `Overlays` can do

- `open_spotlight(mut o: Overlays<M>, name: str, mut cmds: ui.Cmds<M>)`: Opens the Spotlight with this name from the app's own code.

## Drawing it

- `build(mut v: ui.View<M>, t: Theme, o: Overlays<M>)`

## Screen readers

A search field, then a button for each action.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
