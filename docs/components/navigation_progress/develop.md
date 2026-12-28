# Changing NavigationProgress

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/navigation_progress.blood`
- Look: `crates/raikou-style/progress_bar_recipe.blood`
- Tests: `crates/raikou-widgets/navigation_progress_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Tests of its look and sums: `crates/raikou-core/progress_tests.blood`, `crates/raikou-style/choice_recipe_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/navigation_progress_panel.blood`

## Uses

- [ProgressBar](../progress_bar/develop.md): `draw_bar`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-core/progress.blood`: `next_progress`
- `crates/raikou-style/progress_bar_recipe.blood`: `navigation_progress_recipe`. Also used by progress_bar

## Watch out for

- `ui` can't cancel a timer, so each tick carries a `turn` and old ones are ignored.
- Once finished or stopped, the window must go idle.
- How far it moves is worked out in `crates/raikou-core/progress.blood`, and its look is in `progress_bar_recipe.blood`.

## Inside the file

- `NavProgress.advance`: Moves one stop on. The timer rests once the bar has come as far as it can.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
