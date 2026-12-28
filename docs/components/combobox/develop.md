# Changing Combobox

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Part of

- [Select](../select/develop.md): it has no file of its own. What that uses, and what uses it, is listed there.

## Files

- Code: `crates/raikou-widgets/select.blood`
- Look: `crates/raikou-style/action_icon_recipe.blood`
- Look: `crates/raikou-style/field_recipe.blood`
- Look: `crates/raikou-style/overlay_recipe.blood`
- Tests: `crates/raikou-widgets/overlays_tests.blood`
- Tests of its look and sums: `crates/raikou-style/action_icon_recipe_tests.blood`, `crates/raikou-style/field_recipe_tests.blood`, `crates/raikou-style/overlay_recipe_tests.blood`, `crates/raikou-style/pill_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/combobox_panel.blood`

## Watch out for

- It is a Select with `searchable` on. Matching is `MenuItem.matches`, and the search field is `search_input` in [overlay_list](../_shared/overlay_list.md).

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything listed under "Used by" on [Select](../select/develop.md).
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
