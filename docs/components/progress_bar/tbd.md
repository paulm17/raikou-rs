# ProgressBar: still open

What the marks mean, and what applies to every component, is in the [main list](../tbd.md).

## Blocked by Blood

- Screen readers call it an image or a group, because Blood has no role for progress.
- Animated stripes fade in and out instead of moving along, because `ui` can't move the dashes of a line. The window redraws constantly while it is there, which uses about 11% CPU.
- An upright bar needs its height in points.
