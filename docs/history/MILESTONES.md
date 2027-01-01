# Milestones

> Kept as the record of what was done. `COMPONENTS.md` is now [docs/components/develop.md](../components/develop.md), and `comparison.md` is [docs/comparison.md](../comparison.md). For what is still open, see [the main list](../components/tbd.md).

What each finished milestone added, how it was checked, and the issues it left behind.

## Open issues

These moved to the `tbd.md` files in [docs/components](../components/README.md), so that there is one list to keep up to date. Issues listed under a milestone below were true when it was finished.

## M0: Project and first window

Commit `69eb512`

**Added**
- Blood's `ui` and `ui.app` packages, with Blood pinned to 0.0.25.
- A gallery app that opens a 960 by 640 window showing one line of text.

**Checked**
- 1 headless test. Check and lint clean.
- The real window opened and used 0% CPU while idle. The full redraw test is in M8.

**Issues**
- **Blood refused to load the project.** `mantine/` contains symbolic links, and the manifest's `unloaded` setting didn't skip them. Fixed by moving the code into `src/`. M1b replaced that with a workspace, which also avoids the problem.
- **The first render had near-white text on white.** A window has no background of its own, so every app must paint one. Fixed in the gallery.
- **The live window can't be captured in a screenshot from here.** macOS blocked it, most likely for lack of Screen Recording permission. Renders come from the app's own `--headless-render` option instead (see "Checking a milestone").
- **Library and app shared one package.** This wasn't noticed until after M1. Fixed in M1b.

## M1: Values and theme

Commit `dd7b1c7`

**Added**
- Sizes `Xs` to `Xl`: heights, padding, font sizes, line heights, spacing and corner radius.
- All 14 Mantine palettes, with 10 shades each.
- Light and dark themes, a primary colour that apps can swap, and a colour option for components.

**Checked**
- 9 tests. Check and lint clean.
- 258 colours compared with the CSS that Mantine generates, and all matched. This was a one-off check outside the project. The tests here cover a smaller set.

**Issues**
- **Icon sizes are our own.** Mantine doesn't set a size for icons beside labels. Ours run from 14 to 22 points, two above the text size. Review them with Button in M3.
- **The `unwired_export` lint rule is off**, in `blood-lint.json`. It warns about public functions that nothing calls, which is normal for a young library. Turn it back on at M9 to find anything still unused.
- **No percentage lengths.** `ui` can't lay them out, so `Length` has only `Hug`, `Fill` and `Fixed`.

## M1b: Split into library packages

Commit `b8f9399`

**Added**
- A workspace of separate packages: `raikou.core`, `raikou.style` and `raikou.widgets` in `crates/`, and the gallery in `examples/`.
- Label, the first component.
- `scripts/check_layers.sh`, which fails if a library package uses one above it.

**Checked**
- 13 tests. Check, lint and the layer check clean.
- The layer check failed, as it should, on a copy with a deliberate violation.
- A separate app outside this folder added the library from a local Git copy, built, and drew a Label.

**Issues**
- **Apps must approve the C code in Blood's `ui`.** Blood requires this of every app that uses `ui`. It belongs in raikou's install instructions, which aren't written yet.
- **Blood doesn't enforce the package layers.** A package can use one it hasn't declared and still pass `blood check`. Run `scripts/check_layers.sh` at every milestone.
- **There is no single `raikou` import.** Blood can't re-export names, so apps write `raikou.widgets.label(...)` and `raikou.style.Theme.dark()`.

## M2: Basic primitives

Commit `222a3ad`

**Added**
- Title, Box, Paper, Stack, Group, Divider, Icon, Image and ThemeScope.
- A gallery page showing them nested, with light and dark side by side.

**Checked**
- 28 tests. Check, lint and the layer check clean.
- The page was rendered to an image and looked over in both themes.
- The real window opened and used almost no CPU while idle.

**Issues: different from Mantine**
- **Wrapped lines are tighter.** On the Mac, Blood 0.0.25 ignores a custom line height when text wraps, which first showed as a gap under wrapped labels. We now use the font's own spacing plus padding. A single line is the right height, but wrapped lines sit closer together than Mantine's. Check again when Blood is upgraded.
- **Group stays on one line.** Mantine's wraps when it runs out of room. Blood's rows can't.
- **Children don't stretch by default.** Mantine's Stack stretches them. Blood has no stretch alignment, so give a child `.Fill` instead.
- **Shadows are approximate.** Mantine layers two or three. Blood draws one, so the values were chosen by eye.
- **Icons are Apple's SF Symbols.** Windows and Linux would need another icon set.

**Issues: to know when building apps**
- **Pictures must be uploaded to the window first.** `ui.app.run` gives no access to the window, so the app needs its own loop. See `examples/gallery/main.blood`.
- **An Image needs a size in points.** It can't yet fill the width of its container.
- **Heading levels are visual only.** Screen readers are told that a Title is a heading, but not which level.
- **ThemeScope's block takes its theme with `move`**, as in `{ mut v, move t => ... }`. Blood rejected a borrowed theme there.

