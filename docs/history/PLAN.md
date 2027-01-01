# Plan: rebuild the raikou UI layer in Blood

> Kept as the record of what was done. `COMPONENTS.md` is now [docs/components/develop.md](../components/develop.md), and `comparison.md` is [docs/comparison.md](../comparison.md). For what is still open, see [the main list](../components/tbd.md).

## Goal
- Rebuild raikou's 27 components and its playground in Blood, plus six new ones from Mantine (Paper, Title, ActionIcon, Badge, Tooltip and Modal), keeping the builder pattern: `button("Save").variant(.Filled).on_click(.Save).build(...)`.
- Reference for the component list, builder API and behaviour: `/Volumes/Data/Users/paul/development/src/github/raikou-deprecated/rustrepos/raikou` (called REF below). Read it, but don't edit it or translate it line by line.
- No Fyrox, no Skia, no Rust. Blood's own `pkg/ui` supplies the window, GPU drawing, layout, text, input and animation. We write only the layer above it.
- Reference for looks: the Mantine 9.9.2 copy in `/Volumes/Data/Users/paul/development/src/github/raikou/mantine` (called MANTINE below). It's React code, so take sizes, colours and states from it, not its structure.
- The code goes in `/Volumes/Data/Users/paul/development/src/github/raikou`, as a Blood **workspace** of separate library packages, divided like REF's `crates/` (see "Folder structure"). `~/.blood` is only the installed toolchain (v0.0.25), so never write there.

