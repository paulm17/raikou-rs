# Changing NativeSelect

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/native_select.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Tests: `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/field_recipe_tests.blood`
- Gallery: `examples/gallery/basics.blood`
- Playground: `examples/playground/panels/native_select_panel.blood`

## Uses

- [overlays](../_shared/overlays.md): `OverlayMsg`, `Overlays`
- [Select](../select/develop.md): `Select`, `select`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/field_recipe.blood`: `FieldVariant`

## Watch out for

- It is a Select inside, and its rows include the headings. `on_change` and `selected` leave them out.
- The Mac's own pop-up menu isn't used, because `ui` can't open one.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
