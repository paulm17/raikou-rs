# Label: still open

What the marks mean, and what applies to every component, is in the [main list](../tbd.md).

## To do

- Wrapped lines sit closer together than Mantine's, because Blood 0.0.25 ignored a custom line height on the Mac. 0.0.26 fixed that, so `text_style` in `crates/raikou-style/label_recipe.blood` can now use one. Every component with text needs looking at afterwards.

## Blocked by Blood

- A shortened text ends in "…" only if it is one line.
- The text can't be selected.

## Undecided

- No gradient text, and no mixed styles in one text.
