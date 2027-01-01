# Persona

A person, with their picture, name, a few details and whether they can be reached.

**Source:** `crates/raikou-widgets/persona.blood` · **Knitted:** uses 1 other widget file, used by none

## Example

```blood
raikou.widgets.persona("Ada Lovelace")
    .line("Mathematician")
    .presence(.Available)
    .build(mut v, "ada", t)
```

`t` is the theme, `s` the app's state and `v` the view.

## Made with

- `persona(name: str) -> Persona`

## Options

| Option | Takes | Starts as | What it does |
|---|---|---|---|
| `line` | `words: str` | none | A quieter line under the name, such as a job or a place. Call it again for more, up to three. |
| `avatar` | `move avatar: Avatar` | made from the name | Another avatar than the one made from the name, such as one with a picture. It gets the persona's size. |
| `presence` | `presence: Presence` | `.None` | The dot on the avatar. |
| `out_of_office` | nothing | off | Out of the office as well, which makes the dot a ring with an arrow. |
| `presence_label` | `words: str` | the name of the state, in English | What a screen reader says for the dot, in another language for example. |
| `presence_loading` | `loading: bool` | off | A halo around the dot that comes and goes, while the state is being fetched. The window redraws all the time while it is there. |
| `presence_only` | nothing | off | Draws the dot instead of the avatar. |
| `size` | `size: ControlSize` | `.Md` | The size. |
| `text_place` | `place: PersonaText` | `.After` | Where the words are: after the avatar, before it, or below it. |
| `centered` | nothing | off | Centres the lines of text. |

## Drawing it

- `build(mut v: ui.View<M>, key: str, t: Theme)`

## Screen readers

The name, the lines, and the state as an image, such as "Busy". The avatar is skipped, because the name is beside it.

## See also

[How to change it](develop.md) · [What is missing](tbd.md) · [Option types](../develop.md#option-types)
