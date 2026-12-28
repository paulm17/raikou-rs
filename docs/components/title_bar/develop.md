# Changing TitleBar

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/title_bar.blood`
- Look: `crates/raikou-style/title_bar_recipe.blood`
- Tests: none of its own
- Gallery: not shown
- Playground: no page of its own

## Uses

None.

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/title_bar_recipe.blood`: `TITLE_BAR_H`, `title_bar_recipe`

## Watch out for

- Leave the same space on both sides, so that the title is centred and clear of the window's buttons.
- The Mac handles dragging and double clicks, so don't put controls on it.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Update this folder and its row in the [map](../README.md).
