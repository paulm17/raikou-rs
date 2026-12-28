# Changing UnstyledButton

Read the [rules for every component](../develop.md) first. What it does is in the [README](README.md).

## Files

- Code: `crates/raikou-widgets/unstyled_button.blood`
- Tests: `crates/raikou-widgets/small_buttons_tests.blood`; and `crates/raikou-widgets/polish_tests.blood`
- Gallery: `examples/gallery/gallery.blood`
- Playground: `examples/playground/panels/unstyled_button_panel.blood`

## Uses

None.

## Used by

- [Anchor](../anchor/develop.md): `UnstyledButton`, `close_unstyled`, `open_unstyled`

## Watch out for

- `open_unstyled` and `close_unstyled` are what Anchor is built from. Blood rejects passing a block through another block, hence the pair.
- A disabled one looks the same. Dimming is the caller's job.

## Inside the file

- `open_unstyled`: What is drawn next, until `close_unstyled`, is the button's content.

## After a change

- Run `blood check`, `blood test`, `blood lint`, `scripts/check_layers.sh` and `scripts/check_docs.sh`.
- Look at everything under "Used by" in the gallery, in both themes.
- If its playground page's code changed, run `blood run playground.write_samples.main`.
- Update this folder and its row in the [map](../README.md).