**Issues: to know when writing tests**
- **`ui.FakeShell.quads` counts every container, painted or not.** It can't show that a background was drawn. Render an image for that.

## M3: Button, the reference component

Commits `fa710c8` (Button) and `M3: ActionIcon and Badge`. Paul approved Button's look before the other two were built.

**Added**
- LoadingIndicator, a spinning arc in five sizes.
- Button, with seven variants, five sizes, colours, icons, custom content, and disabled and loading states. Enter can press a default button and Escape a cancel button.
- ActionIcon, a square button showing only an icon. It can't be made without a label for screen readers.
- Badge, with seven variants including a dot, five sizes, icons, and a circle for counts.
- `COMPONENTS.md`, the pattern every later component copies.

**Checked**
- 55 tests. Check, lint and the layer check clean.
- The page was rendered to an image and looked over in both themes. Hovered, pressed and focused buttons aren't in that image. Tests cover the hover and press colours.
- The real window opened. With Button only, it used 0% CPU while idle in a copy with the loading indicators taken out.

**Issues: different from Mantine**
- **The focus ring is Blood's.** It is thinner than Mantine's and grey instead of the primary colour. `ui` has no setting for it.
- **A pressed button darkens.** Mantine moves it down one point, which `ui` styles can't do. The amount was chosen by eye.
- **LoadingIndicator has one style.** Mantine also has bars and dots, and the old raikou had nine styles.
- **There is no gradient variant.** Added in M8.
- **ActionIcon's icon is 70% of the button.** Mantine leaves the icon size to the app.
- **Badge letters are slightly closer together.** Mantine adds a quarter of a pixel between them, which Blood supports only on Android.

**Issues: to know when building apps**
- **A spinning indicator redraws the window constantly.** The gallery used about 11% CPU with six on screen. It now has eight. Show one only while something is loading.
- **Enter always presses the default button**, even when another button has keyboard focus. Space still presses the focused one.

**Issues: fixed**
- **A loading button lost its spoken name.** `ui` skips fully transparent text, so screen readers heard only "button, dimmed". A test caught it. The label is now almost transparent instead.

## M4: Simple controls

Commit `M4: Simple controls`

**Added**
- Checkbox, with a dash for partly ticked lists.
- Switch, with a sliding thumb and optional text inside the track.
- Radio, and RadioGroup for a whole set.
- ProgressBar, which moves smoothly to a new value.
- Checkbox, Switch and Radio share five sizes, a description, an error, and a label on either side.

**Checked**
- 68 tests. They cover the mouse, the keyboard, disabled controls and what screen readers hear. Check, lint and the layer check clean.
- The page was rendered to an image and looked over in both themes.
- The real window opened. It used 0% CPU while idle in a copy with the loading indicators taken out.

**Issues: different from Mantine**
- **Arrow keys don't move between a RadioGroup's options.** Use Tab, then Space or Enter. In Blood only the app can move keyboard focus, so a component that moved the choice would leave the focus ring behind. M7 needs arrow keys too, so settle it there.
- **Ticks and dots appear at once.** Mantine fades them in over a tenth of a second. The switch's track colour also changes at once, while its thumb slides.
- **ProgressBar has no stripes, sections or text inside.** The plan doesn't ask for them.

**Issues: accessibility**
- **A checkbox is announced as a switch, and a progress bar as an image.** Blood has no role for either. Names and states are right, such as "Terms, switch, checked" and "Upload, image, 42%".
- **A control without a label has no spoken name.** Always give one. The gallery's rows of sizes leave it out only to show the shapes.

## M5: Dragging and typing (TextArea skipped for now)

Commit `M5: TextInput, StepInput, Slider and ScrollArea`

**Added**
- One frame shared by every field: label, required star, description, error, placeholder, icon, three variants and five sizes. The border turns blue with the keyboard and red with an error.
- TextInput, using Blood's own text editing.
- StepInput, for numbers. It has arrow keys, arrow buttons, a range and decimals, and refuses letters.
- Slider, by mouse or keyboard, at any width.
- ScrollArea.
- A sample form at the top of the gallery.

**Checked**
- 85 tests. One fills in and sends a small form using only the keyboard. Check, lint and the layer check clean.
- The page was rendered to an image and looked over in both themes, including a field with the keyboard in it.
- The real window opened. It used 0% CPU while idle in a copy with the loading indicators taken out.
- Not checked by hand: typing and dragging in the real window.

**Issues: missing**
- **TextArea isn't built.** Blood's `v.editor` draws multi-line text and moves the caret, but typed text never reaches it. Edits have to be made through the window's scene, which an app using `ui.app.run` can't reach. The plan rules out writing our own editor. Paul chose to skip TextArea for now. Look again when Blood is upgraded; the other way is to build a thin one from Blood's document and cursor functions.

