# Popover: still open

What the marks mean, and what applies to every component, is in the [main list](../tbd.md).

## Blocked by Blood

- Its width is in points. An arrow can miss its control beside a panel much shorter than `expected_height`, because `ui` can't measure the panel first.
- Opened by a screen reader's press, it goes to the middle of the window, because Blood doesn't say where the control is.

## Undecided

- The page can't be used while it is open, the first outside click only closes it, and these rules can't be changed.
- The panel stays where it opened if the window is resized.
