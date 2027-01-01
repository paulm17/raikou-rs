# Changing Fieldset

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/fieldset.blood`
- Look: `crates/raikou-style/fieldset_recipe.blood`
- Tests: `crates/raikou-widgets/inputs_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/fieldset_panel.blood`

## Uses

- [Label](../label/develop.md): `label`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/fieldset_recipe.blood`: `FieldsetVariant`, `fieldset_recipe`

## Watch out for

- A line in the frame's own colour hides the edge behind the name, so it also works on a card.
- `disabled` marks the box around the fields, which `ui` applies to everything in it. LoadingOverlay does the same.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