**Issues: different from Mantine**
- **ScrollArea has no scrollbar and only scrolls vertically.** Blood draws none, and doesn't tell the app how far it has scrolled.
- **Slider has no value bubble or marks.** The bubble can be added with M6's floating parts.
- **StepInput's arrows don't repeat while held**, and don't change colour under the mouse. They are drawn on the field, because Blood makes every separate button a Tab stop.
- **Clicking a label doesn't move to its field.** Only the app can move the keyboard focus.

**Issues: to know when building apps**
- **StepInput holds text, not a number**, so that a half-typed "1." isn't lost. Read the number with `step_value`. The range applies to the arrows at once, and to typed numbers when the field loses the keyboard.
- **Fields and sliders take their change block last, in `build`.** See `COMPONENTS.md`.

**Issues: accessibility**
- **Composed text in an empty field is probably invisible.** This affects languages such as Japanese, for the first word only, until it is accepted. Blood draws an empty field's spoken name as its placeholder, so we make that transparent and draw the real placeholder on top. This was read from Blood's code, not tried.
- **A slider is announced as a button with a value.** Blood lets a slider describe itself as one, but its Mac code never uses that.

## M6: Things that float

Commit `M6: Things that float`

**Added**
- `Overlays`: one value, kept by the app, that holds everything open. Placement, Escape, outside clicks and where the keyboard returns are settled there once.
- Popover, Tooltip, Select, Combobox, menus with submenus, MenuBar, ContextMenu and Modal. `trigger` attaches the first four kinds of opening to any control.
- `raikou.core.place`, which picks a panel's position and flips it when there isn't room.
- A gallery section with all of them, live in both themes.

**Checked**
- 109 tests. Check, lint and the layer check clean.
- A Select inside a scroll area inside a popover opens, picks and closes, with the mouse and with only the keyboard.
- A tooltip shows on hover and on keyboard focus.
- Tab, forwards and backwards, can't leave an open modal, and the page behind it can't be clicked.
- Also tested: submenus, switching between a menu bar's menus, right click, Shift+F10, searching, type-ahead, scrolling, and where the keyboard returns.
- Rendered in both themes with each one open, and looked over. The gallery's real window opens, but nobody has clicked through it by hand yet.

**Issues**
- Blood cuts floating panels off at a scroll area's edge and gives them space in the layout. That is why the app draws them last, inside `window_root`.
- Blood's window loop rejects state that holds a function. The app's message implements `OverlayMsg` instead.
- **The page is blocked while something is open.** An outside click closes the top panel and does nothing else.
- **Lists scroll by whole rows**, because an app can't set a scroll position in Blood.
- **A panel doesn't follow its control** if the window is resized while it's open.
- **A tooltip isn't tied to its control for screen readers.** Describing a button in Blood replaces its name. The tooltip is announced when it appears instead.
- Tooltips have no delay, as in Mantine, and don't show on disabled controls. One doesn't come back when a popover closes, only on the next hover or Tab.
- A context menu area becomes a Tab stop, so that Shift+F10 can reach it.
- A Combobox searches plain letters without regard to case, but accented letters must match exactly.
- A popover opened by a screen reader's press goes to the middle of the window, because Blood doesn't say where the control is.
- ActionIcon is now a single clickable box, so a trigger can be attached to it. Its look hasn't changed.

## M7: Structured components

Commit `M7: Structured components`

**Added**
- Tabs: three variants, vertical, icons, disabled tabs. The app draws the open panel.
- Accordion: four variants, one or several items open.
- Table: column widths and alignment, stripes, lines. `build` draws a small table whole; `build_scrolling` draws only the rows in view and lets one be chosen.
- Tree: also draws only the rows in view.
- `ListState`: scrolling, a draggable scrollbar, hover and arrow keys, shared by Table and Tree.
- Two gallery sections. One has a 10,000-row table and a folder of 1,000 files.

**Checked**
- 123 tests. Check, lint and the layer check clean.
- Arrow keys, Home and End in all four. Page Up and Page Down in Table and Tree.
- The 10,000-row table, scrolled 13 rows further on every frame: about 4 ms per frame over 1,200 frames, for the whole gallery in both themes. A 120 Hz screen allows 8.3 ms.
- Rendered in both themes and looked over.
- Not checked by hand: how scrolling feels with a real trackpad or mouse.

**Issues**
- **Cells hold only text**, on one line. A cell can't hold a badge or a button yet.
- **Rows all have the same height**, and a scrolling table or tree needs a fixed height in points.
- **Every tab is a stop for the Tab key.** In Mantine only the open one is. Blood makes everything clickable a stop.
- **Arrow keys need one line in the app**, `move_focus`, for Tabs and Accordion. Only the app can move the keyboard.
- **A Tree takes a flat list** in reading order, each row with its depth, not nested nodes. If rows are added or removed, the app must update the open and chosen ones, which are kept by position.
- Clicking a Tree row with children opens or closes it, as in Mantine.
- Accordion panels open at once, without Mantine's animation. M8 fades their contents in; see there.
- A table's columns can't be sorted by clicking a heading. Mantine's can't either.
- Screen readers say which row is chosen, but call a table a list.

