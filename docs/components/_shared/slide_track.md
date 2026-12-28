# slide_track

The row of slides under Carousel and Lightbox, in place of the Embla library. `SlideState` and `Slide` are public.

An internal part that several components share. Read the [rules for every component](../develop.md) first.

## Files

- Code: `crates/raikou-widgets/slide_track.blood`
- Tests: `crates/raikou-widgets/slide_track_tests.blood`

## Uses

None.

## Used by

- [Carousel](../carousel/develop.md): `Slide`, `SlideMsg`, `SlideRun`, `SlideState`, `close_slides`, `open_slide`, `open_slides`, `slide_run`
- [Lightbox](../lightbox/develop.md): `Slide`, `SlideMsg`, `SlideRun`, `SlideRun.key_target`, `SlideState`, `close_slides`, `follow_run`, `open_slide`, `open_slides`, `slide_run`

## Looks and sums it calls

- `crates/raikou-core/slides.blood`: `SlideLayout`, `Swipe`, `slide_land`, `slide_resist`. Also used by carousel, lightbox
- `crates/raikou-core/zoom.blood`: `Zoom`. Also used by lightbox

## Watch out for

- `ui` can't move a row sideways, but centres one that is too long. Room on one side pushes the row the other way.
- One spring both follows the finger and brings the row to rest, so nothing jumps on release.
- Call `slide_run` on every draw, or the row forgets where it was.
- `ui` drops the clicks of anything draggable. `Slide.on_click` sends them itself.
- The sums are in `crates/raikou-core/slides.blood`, which has its own tests.

## What apps can call

- `slides`
- `SlideState.go_to`: Goes to a slide. An index past the last one means the last.
- `SlideState.apply`
- `Slide.on_click`: Makes the control just drawn send `message` when it is clicked, and move the slides when it is dragged. Use it for a button in a slide in place of the button's own `on_click`, which would keep drags to itself.

## Inside the file

- `slide_run`: Works out this draw. Call it on every draw, or the row forgets where it was.
- `follow_run`: A row that only follows: it keeps slide `index` as near the middle as the ends allow.
- `SlideRun.along`: The part of a position that lies along the row.
- `open_slides`: Opens the frame, which is `across` points the other way. Then draw each slide from `run.first` to `run.last` between `open_slide` and `v.end`, call `close_slides`, and give `v.on_input` to `SlideRun.reply`.
- `SlideRun.lead`: The room needed before the row, or after it if negative.
- `SlideRun.reply`: Answers the frame's own events: drags that start on no control, sideways scrolling, and the arrow keys after a click.
- `SlideRun.key_target`: Where a key takes the row.
- `SlideRun.keys`: Lets the control just drawn move the row with the same keys, while it has the keyboard.

## After a change

- Run the tests of everything under "Used by", then the usual checks.
- Look at each of them in the gallery, in both themes.
- Update this page and the [map](../README.md).
