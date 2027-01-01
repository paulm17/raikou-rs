# Still open

What raikou doesn't have or do yet. This page holds missing components and what affects all of them. Each component's own list is in its `tbd.md`.

## What the marks mean

- **To do:** agreed or unfinished work, including checks to do by hand.
- **Blocked by Blood:** Blood 0.0.30 or its `ui` can't do it. Look again at each upgrade.
- **Ignored:** left out on purpose, in the milestone named.
- **Undecided:** a gap compared with Mantine, or a limit of ours, that nobody has decided on. Ask Paul before building it.

## To do

- Try M10 to M14 by hand in a real window, and with VoiceOver. The tests drive `ui` without a window, and pictures were rendered straight to files. Each component's own list names what matters most. FileInput was tried in a real window, but not with VoiceOver.
- Connect Lightbox's download to a file picker. See [Lightbox](lightbox/tbd.md).
- Arrow keys in a [RadioGroup](radio_group/tbd.md).

## Blocked by Blood

### Components
- **AspectRatio and BackgroundImage:** waiting. Both fill their parent's width and work out the rest from it, and `ui` can't say how wide a parent is. They can't be done until Blood can. Paul decided this on 2027-01-01. Look for it at each Blood upgrade.
- **Dropzone:** works through our own Objective-C until Blood delivers dropped files. Try a real drop after every Blood update: see [Dropzone](dropzone/develop.md).

### Every component
- **Focus ring:** it is Blood's, thinner than Mantine's and grey, and can't be restyled.
- **Pressed look:** buttons darken instead of moving down.
- **Gradients:** left to right or top to bottom only, and they don't darken when pressed.
- **Percentages:** `ui` can't lay them out, so `Length` has none, and many components need a size in points.
- **Selecting text:** text that can't be edited can't be selected or copied.
- **Screen reader roles:** Blood's Mac window passes on fewer than Blood has. Radio buttons and images arrive as groups, and sliders as buttons.
- **Tab stops:** everything clickable is one.

### Every app
- **C code:** apps must approve the C code in Blood's `ui`, with `allow_ffi: true`.
- **Pictures:** they must be uploaded from a window loop of the app's own.
- **Package layers:** Blood doesn't enforce them. `scripts/check_layers.sh` does.
- **One import:** Blood can't re-export names, so there is no single `raikou` package.

## Ignored

- **PasswordInput:** out of scope, decided by Paul on 2027-01-01. Blood's `ui` has no field that hides what is typed on the Mac; only its iOS text editor has one. Drawing dots over an ordinary field isn't enough, because the text could still reach the clipboard or a screen reader. It was also skipped in M11.
- **Transition:** out of scope, decided by Paul on 2027-01-01. Blood's `ui` has no skew and can't stretch in one direction only, so Mantine's `skew-up`, `skew-down`, `scale-x` and `scale-y` can't be drawn. Components use `ui`'s own fades and springs instead: see [Motion](develop.md#motion).
- **FocusTrap:** out of scope, decided by Paul on 2027-01-01. Modal, Drawer and Popover already keep the keyboard inside themselves, so there is no public component.
- **ColorInput, ColorWheel** and an eyedropper: left out of M14.
- **Notifications:** a queue of timed notifications, left out of M11. [Notification](notification/README.md) is the card only.
- **DataTable:** sorting and paging inside tables, left out of M10.
- **Scrolling:** scrollbars, scroll position, and taller rows in scrolling tables, left out of M10.
- **Text:** selection, rich text and Markdown, left out of M10.
- **Icons for other systems:** SF Symbols exist only on Apple's. Left out of M10.
- **React Flow, three.js, react-arborist and BlockNote:** no replacements, and no React code is ported.
- **Contrast:** white on a filled blue button is 3.6 to 1, and muted and error text about 3.0 to 4.0. Accessibility guidelines ask for 4.5. These are Mantine's colours, so they were kept.

## Undecided

- **Unused functions:** `blood lint --dead` lists 53 public functions that nothing here calls, and 32 that only tests call. Most are options that only an app would use, so none has been removed. The `unwired_export` rule, back on since Blood 0.0.30, doesn't find these.

### Limits of ours
- A change to "Reduce motion" is only noticed when the app starts, and only on macOS.
- The page can't be used while a popover, dropdown or menu is open, and the first outside click only closes it.
- A floating panel stays where it opened if the window is resized.
- Colours and sizes come from fixed lists. Mantine also takes any CSS value.
- The playground's code can be copied but not selected, and its card doesn't stack on a narrow window.

### More of Embla, for Carousel and Lightbox
Paul put all of these out of scope for now, in M13-pre. The work is an estimate.

| Behaviour | What it would add | Work |
|---|---|---|
| A fast swipe skips slides | Quicker browsing of long rows | Small |
| Autoplay | Slides that change by themselves. Must pause on hover and for reduced motion | Small |
| Fade | A calmer change between pictures | Small |
| Free scrolling with momentum | Natural for rows of cards | Medium |
| Slides of different widths | Mixed content in one row | Medium |
| Looping | No dead end at the last slide | Large |
| Auto height | The carousel fits each slide | Large: `ui` can't measure content before drawing it |

### Components raikou doesn't have
Mantine has 99 that raikou lacks, counting the ones above. Nobody has decided on the rest:

- **Primitives: layout, text and building blocks:** Typography
- **Simple: buttons, indicators and basic inputs:** NativeSelect, FileButton, Fieldset, Toggle, DownloadTrigger, ColorSwatch, SemiCircleProgress, NumberFormatter, EmptyState, Stat, Persona, DataList
- **Complex: composed inputs, overlays and navigation:** AngleSlider, HueSlider, AlphaSlider, PillsInput, PhoneInput, ComboboxPopover, Dialog, ActionBar, Toolbar, Scroller, OverflowList, TableOfContents, Marquee, CompareSlider, RollingNumber, Tilt, QRCode
- **Advanced: data, app structure and rich interaction:** Cascader, Mentions, Splitter, FloatingWindow, Tour
- **Dates (@mantine/dates):** Calendar, MiniCalendar, DatePicker, DatePickerInput, DateTimePicker, InlineDateTimePicker, MaskedDateInput, MonthPicker, MonthPickerInput, QuarterPicker, QuarterPickerInput, WeekPicker, WeekPickerInput, YearPicker, YearPickerInput, TimeInput, TimePicker, TimeGrid, TimeValue
- **Charts (@mantine/charts):** AreaChart, BarChart, LineChart, CompositeChart, PieChart, DonutChart, RadarChart, RadialBarChart, ScatterChart, BubbleChart, BarsList, Sparkline, Heatmap, FunnelChart, GaugeChart, BulletChart, Treemap, SunburstChart, SankeyChart, MatrixChart, WaffleChart, CandlestickChart
- **Schedule (@mantine/schedule):** Schedule, DayView, WeekView, MonthView, YearView, AgendaView, MobileMonthView, ResourcesSchedule, ResourcesDayView, ResourcesWeekView, ResourcesMonthView
- **Other Mantine packages:** EmojiPicker, ModalsProvider, RichTextEditor
- **CodeHighlight:** the playground has its own code panel, but it isn't part of the widget library.