## M8: Polish

Commit `M8: Polish`

**Added**
- Popovers, modals, menus, dropdowns and tooltips fade in and out. While one fades out it can't be clicked.
- Checkbox, Radio and Switch fade between colours. Accordion's arrow turns over and its contents fade in.
- Reduced motion: fades stay, nothing slides, and loading indicators fade instead of spinning.
- `raikou-system`, a new package that reads macOS's "Reduce motion" setting, because Blood's window doesn't. It contains a few lines of Objective-C, so an app must allow it, and it is optional.
- A gradient variant for Button, ActionIcon and Badge.
- `polish_tests.blood`, which draws every component on one page for the checks below.

**Checked**
- 132 tests. Check, lint and the layer check clean.
- **Idle:** with every component except LoadingIndicator on the page, the window settles and then draws 0 of the next 100 frames. It does so again after everything changes, in both themes.
- **Idle in a real window:** the gallery without its loading indicators used no measurable CPU over 8 seconds.
- **Names:** every button, switch, radio button, field and picture has a name, with nothing open and with each kind of panel open.
- **Contrast:** all enabled text is at least 3 to 1 against what is behind it, in both themes.
- Every gallery section rendered in both themes and looked over.
- Not checked: VoiceOver itself, and "Reduce motion" switched on in System Settings. Tests set the window's preference directly.

**What screen readers are told**

| Component | Role | Fits? |
|---|---|---|
| Button, ActionIcon, menu items | button | Yes |
| TextInput, StepInput | text field, with its text | Yes. The error is separate text |
| Switch | switch, checked or not | Yes |
| Modal, Drawer | dialog, with its title | Yes |
| Title | heading | Its level isn't given |
| Checkbox | switch. VoiceOver says checkbox | Nearly |
| Radio | radio button. VoiceOver says group, so the state is also given in words | No |
| Slider | button, with its value. Pressing it steps forward | No |
| Select, Combobox | button, with the choice | No role for a dropdown |
| Tabs | button, selected or not | No role for a tab |
| Accordion | button, expanded or not | Yes |
| Table, Tree | group holding a list | No role for a table or tree |
| ProgressBar, LoadingIndicator, Icon, Image | image, with its name. VoiceOver says group | No |
| Tooltip | read out when it appears | Not tied to its control |

**Issues**
- **Accordion panels still open at once.** Sliding them open needs their height before they are drawn, which `ui` doesn't give.
- **Blood's Mac window passes on fewer roles than Blood has.** Radio buttons and images arrive as groups. This can only be fixed in Blood.
- **Contrast below 4.5 to 1.** White on a filled blue button is 3.6, and muted and error text about 3.0 to 4.0. These are Mantine's colours, so they are kept.
- **Reduce motion is read once, at launch,** and only on macOS.
- **Gradients** can't run at Mantine's 45 degrees, and a pressed gradient button doesn't darken.
- LoadingIndicator still keeps the window drawing for as long as it shows.

## M9-pre: Pieces the playground needs

Commit `M9-pre: Pieces the playground needs`

**Added**
- SegmentedControl: a few options side by side, with one always chosen. Colour, five sizes, radius, full width, vertical, disabled. The raised part slides.
- Slider: `marks` draws dots on the track, and `spoken` gives screen readers a word in place of the number.
- Accordion: `chevron_size`, and `chevron_rotation(false)` to keep the arrow pointing down. The arrow is now 16 points, which is Mantine's default. It was 15.
- Tree: `color` for a row's icon.

**Checked**
- 136 tests. Check, lint and the layer check clean.
- Rendered in both themes and looked over.

**Issues**
- **Options are all as wide as the widest.** Hovering one doesn't darken its text, because `ui` can't change a text colour on hover.
- One option can't be disabled by itself, only the whole control.
- Every option is a stop for the Tab key, as with Tabs.
- Slider marks have no labels under them.

## M9: Playground

Commit `M9: Playground`

Run it with `blood run playground.main`.

**Added**
- `crates/raikou-playground`, a shell any app can use: a component tree with search, a card with a preview and its settings, and a code panel with colours, folding and copying.
- `examples/playground`, with a page for each of 28 components: the 21 of the old playground without TextArea, then Paper, Title, ActionIcon, Badge, Tooltip, Modal and SegmentedControl.
- A light and dark switch.
- TitleBar: the bar behind a window's close, minimise and zoom buttons. `ui` leaves that space for the app to draw.
- InputLabel, for controls that draw no label of their own, and `messages` on Select. Both came from building the shell.

