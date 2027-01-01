# Changing Dropzone

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/dropzone.blood`
- Files from macOS: `crates/raikou-system/drop.blood` and `crates/raikou-system/mac/drop.m`
- Look: `crates/raikou-style/drop_recipe.blood`
- Tests: `crates/raikou-widgets/dropzone_tests.blood`; and `crates/raikou-system/drop_tests.blood`
- Tests of its look: `crates/raikou-style/drop_recipe_tests.blood`
- Gallery: not shown
- Playground: no page of its own. `examples/drag_drop` shows it

## Uses

- [Icon](../icon/develop.md): `icon`
- [Label](../label/develop.md): `label`

## Used by

None.

## Looks and sums it calls

- `crates/raikou-style/drop_recipe.blood`: `DropLookState`, `dropzone_recipe`. Also used by sortable

## Watch out for

- macOS sends no mouse moves while files are dragged. `drop.m` posts them to Blood itself with `blood_ui_post_event`, so that `ui` finds the control under the files. That is why the zone follows the mouse all the time, not only during a drag: a quick drop then still finds its zone.
- `drop.m` lays a clear view over Blood's window, which takes the files and lets clicks through.
- `drop.m` is adapted from UniDragAndDropForMac (MIT) and GLFW (zlib). Keep both licenses at the end of the file.

## After every Blood update

**Try a real drop from Finder on `examples/drag_drop` after each update of Blood.** The tests can't notice if this breaks. It last worked on Blood 0.0.30, with a real drop.

`drop.m` relies on three things in Blood's Mac window that it doesn't promise to keep:

- Its view has a property called `shellHandle`. If that is renamed, files are refused without any error, and everything else keeps working.
- `blood_ui_post_event` exists. If it is removed or renamed, apps that use `raikou.system` don't build.
- In that function, kind 3 is a mouse move, in sixteenths of a point. If that changes, files arrive but the wrong zone lights up, or none.

They are all in `mac/shell_mac.m` of Blood's `ui` package.

## Replacing drop.m with Blood's own

`drop.m` is only needed until Blood delivers dropped files itself, which is asked for in [Blood issue 166](https://github.com/anomalyco/blood/issues/166). Blood's version can replace it once it does all of this on macOS:

- Accepts files and folders from Finder, several at once, and gives their full paths as text.
- Refuses drags that hold no files.
- Says when files come over the window, when they leave, and when they are dropped.
- Says where they are during the drag and at the drop, or which control they are over, so that the right zone lights up and gets them. A quick drop must find its zone too.
- Wakes the app's loop, so that the zone lights up at once.
- Leaves clicks, typing and resizing as they are.

Then:

1. Remove `mac/drop.m`, `drop.blood` and `drop_tests.blood` from `crates/raikou-system`, the drop functions from its `other/settings.c`, and `mac/drop.m` from its `package.blood`.
2. Feed `DropState` from Blood's events, in Dropzone itself if they reach `v.on_input`.
3. Change `examples/drag_drop`, `examples/open_file` and these pages to match.
4. Drop real files from Finder on both examples.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Drop files from Finder on `examples/drag_drop`. No test does a real drag.
- Update this folder and its row in the [map](../README.md).