## Read first (for the thread doing the work)
- Load the `blood` skill, then run `blood guide ui`, `blood guide style` and `blood guide packages`.
- `pkg/ui` source is in `~/.cache/blood/v1/pkgs/76cd50b4243a…/`: `README.md`, `view.blood`, `slab/slab.blood` (`Style`, `Box`) and `kit/`.
- In REF: `crates/raikou-widgets/src/` (components), `crates/raikou-playground/src/lib.rs` and `examples/playground/` (playground).
- In MANTINE: `packages/@mantine/core/src/components/<Name>/` (each component's `.tsx` and `.module.css`), `packages/@mantine/core/src/core/MantineProvider/` (`default-theme.ts`, `default-colors.ts`, `default-css-variables.css`) and `packages/@docs/demos/src/demos/core/` (demos).

## Folder structure
raikou is a library. Apps such as the gallery and playground only use it, and no app code goes in the library packages. There is no top-level `src`.

```
raikou/
  workspace.blood            members: crates/*, examples/*
  crates/
    raikou-core/             sizes and lengths
    raikou-style/            theme, palettes, recipes       uses core
    raikou-widgets/          every component builder        uses core, style
    raikou-playground/       shell, preview, code panel     uses core, style, widgets
  examples/
    gallery/                 app: lists finished components
    playground/              app: the 28 panels (M9)
```

- Each folder has its own `package.blood`, named `raikou.core`, `raikou.style`, `raikou.widgets` and `raikou.playground`. The apps are named `gallery` and `playground`.
- A package may only use the ones listed beside it, and must name them in `deps`. Lower layers never use higher ones.
- In `raikou-widgets`, each component gets its own file and test file: `button.blood`, `button_tests.blood`. A component that needs three or more files gets a folder.
- Recipes live in `raikou-style`, one file per component, such as `button_recipe.blood`. Widgets call them and never choose colours themselves.
- Each package's namespace matches its name, so apps write `raikou.widgets.button(...)` and `raikou.style.Theme.dark()`. Blood has no re-exports, so there's no equivalent of REF's `raikou` facade crate.
- **Blood doesn't stop a package using one it hasn't declared** (tested: `core` could call `style` and `blood check` passed). `scripts/check_layers.sh`, given in M1b, catches it. Run it with the other checks at every milestone.
- Left out from REF: `raikou-anim` (`pkg/ui` animates), `raikou-demo` (`ui.app.run` opens windows) and the old Fyrox `app`.
- The split was tested on copies of the M1 files: after renaming namespaces, all 9 tests, the check and the lint passed.

## What changes from the Rust version
- **Callbacks become messages.** Blood can't store closures that capture state. `on_click` holds a message, and the app's `on` function updates the state.
- **No registry.** `ComponentRegistry`, `ComponentKind`, `BuildCx` and the `*Handlers` structs all go. `pkg/ui` routes the events.
- **No widget handles.** `draw` describes the UI from state each time it runs. To change a component, change the state; don't send it a message like `SetColor`.
- **Every component gets a recipe.** In REF only Button had one, and the rest picked colours by hand.
- **Children are a trailing block**, not a list of handles.

## The pattern every component follows
1. A struct `Name<M>` holding the options, with defaults. `M` is the app's message type.
2. A lowercase constructor, such as `button<M>(label)`.
3. One chained function per option. Each takes the builder by `move` and returns it.
4. A pure recipe function: theme + variant + colour + size + state in, `ui.Style` out.
5. `build(mut v, key, theme)`, which draws using the recipe and attaches messages and accessibility info.
6. A sibling `name_tests.blood`.

A cut-down Button and Stack in this shape compiled against the real `pkg/ui`. In a headless test, clicking Save sent its message and a disabled button sent nothing. Core of it:

```blood
pub struct Button<M> {
    pub label: str
    pub kind: Variant = .Filled
    pub disabled: bool = false
    pub click: Option<M> = .None
}
pub fn button<M>(label: str) -> Button<M> { Button { label: label.clone() } }
pub fn Button.variant<M>(move b: Button<M>, k: Variant) -> Button<M> { Button { kind: k, ..b } }
pub fn Button.on_click<M>(move b: Button<M>, move m: M) -> Button<M> { Button { click: .Some(move m), ..b } }

pub fn Button.build<M>(move b: Button<M>, mut v: ui.View<M>, key: str, t: Theme) {
    let st = v.style(button_recipe(t, b.kind))
    v.row(key, ui.Box { w: .Hug, h: .Fixed(36.0), align: .Center, justify: .Center, style: st }) { mut v =>
        v.label(b.label)
    }
    let Button { click, disabled, .. } = move b
    if !disabled {
        match move click { .Some(m) => v.on_click(move m), .None => {} }
    }
}
```

- Button's width is `.Hug`, so it sizes to its label plus the recipe's side padding. The height comes from `ControlSize`; the 36.0 above is only a stand-in.
- Components that report a value (checkbox, slider, select) store a non-capturing `fn(T) -> M`, such as `{ on => Msg.Checked(on) }`. Storing and calling one is also tested.
- Containers take `body: |mut ui.View<M>| -> ()` as the last argument of `build`.
- Anything that must survive between frames (open menu, highlighted row, scroll position) goes in a small public state struct the app owns, such as `SelectState`.
- `self` is a reserved word in Blood, so name the builder parameter `b`.

## Milestones
Each one ends with `blood test`, `blood check`, `blood lint` and (from M1b) `scripts/check_layers.sh` clean, plus something you can open and look at. Don't start the next until it does.

**Commit rule:** every milestone ends with its own commit, pushed to GitHub, with a message like `M3: Button`. Smaller commits along the way are fine. Never commit a milestone while its tests, check or lint are failing.

### Prerequisite: GitHub (before anything else)
- The `gh` command wasn't found on this Mac. Ask Paul to do one of these: create an empty **private** repository named `raikou` on github.com (no README) and share its URL, or install `gh` and run `gh auth login`. Don't install it for them.
- In the `raikou` folder, run `git init` with a `main` branch.
- Add `mantine/` to `.gitignore` before the first commit. It's a 442 MB third-party copy with its own git history, used only for reference, and it stays on disk. The existing `.gitignore` already covers build output.
- Check `git status` to confirm that only our own files will be committed, then commit them as the starting point.
- Connect the private GitHub repository as `origin` and push `main`. If a `raikou` repository already exists with content in it, ask Paul instead of overwriting it.
- **Done when:** the starting commit is visible on GitHub and `git status` is clean. No UI code before this.

### M0: Project and first window
- (Done as a single package. M1b corrects the structure.)
- Add the `ui` dependency with `allow_ffi` and the `blood_ui_live_relayout_cb` callback, and `ui.app` with `allow_ffi`, then lock both. `ui.app.run` opens the window.
- **Done when:** a real window opens showing one line of text, and a headless test passes.

### M1: Values and theme (nothing drawn)
- `ControlSize` (heights, padding, font and icon sizes from MANTINE), `Length`, spacing and radius scales. Use `ui.Color` and `ui.Insets` directly instead of making our own.
- `Length` maps to `.Fill`, `.Hug` and `.Fixed`. `pkg/ui` has no percent size, so leave percent out at first.
- `Theme` as a plain struct with named fields (`accent`, `text_muted`, `border`…), so a mistyped token is a compile error. Light and dark values from MANTINE.
- Colour palettes with 10 shades each, from MANTINE's `default-colors.ts`, plus a primary colour the app can swap for its own brand palette. `accent` comes from the primary colour.
- A `color` option for components that take one, such as `button("Delete").color(.Red)`. Without it, they use the primary colour. Recipes pick the shade for light or dark.
- **Done when:** tests cover the size ladder, both themes, a swapped primary colour and a per-component colour.

### M1b: Split into library packages (do this now, before M2)
- Create the workspace above. Move the `toolchain` pin into `workspace.blood`, remove the root `package.blood`, and run `blood pkg lock`.
- Use `git mv` so history is kept: `src/theme/size*.blood` to `crates/raikou-core/`, the other `src/theme/` files to `crates/raikou-style/`, and `src/gallery/` and `src/main.blood` to `examples/gallery/`.
- The gallery's namespace becomes `gallery` and its entry `gallery.main`. Core files change to `namespace raikou.core` and style files to `namespace raikou.style`. Update the names they and their tests use, such as `raikou.core.ControlSize`.
- Create `raikou-widgets` with its first component, Label, and have the gallery use it. Create `raikou-playground` in M9, not now.
- Add `.DS_Store` to `.gitignore`.
- Add `scripts/check_layers.sh` (tested on a clean copy and on a deliberate violation):

```sh
#!/bin/sh
# Fails if a library package uses a layer above it. Blood does not check this itself.
cd "$(dirname "$0")/.." || exit 2
bad=0
deny() {
    [ -d "crates/$1" ] || return 0
    if grep -rnE --include='*.blood' "$2" "crates/$1"; then
        echo "crates/$1 uses a layer above it" >&2
        bad=1
    fi
}
deny raikou-core '(raikou\.(style|widgets|playground)|gallery|playground)\.'
deny raikou-style '(raikou\.(widgets|playground)|gallery|playground)\.'
deny raikou-widgets '(raikou\.playground|gallery|playground)\.'
deny raikou-playground '(^|[^.a-z_])(gallery|playground)\.'
exit $bad
```

- **Done when:** `src` is gone, the existing tests and the layer check pass, `blood run gallery.main` opens the same window, and it's committed as `M1b: Split into library packages`.

### M2: Basic primitives
- Label, Title (new, heading levels 1 to 6), Box, Paper (new: background, border, radius and shadow), Stack (vertical and horizontal), Group, Divider (new), Icon, Image and ThemeScope, which just passes a different theme to its block.
- **Done when:** the gallery shows them nested, in light and dark.

### M3: Button, the reference component
- Variants and the five sizes (xs to xl) from MANTINE's Button. Leave the gradient variant until M8. Also hover, pressed, focus, disabled, loading, custom content, default (Enter) and cancel (Escape).
- LoadingIndicator comes first, since the loading state needs it.
- Write the six pattern steps into `COMPONENTS.md`, using Button as the example.
- **Done when:** you've approved how Button looks and reads. Every later component copies it, so this is the main review point.
- After that approval, add ActionIcon (new, an icon-only button that needs an accessibility label) and Badge (new), both using Button's pattern. M3 ends when they're in the gallery with tests.

### M4: Simple controls
- Checkbox (including indeterminate), Switch, Radio, RadioGroup and ProgressBar.
- Switch follows REF's `switch_plan.md`, which already copies Mantine: five sizes, label side, description, error and a sliding thumb.
- **Done when:** each works by mouse and by keyboard, in tests and in the gallery.

### M5: Dragging and typing
- Slider, ScrollArea, TextInput, TextArea and StepInput, with one shared field frame for border, focus and error.
- Use `pkg/ui`'s own text editing (`v.text_field`, `v.editor`). Don't write a text editor.
- **Done when:** a small form can be filled in using only the keyboard.

### M6: Things that float
- Popover first, then Tooltip (new), Select, Combobox, MenuBar and ContextMenu on top of it.
- Modal (new) after those: it dims the background, keeps keyboard focus inside, closes on Escape or an outside click, and returns focus to where it was.
- Settle these once, in Popover: placement near window edges, click outside to close, Escape, and where focus returns.
- **Done when:** a select inside a scroll area inside a popover opens, picks and closes correctly, a tooltip shows on hover and on keyboard focus, and Tab can't leave an open modal.

### M7: Structured components
- Accordion, Tabs, Table and Tree, with arrow-key navigation.
- Large tables and trees draw only their visible rows, using `v.list`.
- **Done when:** a 10,000-row table scrolls smoothly.

### M8: Polish across everything
- Motion using `pkg/ui` transitions, respecting reduced motion. No tween engine of our own.
- Accessibility: every control has a name, role and state. `pkg/ui` has few built-in roles, so list any that don't fit.
- Redraw check, since constant redrawing is what sank the earlier attempts: an idle window must draw no new frames.
- **Done when:** the idle test passes and every component has been checked in both themes.

### M9-pre: Pieces the playground needs
- SegmentedControl (new): a few options side by side with one always chosen, such as Left/Right.
- Slider marks: dots on the track, so that a size slider can snap to xs–xl.
- Accordion: chevron size, and an option to turn off its rotation.
- Tree: coloured icons.
- **Done when:** each is tested, in the gallery and checked in both themes. It gets its own commit, before M9.

### M9: Playground
- The reusable shell goes in `crates/raikou-playground`; the app and its panels go in `examples/playground`.
- Build the shell from our own components: sidebar, preview, controls and code panel. If something is awkward to build, fix the library, not the playground.
- Do the Button panel end to end first, then the other 21 from REF's `examples/playground/src/panels/`, then six new ones: Paper, Title, ActionIcon, Badge, Tooltip and Modal.
- Leave out TextArea, which was skipped in M5. Add a page for SegmentedControl from M9-pre, which keeps the total at 28.
- Each panel has its own state, messages, `draw`, `on` and `code(state)`. `v.scope` maps panel messages to app messages.
- The code panel shows the exact Blood builder code for the current settings. Compile a sample per panel in tests so it can't go stale.
- Add a light/dark switch and a search box for the sidebar.
- Add a title bar across the top of the window, as a library component (TitleBar). `ui` leaves that strip for the app to draw, so without it the Mac's window buttons cover the content.
- **Done when:** all 28 panels work, and changing any control updates both the preview and the code.

### M10: Missing Mantine components and options

- In order of dependence. Each step below gets its own commit; the last is `M10: Missing components`.

- **Rules for every step:** follow `COMPONENTS.md`: recipe, builder, tests for both, a gallery entry and a playground page. Existing defaults must keep drawing what they draw now. Finish with `blood check`, `blood test`, `blood lint` and `scripts/check_layers.sh` clean.

1. **Label:** weight, capitals, alignment, monospace face, truncation, and a line limit. Prove the line limit in a small test first, because `ui` may only be able to clip, without "…".
2. **Layout options:** maximum width on Box; then Flex (direction, gap, align, justify) over Stack.
3. **Group wrapping:** `ui` rows can't wrap, so a separate `build_wrapped` takes the available width and each child's width, and splits the children into rows. Plain `build` doesn't change.
4. **Containers:** Container (centred, five widths, fluid), then Card (Paper with padding, border and full-width sections).
5. **Small controls:** UnstyledButton, CloseButton (from ActionIcon), Anchor (from Label and UnstyledButton), and ActionIcon.Group (joined corners).
6. **Small displays:** ThemeIcon, then Avatar (picture, initials or icon).
7. **Button and Tabs:** compact button sizes; an icon or Badge at the right of a tab.
8. **TextInput:** right icon and read-only. Then DateInput, a typed `YYYY-MM-DD` field that checks the date; no calendar.
9. **Select and Combobox:** a clear button, using CloseButton's look. `on_clear` sends the message.
10. **Table cells:** a `build_content` version whose cells can hold any component, with rows as tall as their content. For tables drawn whole only.
11. **Tree rows:** custom row content, keeping the current keyboard and selection behaviour. Rows stay one fixed height.
12. **Grids:** SimpleGrid (equal columns), then Grid (12 columns with spans). Column counts can change at Mantine's window-width breakpoints.
13. **Alert:** title, icon, colour, variants and optional CloseButton. Needs steps 1, 5 and 6.
14. **Collapse:** shows or hides content with a fade. No height animation, for the same reason as Accordion.
15. **LoadingOverlay:** dims one container, shows LoadingIndicator and blocks clicks and Tab inside it.
16. **Pagination:** page numbers with gaps, previous and next, disabled, and a previous/next-only form. Needs step 5.
17. **Popover arrow:** points at the control, including after the panel flips sides.
18. **Drawer:** from any side, five sizes, title and CloseButton. Shares Modal's cover, Escape, focus and closing code. Needs step 5, and the overlay changes from step 17.
19. **AppShell:** header, side rail and main area, with rail width by breakpoint. Last, and its gallery example uses the earlier components together.

- **Done when:** every item is in the gallery and playground, checked in both themes, works by keyboard, and passes the idle and naming checks in `polish_tests.blood`. `MILESTONES.md` records what was added and any limits found.

- **Left out:** TextArea, DataTable (with sorting and paging inside tables), anything to do with scrolling (scrollbars, scroll position, taller rows in scrolling tables), text selection, rich text and Markdown, non-Apple icons, and replacements for React Flow, three.js, react-arborist and BlockNote. No React code is ported.

### M11: More missing Mantine components

Basic, working versions of six components that `comparison.md` lists as missing. PasswordInput and FileInput were planned too, but Paul chose to skip them. FileInput was built later, in M13-pre. Extra Mantine options can come later.

- Simplest first. Each step gets its own commit; the last is `M11: More missing components`.
- **Rules for every step:** the same as M10's.

1. **Skeleton:** a grey placeholder while content loads: width, height, radius, circle, and `visible` to swap in the real content. It pulses gently, and stays still with reduced motion. Measure the CPU use, because our spinning indicator already takes about 11%.
2. **Notification:** a card with a title, message, icon or colour bar, loading state, border and optional CloseButton. Builds on Alert. The app places it and removes it.
3. **Stepper:** numbered steps with a label and description, a tick on finished ones, horizontal or vertical, colour, size, and optional clicking on a step. The app draws the content of the current step, as with Tabs.
4. **PasswordInput (skipped):** a TextInput that shows dots, with an eye button to reveal the text. `ui` has no password mode, so prove this in a small test first: give the field dots and work out the real text from each change. Test typing, pasting, deleting in the middle and undo. While hidden, the text must not reach the clipboard or screen readers. If that can't be done safely, stop and tell Paul.
5. **HoverCard:** a Popover panel that opens on hover or keyboard focus, with open and close delays (`cmds.after`). It must not block the page as Popover does, and must stay open while the pointer moves from the control to the card.
6. **Autocomplete:** a TextInput that suggests options as you type. Any text is allowed, and choosing an option fills it in. Reuses Combobox's list, but the typed text goes to the app.
7. **MultiSelect:** a Select for several options. Chosen ones show as small removable labels that wrap inside the field, and the list stays open while picking. Includes search, a clear button and a maximum number. Measure the labels so that `Group.build_wrapped` can place them.
8. **FileInput (built in M13-pre):** a field that opens the Mac's file picker and shows the chosen names, with one or several files, allowed types and a clear button. The picker comes from `ui.desktop`. FileInput sends a message and the app opens the picker. Tests cover the field; the picker itself needs checking by hand.

- **Done when:** the same as M10, with `comparison.md` updated as well.
- **Left out:** PasswordInput and FileInput (steps 4 and 8; FileInput was built in M13-pre), gaps in components raikou already has, a queue of timed pop-up notifications, reordering MultiSelect's labels, and option groups.

### M12: Progress bar, Spotlight, Carousel and Lightbox

Four components from Mantine's separate packages: `nprogress`, `spotlight`, `carousel` and `lightbox`. Mantine's Carousel and Lightbox use the Embla library. We build a small slide track of our own instead, before those two.

- Each step gets its own commit; the last is `M12: Lightbox`.
- **Rules for every step:** the same as M10's.
- **Anything that needs a file picker is a dummy for now.** The component sends a message, and the gallery and playground answer it with a "Not connected yet" Notification. Mark each one `TODO(M13-pre B)` in the code and list it under M13-pre B. Don't add `ui.desktop` in M12.

1. **NavigationProgress:** a thin bar across the top of the window. The app owns a `NavProgress` state with `start`, `stop`, `set`, `increment`, `decrement`, `complete` and `reset`. It slows down as it nears the end, as Mantine's does. It uses `cmds.after`, which can't be cancelled, so each timer carries a number and old ones are ignored. Once finished or stopped, the window must go idle.
2. **Spotlight:** a search panel over a dimmed window, opened by Cmd+K or by the app. Actions have a label, description, icon, right-hand text, keywords and an optional group. Includes a limit, "nothing found" text, arrow keys, Enter and Escape. Matches in labels come before matches in descriptions and keywords. It is a new kind of `Layer` in `Overlays`. Highlighting the matched letters needs a small test first; leave it out if `ui` can't do it.
3. **Slide track (replaces Embla):** no visible component of its own.
   - `raikou-core`: pure snapping maths. Slide size, gap, alignment, slides per move, limits at the ends, and which slide a release lands on.
   - `raikou-widgets`: a `SlideState` the app owns, and a shared track that draws, drags and snaps.
   - `ui` has no position offset, so centre the overflowing row in a clipped box and pad one side. For content width `T`, box width `W` and scroll position `x`, the padding is `T - W - 2x`: before the row if positive, after it if negative.
   - Use one `v.spring` for both dragging and snapping, with a near-instant spring while held. Then nothing jumps on release.
   - Put `v.on_drag` on the button as well as the slide, or a drag that starts on a button does nothing. Settle how slides with other controls in them handle this.
   - Settle sideways trackpad scrolling here: it must move one slide per swipe, despite the coasting events that follow.
   - The first prototype was headless. Try this step by hand in a real window before Carousel.
4. **Carousel:** the track with previous and next buttons, dots, arrow keys, Home and End, slide size and gap, horizontal or vertical, and a starting slide. It needs a width in points, or a height if vertical. Screen readers hear "Slide 2 of 5". With reduced motion it changes slide without sliding.
5. **Lightbox:** pictures over a dark window, using the track. Includes thumbnails, captions, a counter, custom slides, and a toolbar with thumbnails, zoom, full screen, download and close.
   - Zoom by double-click, wheel and button, and drag to move a zoomed picture. Test this first in a small prototype. Dragging must not change slide while zoomed.
   - Full screen sends a message, and the app calls `cmds.fullscreen`.
   - Download sends a message only: **dummy, see M13-pre B**.
   - The app uploads the pictures first, as with Image.

- **Done when:** the same as M10, with `comparison.md` updated and the slide track, Carousel and Lightbox tried by hand in a real window.
- **Left out:** looping, free scrolling and Embla plugins such as autoplay (see M13-pre A); video slides, because `ui` has no player; pinch zoom, because `ui` doesn't report pinches.

### M13-pre: Two questions to settle before M13

No components are built here. Each question ends with a short written answer in `MILESTONES.md` and a decision from Paul. M13 is planned after both.

**A. Would more of Embla improve ours?**
- **To be decided; out of scope for now.** Paul left every point below as TBD, so this doesn't hold up M13. The comparison is under M13-pre in `MILESTONES.md`.
- Compare Embla's options and plugins with the finished slide track: looping, free scrolling with momentum, autoplay, fade, auto height, slides of different widths, and skipping several slides on a fast swipe.
- For each: what the user gains, what it costs in Blood, and whether `ui` allows it. Looping is probably the hardest.
- Embla is JavaScript and can't run here, so the choice is which behaviours to write ourselves, not whether to add the library.
- **Done when:** Paul has marked each one as add, later or no.

**B. Can `ui.desktop` give us a file picker?**
- **Answered: yes.** See M13-pre in `MILESTONES.md`. FileInput is built on it; Lightbox's download is still a dummy.
- `ui.desktop` is a separate Blood package with `open_files` and `save_file`. It was added to a test project and its functions are there, but no picker has been opened. If it works, FileInput needs no Objective-C of ours, contrary to M11 step 8 and `MILESTONES.md`.
- Check in a real window: opening one file and several, allowed types, cancelling, and saving. Does the window freeze or lose keyboard focus while the picker is open? What must an app allow in its manifest? Does it work beside `raikou-system`? It has a `Host.Memory` layer that may help with tests.
- Decide who calls it. Widgets should still only send a message, so probably the app or `raikou-system`.
- **Dummies waiting on this:**
  - Lightbox: download (M12 step 5).
- **Done when:** a small test app has opened and saved a file, or the reason it can't is written down. Then correct the FileInput notes in M11 and `MILESTONES.md`.

### M14: Text, small components and inputs

**Built.** What was added and the limits found are in `MILESTONES.md`. The "try by hand" list below is still to do.

**Goal:** add 24 components: the 20 you listed as missing under Text, Small and Inputs, plus Burger, Spoiler, MaskInput and JsonInput. Reuse what raikou already draws, and leave existing components looking the same.

**Size:** large, but M10 had 19 steps and this has 17. If you want to split it, stop after step 10: steps 11 to 17 are the harder inputs.

#### Text
1. **Code and Kbd:** Code inline or as a block, and Kbd for key names. Reuses Label's monospace face and Paper. *Left out:* syntax colours.
2. **Mark and Highlight:** Mark colours a whole piece of text; Highlight colours every match of one or more words. Reuses Spotlight's way of measuring matches.
   - *Test first:* highlighting in text that wraps. `ui` doesn't say where lines break, so we would break them ourselves from a width in points.
   - *If it fails:* Highlight is one line only.
3. **Blockquote and List:** Blockquote with colour bar, icon and source. List with bullets, numbers or icons, and nesting. *Left out:* mixed styles within an item.

#### Small
4. **Pill and Chip:** move MultiSelect's removable label out into Pill, with MultiSelect drawing exactly as before. Chip picks one or several, reusing the Checkbox and Radio logic.
5. **Indicator, Breadcrumbs and Timeline:** a dot or count on a corner; Anchors with separators; Stepper's vertical line and bullets.
   - *Test first:* a dot that overhangs its corner, because `ui` has no position offset. *If it fails:* it sits just inside the corner.
6. **NavLink:** icon, description, active state, right-hand section and nested links. Reuses UnstyledButton, Collapse and Accordion's arrow. The app owns which are open.
7. **CopyButton:** sends a message, the app writes to the clipboard from its window loop, as the playground already does, and `cmds.after` clears the tick. *Left out:* copying by itself, because messages can't reach the clipboard.
8. **Rating:** whole or half stars, custom symbol, read-only, hover preview and arrow keys. *Left out:* fractions other than halves.
9. **RingProgress:** one or more coloured sections, thickness, round ends and content in the middle. Drawn with the canvas arcs LoadingIndicator uses. *Left out:* tooltips on sections.
10. **Burger and Spoiler:** Burger is a three-line menu button that turns into a cross, drawn on a canvas like Accordion's arrow. Spoiler hides content past a set height behind "Show more" and "Show less".
    - Spoiler can measure its own text, so the button appears only when needed. For other content `ui` can't say how tall it is, so the app decides whether to show the button.
    - *Left out:* animating Spoiler's height, as with Collapse.

#### Inputs
11. **RangeSlider:** two thumbs, minimum gap, steps and marks. Shares Slider's sums and drawing. A click on the track moves the nearer thumb. Each thumb is its own Tab stop with its own spoken name.
12. **TagsInput:** type and press Enter or comma to add; remove by cross or Backspace; maximum number, no duplicates, optional suggestions. Reuses Pill, MultiSelect's wrapping and Autocomplete's list. Needs a width in points.
    - *Test first:* Backspace in an empty field reaching us. *If it fails:* remove by the cross only.
13. **PinInput:** 4 to 8 boxes, digits or letters, paste, error state and a "complete" message.
    - *Test first:* one real field with its text hidden and the boxes drawn over it, so paste and Backspace just work.
    - *If it fails:* one field per box, and the app moves the focus with `cmds.focus`.
    - *Left out:* hiding the digits, for the same reason as PasswordInput.
14. **MaskInput:** a field with a fixed pattern, such as a phone number or date. It adds the brackets and dashes, refuses wrong characters, and tells the app when it's complete. The pattern rules go in `raikou-core`; the rest is TextInput.
    - *Test first:* typing, deleting and pasting in the middle of the text. The cursor must stay in the right place, and undo must work.
    - *If it fails:* apply the pattern when the user leaves the field, not on each key.
15. **ColorPicker:** a colour square, hue and optional opacity sliders, swatches and a hex value. Conversions go in `raikou-core`. Arrow keys work in the square.
    - *Test first:* the square drawn from canvas triangles with a colour at each corner. *If it bands or looks wrong:* use a finer grid of plain cells.
    - *Left out:* the eyedropper, the colour wheel, and a separate ColorInput field.
16. **JsonInput:** checks the JSON with Blood's `std.json`, says where the first mistake is, and tidies it when asked.
    - **The limit:** Mantine's is a multi-line box, but typing doesn't reach multi-line fields in `ui`, which is also why there is no TextArea. Ours is a one-line field, with the tidied JSON shown below it in a Code block from step 1.
    - *Test first:* pasting JSON that has several lines into a one-line field. *If line breaks are lost or refused:* turn them into spaces before checking.
    - *Left out:* editing over several lines, until TextArea is possible.
17. **TreeSelect:** a Select whose list is a Tree, for one or several choices, with search. Last, because it joins Tree, Popover and Pill. *Left out:* ticking a parent to tick its children; loading branches as they open.

**Done when:** all 24 are in the gallery and playground and pass the idle and naming checks. `MILESTONES.md` lists what was added and any limits found.

**Try by hand:**
- Drag both RangeSlider thumbs, including past each other, and drag around the colour square.
- Type, paste and delete in PinInput, TagsInput, MaskInput and JsonInput, including in the middle of the text.
- Copy with CopyButton, then paste into another app.
- Open TreeSelect near the bottom of the window.
- Listen to Rating, RangeSlider, PinInput and Burger with VoiceOver.

**Left out:** the other components `comparison.md` lists as missing in those groups, such as Affix, ColorInput, PhoneInput and Marquee. Textarea and PasswordInput, because `ui` can't do them yet.

### M15: Dropzone (TBD)

**Goal:** an area, or the whole window, that takes files dragged from Finder and also opens the file picker on a click. Based on Mantine's `dropzone` package.

**Waiting for:** [Blood issue 166](https://github.com/anomalyco/blood/issues/166), which is still open at 0.0.30. Blood's `ui` to tell an app when files are dragged in, moved, taken away or dropped, with their position and paths. Blood 0.0.25 only reserves a slot for this (`CAP_FILE_DROP`); nothing is connected. We won't write our own Objective-C for it.

**When to look again:** at each Blood upgrade. Test a real drop from Finder in a small app first, then plan the steps properly.

**Likely contents, not yet planned in detail:**
- File rules: allowed types, largest size, most files, and a reason for each rejection.
- Dropzone with idle, accept, reject, disabled and loading looks.
- A full-window version that appears while files are dragged over.
- Dropping onto FileInput.

### M16: Mantine's primitives and simple components

**Goal:** everything in the first two groups of `comparison.md`, with Mantine's options, as far as Blood allows. That is the missing components, and what the existing ones lacked.

**Try by hand:**
- Arrow keys in a RadioGroup and in a SegmentedControl with an option switched off.
- The file windows of FileButton and DownloadTrigger, in `examples/open_file` and the playground.
- What moves: LoadingIndicator's bars and dots, ProgressBar's stripes, the halos of Indicator and Persona.
- Scroll sideways in a long line of Code.
- Listen to ChoiceGroup, RadioGroup, the cards, Input and the new indicators with VoiceOver.

**Left out:** PasswordInput, Transition and FocusTrap are out of scope. AspectRatio and BackgroundImage wait for Blood. The reasons are in the [main list](../components/tbd.md).

## Risks
- **Blood is pre-alpha.** Pin the workspace to one toolchain (now 0.0.30) and upgrade only between milestones.
- **`ui.kit` already has many of these controls**, but its theme is only `.Dark` or `.Light`. Reuse its state helpers (such as `MenuState`) and study its drawing, but draw ours with our recipes.
- **`v.on_click` does nothing on scroll containers or text fields.** Wrap those when they need a click.
- **Only small prototypes have been run**, all headless. A real window, overlays and text entry are untested until M0, M5 and M6.

## Not included
- A renderer, layout engine, text engine or window code; hot reload; mobile and web; any changes to the old Rust folders.
- From M10: TextArea, DataTable, scrolling work, text selection, rich text, non-Apple icons and any port of React code. See "Left out" in M10.

## Decided
- Build on Blood's `pkg/ui`. No renderer of our own.
- Work in the existing `raikou` folder, as a workspace of library packages divided like REF.
- The components look like Mantine. REF is only for the builder API and behaviour.
- GitHub is set up first, and every milestone gets its own pushed commit.
- M10 adds the Mantine components and options that Paul's web frontend uses and raikou lacks, apart from those M10 leaves out.
- M11 adds MultiSelect, Autocomplete, Notification, Skeleton, Stepper and HoverCard, in basic versions only. PasswordInput is skipped for now.
- M12 adds NavigationProgress, Spotlight, Carousel and Lightbox, on a slide track of our own instead of Embla. Anything needing a file picker is a dummy until M13-pre B.
- Whether to copy more of Embla is TBD and out of scope for now (M13-pre A); `ui.desktop` is used for file pickers (M13-pre B).
- M14 adds 24 text, small and input components, including Burger, Spoiler, MaskInput and JsonInput. JsonInput is one line, because `ui` has no multi-line typing.
- M15, Dropzone, is TBD until Blood can receive dropped files.
- M16 covers Mantine's primitives and simple components. PasswordInput, Transition and FocusTrap are out of scope, and AspectRatio and BackgroundImage wait until `ui` can say how wide a parent is.
