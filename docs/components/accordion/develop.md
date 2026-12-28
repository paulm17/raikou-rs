# Changing Accordion

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/accordion.blood`
- Look: `crates/raikou-style/accordion_recipe.blood`
- Tests: `crates/raikou-widgets/structure_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/structure_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/accordion_panel.blood`

## Uses

- [Collapse](../collapse/develop.md): `appearing`
- [Icon](../icon/develop.md): `icon`
- [Tabs](../tabs/develop.md): `step_index`

## Used by

- [Burger](../burger/develop.md): `PI`
- [NavLink](../nav_link/develop.md): `turned_chevron`

## Looks and sums it calls

- `crates/raikou-style/accordion_recipe.blood`: `AccordionState`, `AccordionVariant`, `accordion_item_recipe`, `accordion_recipe`

## Watch out for

- Call `multiple` before `on_change`, which builds the message for each item.
- `turned_chevron` is also NavLink's arrow, and Burger uses `PI`.

## Inside the file

- `Accordion.after`: What is open after a press on item `index`.
- `chevron`: Points down, and turns over as it becomes `over`.
- `turned_chevron`: An arrow that points down at 0, up at 1 and right at -0.5, and turns when that changes.
- `turn`: A point on Mantine's 15 by 15 chevron, given from its middle, turned and scaled to `size`.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
