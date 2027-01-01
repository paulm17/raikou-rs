# Changing Icon

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/icon.blood`
- Look: `crates/raikou-style/icon_recipe.blood`
- Look: `crates/raikou-style/label_recipe.blood`
- Tests: `crates/raikou-widgets/primitives_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-style/label_recipe_tests.blood`, `crates/raikou-style/surface_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`, `examples/gallery/more.blood`
- Playground: no page of its own

## Uses

None.

## Used by

- [Accordion](../accordion/develop.md): `icon`
- [ActionIcon](../action_icon/develop.md): `icon`
- [Alert](../alert/develop.md): `icon`
- [Badge](../badge/develop.md): `icon`
- [Blockquote](../blockquote/develop.md): `icon`
- [Breadcrumbs](../breadcrumbs/develop.md): `icon`
- [Button](../button/develop.md): `icon`
- [Carousel](../carousel/develop.md): `icon`
- [Checkbox](../checkbox/develop.md): `icon`
- [Chip, ChipGroup](../chip/develop.md): `icon`
- [Dropzone](../dropzone/develop.md): `icon`
- [EmptyState](../empty_state/develop.md): `icon`
- [FileInput](../file_input/develop.md): `icon`
- [Lightbox](../lightbox/develop.md): `icon`
- [List](../list/develop.md): `icon`
- [MultiSelect](../multi_select/develop.md): `icon`
- [NavLink](../nav_link/develop.md): `icon`
- [Notification](../notification/develop.md): `icon`
- [overlay_list](../_shared/overlay_list.md): `icon`
- [Pagination](../pagination/develop.md): `icon`
- [Pill](../pill/develop.md): `icon`
- [Radio](../radio/develop.md): `icon`
- [Rating](../rating/develop.md): `icon`
- [SegmentedControl](../segmented_control/develop.md): `icon`
- [Select](../select/develop.md): `icon`
- [Sortable](../sortable/develop.md): `icon`
- [Spotlight](../spotlight/develop.md): `icon`
- [Stat](../stat/develop.md): `icon`
- [Stepper](../stepper/develop.md): `icon`
- [Switch](../switch/develop.md): `icon`
- [Tabs](../tabs/develop.md): `icon`
- [TagsInput](../tags_input/develop.md): `icon`
- [ThemeIcon](../theme_icon/develop.md): `icon`
- [Timeline](../timeline/develop.md): `icon`
- [Toggle](../toggle/develop.md): `icon`
- [Tree](../tree/develop.md): `icon`

## Looks and sums it calls

- `crates/raikou-style/icon_recipe.blood`: `icon_recipe`
- `crates/raikou-style/label_recipe.blood`: `TextTone`. Also used by anchor, highlight, label, title. Its functions are also called by the recipes of anchor, icon, title

## Watch out for

- Most components draw their icons with it, so a change here is seen almost everywhere.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- Update this folder and its row in the [map](../README.md).
