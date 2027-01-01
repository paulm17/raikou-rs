# Changing Persona

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/persona.blood`
- Look: `crates/raikou-style/avatar_recipe.blood`
- Look: `crates/raikou-style/persona_recipe.blood`
- Tests: `crates/raikou-widgets/display_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/avatar_recipe_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/persona_panel.blood`

## Uses

- [Avatar](../avatar/develop.md): `Avatar`, `avatar`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/avatar_recipe.blood`: `avatar_size`
- `crates/raikou-style/persona_recipe.blood`: `Presence`, `PresenceLook`, `persona_gap`, `persona_text`, `presence_name`, `presence_recipe`, `presence_size`

## Watch out for

- The dot is drawn on a canvas, with an edge in the page's colour. On a card of another colour that edge shows.
- The avatar's own size is replaced by the persona's.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