**Checked**
- Each page's code is compiled with the default settings and with nearly all of them changed at once. Both must draw exactly what the preview draws, also after opening whatever it opens.
- Every setting on every page was changed with the keyboard alone. The code changed each time, and so did the preview.
- All 28 pages rendered and looked over, half in light and half in dark.
- Check, lint and the layer check clean.

**Issues**
- **Copying to the real clipboard hasn't been tried.** The tests stop at the text handed to Blood.
- The settings test can't see lines drawn on a canvas, or that a corner is already as round as it can be. The exceptions are listed in `playground_tests.blood`.
- The gallery doesn't have a TitleBar yet, and TitleBar doesn't dim when the window is in the background.
- Selecting code with the mouse isn't possible, because `ui` text can't be selected. Use the copy button.
- The card doesn't stack on a narrow window as Mantine's does.
- After changing what a page's code says, run `blood run playground.write_samples.main`. A test fails until you do.
- Pages have only a configurator. More demos per component can be added later.

## M10: Missing components

One commit for each step, ending with `M10: Missing components`

**Added**
- Text: Label has weights, capitals, alignment, a monospace face, shortening and a line limit.
- Layout: Box has a greatest width. Flex, Container, Card, SimpleGrid, Grid and AppShell are new, and Group can wrap. `raikou.core.Responsive` holds a number that changes at Mantine's breakpoints.
- Buttons: UnstyledButton, CloseButton, Anchor and ActionIconGroup, and compact sizes for Button.
- Small things: ThemeIcon and Avatar. A tab can have an icon or a Badge at its right.
- Fields: TextInput can have an icon at the right, or be read-only. DateInput checks a typed `YYYY-MM-DD`. Select and Combobox can have a cross that empties them.
- Table cells and Tree rows can hold any component, through `build_content`.
- Alert, Collapse, LoadingOverlay and Pagination.
- Floating: Popover can have an arrow, and Drawer opens on any side of the window, sharing its code with Modal.

**Checked**
- 266 tests. Check, lint and the layer check clean.
- Every addition is in the gallery and looked over in both themes, and has a page or a setting in the playground. Those tests change every setting with the keyboard, and compile the code each page shows.
- `polish_tests.blood` covers each new component: the window goes idle, controls have names, and text is readable.

**Issues**
- **None of this was tried by hand in a real window or with VoiceOver.** The tests drive `ui` without one, and the pictures were rendered straight to files.
- **Shortened text:** `ui` draws "…" for one line only. With a limit of several lines, the rest is cut off without a sign. Screen readers still hear all of it.
- **Capitals** reach screen readers as capitals. The monospace face has one weight.
- **`Group.build_wrapped`** must be told the available width and each child's width.
- **A Card is told its parts first,** because `ui` has no negative margins for a section to reach the edge with.
- **Anchor** is one line. Its underline is a drawn line, and there is no link role, so screen readers call it a button.
- **Read-only text can't be selected,** so it can't be copied from the field.
- **DateInput** doesn't say when part of a date is missing. It empties the field when the keyboard leaves.
- **Clearing a Select** is a press on its cross, or Delete. The cross isn't a stop for the Tab key.
- **A scrolling table still holds only text,** and a tree's rows still share one height.
- **Breakpoints** look at the window, as Mantine's do by default, even for a grid in a narrow panel.
- **LoadingOverlay** marks its content as disabled, so screen readers call the controls in it dimmed.
- **A Drawer fades** instead of sliding, and like Modal needs a ScrollArea for long content.
- **An AppShell's rail** just goes away in a narrow window. `has_rail` tells the app when to offer a Drawer instead.

## M11: More missing components

One commit for each step, ending with `M11: More missing components`

**Added**
- Skeleton: a grey shape while content loads, or drawn in place of the content until it is ready.
- Notification: a card with a title, an icon, colour bar or loading indicator, and a cross.
- Stepper: numbered steps, across or down, that can be clicked.
- HoverCard: a panel that opens on hover or keyboard focus and leaves the page usable, through `Trigger.hover_card`.
- Autocomplete: a TextInput that suggests options. Any text is allowed.
- MultiSelect: picks several options, shown as pills, with search, a clear cross and a greatest number. The app keeps its list with `toggle_option`.

**Checked**
- 308 tests. Check, lint and the layer check clean.
- Each one was drawn in both themes and looked over, is in the gallery, and has a page in the playground.
- Skeleton's CPU use was measured: six pulsing ones took about 7%, and still ones about 0.75%.

**Issues**
- **None of this was tried by hand in a real window or with VoiceOver,** as in M10.
- **PasswordInput and FileInput were skipped.** `ui` can't hide typed text. FileInput came later, in M13-pre.
- **A Skeleton** is told its size. It can't take the size of the content it stands for.
- **A Notification** is only the card. The app places it and removes it; there is no queue or timer.
- **A HoverCard's contents** can only be reached with the mouse, because it closes when the keyboard leaves its control. If that control is the last on the page, one press of Tab can land on the closing card.
- **Autocomplete's list** doesn't follow the field if the page scrolls while it is open. Its options are read when it opens and on each change to the text, so ones that arrive later show at the next key.
- **Tab closes Autocomplete's list** and a second press moves on, as with Combobox.
- **A MultiSelect has a width in points,** because its pills must know when to start a new line. Its search field opens beside it, not among the pills.
- **A pill's cross isn't a stop for the Tab key.** Backspace takes out the last choice, and Delete all of them if it can be cleared.

## M12: Progress bar, Spotlight, Carousel and Lightbox

One commit for each step, ending with `M12: Lightbox`

**Added**
- NavigationProgress: a thin bar along the top of the window that moves by itself while something loads. The app keeps a `NavProgress`.
- Spotlight: finds and runs the app's actions, opened with Cmd+K or a trigger. It can mark the letters that match.
- The slide track, in place of Embla: `raikou.core.SlideLayout` for the sums, and `SlideState`, which the app keeps for each Carousel or Lightbox. It follows a drag, springs to a slide, and turns one trackpad swipe into one move.
- Carousel: across or down, with buttons, dots, arrow keys, slide size, gap, alignment and slides per move.
- Lightbox: pictures over the whole window, with thumbnails, captions, a counter, zoom, full screen, download and slides the app draws itself.

**Checked**
- 370 tests. Check, lint and the layer check clean.
- Each one was drawn in both themes and looked over, is in the gallery, and has a page in the playground.

**Issues**
- **None of this was tried by hand in a real window or with VoiceOver.** Dragging, trackpad swipes and the wheel zoom need it most: their distances were chosen without feeling them.
- **Download is a dummy.** It sends a message, and the gallery and playground answer "Not connected yet". Look for `TODO(M13-pre B)`.
- **Spotlight** gives the keyboard back to its button, but not after Cmd+K, because `ui` doesn't tell a component what has the keyboard. The shortcut waits while anything else is open.
- **Slides out of sight aren't drawn,** so Tab and screen readers find only what is seen.
- **`ui` drops the clicks of anything draggable.** `slide.on_click` works around it by sending the click itself.
- **A vertical Carousel** leaves the wheel to the page.
- **A caption** is one line, and is cut off if longer.
- **The Lightbox** can't tell whether the window is full screen, and isn't closed by swiping down or clicking beside the picture.

## M13-pre: FileInput and the file picker

Commit `M13-pre: FileInput`

**Can `ui.desktop` give us a file picker?** Yes, with no Objective-C of ours to open it. It works beside `raikou-system`. The app calls it from its own window loop, because a message can't. An app that uses it lists `ui.desktop` in its `package.blood`, with `allow_ffi: true`.

**Added**
- FileInput: shows the names of the chosen files, with a cross to clear them. A click sends a message, and the app opens the picker.
- `raikou.system.take_keyboard`: call it after the picker closes, because macOS leaves the window without the keyboard.
- `examples/open_file`: picks a Markdown file and shows its text.
- The gallery and playground open the real picker, for one or several files.

**Checked**
- 378 tests. Check, lint and the layer check clean.
- In a real window: Paul chose a file in `examples/open_file` and saw its text, then tried the finished FileInput, and both work. Cancelling, choosing a folder and choosing a name to save under were tried from code.
- FileInput was drawn in both themes and looked over.

**Issues**
- **The window freezes while the picker is open,** animations included, because the picker blocks the app.
- **VoiceOver** hasn't been tried.
- **The kinds of file allowed, and one or several,** are the app's to pass to the picker. FileInput doesn't know them.
- **Only macOS has a picker.** `ui.desktop` returns an error on Linux.
- **Lightbox's download** is still a dummy.

**Would more of Embla improve our slide track?** To be decided. Paul put all of these out of scope for now. The work is an estimate; none was prototyped.

| Behaviour | What it would add | Work | Status |
|---|---|---|---|
| A fast swipe skips slides | Quicker browsing of long rows | Small | TBD |
| Autoplay | Slides that change by themselves. Must pause on hover and for reduced motion | Small | TBD |
| Fade | A calmer change between pictures | Small | TBD |
| Free scrolling with momentum | Natural for rows of cards | Medium | TBD |
| Slides of different widths | Mixed content in one row | Medium | TBD |
| Looping | No dead end at the last slide | Large | TBD |
| Auto height | The carousel fits each slide | Large: `ui` can't measure content before drawing it | TBD |

## M14: Text, small components and inputs

One commit for each step

**Added**
- Code: inside a line or as a block, in grey or a colour. Kbd: the name of a key, drawn as the key.
- Mark: words with a coloured fill. Highlight: marks the words you give it inside a longer text, on one line or wrapped.
- Blockquote: a quote with a coloured line, an icon and its source. List: dots, numbers or icons, with lists inside lists.
- Pill: a small label with an optional cross; MultiSelect now draws its choices with it, exactly as before. Chip: a rounded button that is on or off. ChipGroup: one or several of a set.
- Indicator: a dot or a count over any edge or corner. Breadcrumbs: links in a line. Timeline: events joined by a line, with the ones reached in colour.
- NavLink: a sidebar link with an icon, a description, text or an icon on the right, and links inside it.
- CopyButton: asks the app to copy something, then shows a tick for a second. Words and an icon, or an icon alone.
- Rating: stars or other symbols, whole or half, that show what a click would pick. It can also only show a value.
- RingProgress: one or more coloured parts of a ring, with anything in the middle.
- Burger: three lines that turn into a cross. Spoiler: hides text past a height, with a link that is there only when it is needed.
- RangeSlider: a lowest and a highest value on one track. A thumb that comes too close pushes the other along. It can stop only at its marks. Slider draws exactly as before.
- TagsInput: Enter or a comma adds a tag; a cross or Backspace takes one out. It has a most, no duplicates, and can suggest tags.
- PinInput: a box for each character of a code, 1 to 12 digits or letters. One field underneath, so pasting works and it is one Tab stop. Tells the app when the code has just been filled in.
- MaskInput: keeps what is typed to a pattern, such as `(999) 999-9999`. Typing, deleting and pasting in the middle keep the caret where it belongs, and Undo works. Tells the app when it has just been completed.
- ColorPicker: a square of strength and brightness, a hue slider, and if asked for an opacity slider, a hex value and ready-made colours. Works with the arrow keys, further with Shift.
- `raikou.core.Hsv` turns a picked colour into one to draw with or a hex value, and `parse_hex` reads one.
- JsonInput: checks JSON as it is typed or pasted, says which character the first mistake is at, and can show it tidied under the field.
- TreeSelect: a Select whose list is a tree, for one or several choices, with search. Right and Left open and close branches, and the list opens at what was picked. It can allow only the innermost ones.

**Issues**
- **Code has no syntax colours,** and long lines in a block wrap instead of scrolling sideways.
- **A Highlight that wraps** needs its width in points, because `ui` doesn't say where it breaks lines. Capitals are ignored for the letters A to Z only, and accents count: "cafe" doesn't find "café".
- **A Blockquote with an icon** is moved in by half the icon's circle, because `ui` can't draw outside a box. In Mantine the circle hangs over the edge.
- **A List item** is plain text in one style. It can't hold other components or bold words.
- **A Pill in dark** is one shade lighter than Mantine's, which has the page's own colour there and can't be seen.
- **An Indicator** can't pulse, because a window with something moving in it never goes idle. Its dot is cut off by a ScrollArea or anything else that clips.
- **A Timeline** has its line on the left only, and always solid.
- **A CopyButton can't copy by itself.** `ui` lets only the window loop write to the clipboard, so the app adds one line there. Its comment shows the line.
- **A Rating** can't be split into parts other than halves.
- **RingProgress sections** have no tooltips and no gaps between them, and a change of value isn't animated.
- **A Spoiler** opens at once, without moving. It needs the width of its text in points; around anything other than text its link is always there.
- **A RangeSlider's app** must pass on the id it is sent to `move_focus`, or the arrow keys won't move the thumb that was just dragged. Values aren't shown beside the thumbs, as with Slider.
- **A TagsInput** has a width in points, as a MultiSelect does. Tags can't be dragged into another order, and text left in the field isn't added when the keyboard moves on. Pasted lines arrive as one, because `ui` turns line breaks into spaces.
- **In a PinInput** typing always goes after the last character: a box in the middle can't be changed alone. Characters can't be hidden, because `ui` has no password field.
- **A MaskInput's pattern** knows digits, letters and either. It can't have optional parts, and doesn't show the places still to be filled; use the placeholder for that.
- **A ColorPicker's** width comes from its size, and its hex value can't be typed in; use a TextInput and `parse_hex` for that. No eyedropper, colour wheel or ColorInput.
- **JsonInput is one line,** for the same reason there is no TextArea: typing doesn't reach longer fields in `ui`. Pasted line breaks become spaces, and the tidied JSON can be read but not edited.
- **A TreeSelect** doesn't remember which branches were open, has a width in points, and picking a parent doesn't pick what is inside it.

## Blood 0.0.29

Commit `Upgrade to Blood 0.0.29`

**Changed**
- Blood is pinned to 0.0.29, up from 0.0.25. No component was added, and no option changed.
- Builders and helpers that take the app's message type now ask for `std.Storable` as well as `std.Clone`. An app with a generic helper of its own around one of them must add it too. Ordinary message types need nothing.
- `raikou.widgets` names `motion` and `ui.doc` as dependencies, because Blood now refuses packages that aren't declared.

**Checked**
- All 532 tests, check, lint, and the layer and docs scripts.
- The first 8,000 points of the gallery, rendered with both versions of Blood and compared: nothing moved or changed colour.
- Not tried in a real window.

## Textarea

Commit `Add Textarea`

**Added**
- Textarea, skipped since M5: text of several lines, with a fixed height or one that grows with the text. It uses Blood's `v.editor`, which takes typing since 0.0.29. The app keeps a `TextareaState`.
- A page in the playground and a section in the gallery.

**Checked**
- Tests type, press Enter, move between lines, click, drag over lines, paste, undo, and use it in a second window.
- It was rendered in both themes and looked over.
- Not tried in a real window, with VoiceOver or with composed text.

**Issues**
- What it can't do yet is in its [list](../components/textarea/tbd.md).
- JsonInput is still one line, but no longer has to be.

## JsonInput on several lines, and line spacing

Commit `Spread wrapped lines, and give JsonInput several`

**Changed**
- JsonInput is a Textarea now, in letters of one width. It keeps line breaks, says which line a mistake is on, and `tidied` tidies the JSON in the box on leaving instead of showing it below.
- Apps must change: `json_input` takes only a label, `build` takes a `TextareaState`, and `JsonCheck.Wrong` has a `line`, with `at` counted from that line's start.
- Wrapped lines are as far apart as Mantine's in every component with text, which ends the issue "Wrapped lines are tighter" above.

**Checked**
- Tests type, paste, tidy by Tab and by clicking elsewhere, and undo it.
- The gallery was rendered before and after. Single lines didn't move; only wrapped text grew, and what is below it moved down.
- Not tried in a real window or with VoiceOver.

## Blood 0.0.30

Commit `Upgrade to Blood 0.0.30`

**Changed**
- Blood is pinned to 0.0.30, up from 0.0.29. Its `ui` packages are the same; only the compiler and packages raikou doesn't use changed. No code of ours changed.
- On a Mac, building now needs Apple Clang 17 or newer, or Clang 18 or newer.

## Using Blood 0.0.29, and AvatarGroup

Six commits, from `Name icon buttons with describe_label` to `Add AvatarGroup`

**Changed**
- Icon buttons give screen readers their names with `v.describe_label`, not with tiny invisible text.
- Links and buttons show a hand, as in Mantine, unless they are disabled. Tabs, NavLink and other clickable rows don't.
- A Textarea can send its text when Enter is pressed, with `on_enter`.
- A Blockquote's icon hangs over its left edge, so apps must leave 20 points free there. This mostly ends the issue "A Blockquote with an icon" above.
- AvatarGroup is new. Its `more` is ours: in Mantine you add an Avatar that says "+5".
- The `unwired_export` lint rule is back on and finds nothing. What `blood lint --dead` finds is in the [main list](../components/tbd.md).

**Checked**
- Tests cover each change. The gallery was rendered before and after: only what was meant to change did, and what is below it moved down.
- Not tried in a real window or with VoiceOver, nor was `on_enter` with an input method such as Japanese.

## M16: Mantine's primitives and simple components

Seven commits, from `Add Center, Space, Overlay, Portal, Affix, VisuallyHidden and FloatingIndicator` to `Give choices groups and cards, and join buttons`

**Added**
- Layout and text: Center, Space, Overlay, Portal, Affix, VisuallyHidden, FloatingIndicator, NumberFormatter, Typography.
- Buttons, indicators and inputs: ButtonGroup, ChoiceGroup, ColorSwatch, DataList, DownloadTrigger, EmptyState, Fieldset, FileButton, Input, NativeSelect, Persona, SemiCircleProgress, Stat, Toggle.

**Changed**
- Most existing components in the two groups got the options Mantine has and they lacked: margins, mixed text styles, gradients, sections, stripes, cards, custom icons, success and loading states, and more. Each README lists them.
- RadioGroup has arrow keys, with `build_arrows`.
- Apps that only use the widgets' own functions don't have to change. New options start off, except that Highlight now finds "café" for "cafe": call `match_accents` for the old way.
- Apps that go lower must change: `raikou.core.find_words` takes a `WordSearch`, `mark_pieces` is gone, `raikou.style.title_recipe` takes a size and an alignment, and `Highlight`'s `whole_words` field is now in `search`.

**Checked**
- All tests, check, lint, and the layer and docs scripts, before each commit.
- Every new look was rendered in both themes and looked over.
- Not tried in a real window or with VoiceOver. Things that move were only rendered standing still.

**Issues**
- What is still missing is in the [comparison](../comparison.md) and each component's own list. Most of it waits for Blood.

## Checking a milestone

```sh
blood check
blood test
blood lint
sh scripts/check_layers.sh
blood run gallery.main
```

To save the gallery as an image without opening a window:

```sh
blood build gallery.main -o /tmp/gallery
/tmp/gallery --headless-render /tmp/gallery.png --frames 4
```
