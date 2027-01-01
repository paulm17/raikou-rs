# Still open

What raikou doesn't have or do yet. This page holds missing components and what affects all of them. Each component's own list is in its `tbd.md`.

## What the marks mean

- **To do:** agreed or unfinished work, including checks to do by hand.
- **Blocked by Blood:** Blood 0.0.29 or its `ui` can't do it. Look again at each upgrade.
- **Ignored:** left out on purpose, in the milestone named.
- **Undecided:** a gap compared with Mantine, or a limit of ours, that nobody has decided on. Ask Paul before building it.

## To do

- Try M10 to M14 by hand in a real window, and with VoiceOver. The tests drive `ui` without a window, and pictures were rendered straight to files. Each component's own list names what matters most. FileInput was tried in a real window, but not with VoiceOver.
- Connect Lightbox's download to a file picker. See [Lightbox](lightbox/tbd.md).
- Arrow keys in a [RadioGroup](radio_group/tbd.md).
- Turn the `unwired_export` lint rule back on in `blood-lint.json`, to find public functions nothing uses. This was planned for M9.

## Blocked by Blood

### Components
- **Textarea:** `ui` draws multi-line text but doesn't connect typing to it. The other way is a thin one built from Blood's document and cursor functions.
- **PasswordInput:** `ui` has no way to hide typed text. If it is tried without that, the text must never reach the clipboard or screen readers. Skipped in M11.
- **Dropzone (M15):** `ui` doesn't tell an app when files are dragged in or dropped. Blood only reserves a slot for it (`CAP_FILE_DROP`), still so at 0.0.29: see [Blood issue 166](https://github.com/anomalyco/blood/issues/166). We won't write our own Objective-C for it. Test a real drop from Finder first, then plan it. The likely contents are in the [plan](../history/PLAN.md).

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

- **ColorInput, ColorWheel** and an eyedropper: left out of M14.
- **Notifications:** a queue of timed notifications, left out of M11. [Notification](notification/README.md) is the card only.
- **DataTable:** sorting and paging inside tables, left out of M10.
- **Scrolling:** scrollbars, scroll position, and taller rows in scrolling tables, left out of M10.
- **Text:** selection, rich text and Markdown, left out of M10.
- **Icons for other systems:** SF Symbols exist only on Apple's. Left out of M10.
- **React Flow, three.js, react-arborist and BlockNote:** no replacements, and no React code is ported.
- **Center and Space:** Stack and Flex can centre, and gaps cover most spacing.
- **Portal, FocusTrap and Overlay:** no public component, because Modal, Drawer and Popover do this themselves.
- **Contrast:** white on a filled blue button is 3.6 to 1, and muted and error text about 3.0 to 4.0. Accessibility guidelines ask for 4.5. These are Mantine's colours, so they were kept.

## Undecided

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
Mantine has 108 that raikou lacks, counting the ones above. Nobody has decided on the rest:

- **Primitives: layout, text and building blocks:** AspectRatio, BackgroundImage, Transition, VisuallyHidden, FloatingIndicator, Typography
- **Simple: buttons, indicators and basic inputs:** NativeSelect, FileButton, Fieldset, Toggle, DownloadTrigger, ColorSwatch, SemiCircleProgress, NumberFormatter, EmptyState, Stat, Persona, DataList, Affix
- **Complex: composed inputs, overlays and navigation:** AngleSlider, HueSlider, AlphaSlider, PillsInput, PhoneInput, ComboboxPopover, Dialog, ActionBar, Toolbar, Scroller, OverflowList, TableOfContents, Marquee, CompareSlider, RollingNumber, Tilt, QRCode
- **Advanced: data, app structure and rich interaction:** Cascader, Mentions, Splitter, FloatingWindow, Tour
- **Dates (@mantine/dates):** Calendar, MiniCalendar, DatePicker, DatePickerInput, DateTimePicker, InlineDateTimePicker, MaskedDateInput, MonthPicker, MonthPickerInput, QuarterPicker, QuarterPickerInput, WeekPicker, WeekPickerInput, YearPicker, YearPickerInput, TimeInput, TimePicker, TimeGrid, TimeValue
- **Charts (@mantine/charts):** AreaChart, BarChart, LineChart, CompositeChart, PieChart, DonutChart, RadarChart, RadialBarChart, ScatterChart, BubbleChart, BarsList, Sparkline, Heatmap, FunnelChart, GaugeChart, BulletChart, Treemap, SunburstChart, SankeyChart, MatrixChart, WaffleChart, CandlestickChart
- **Schedule (@mantine/schedule):** Schedule, DayView, WeekView, MonthView, YearView, AgendaView, MobileMonthView, ResourcesSchedule, ResourcesDayView, ResourcesWeekView, ResourcesMonthView
- **Other Mantine packages:** EmojiPicker, ModalsProvider, RichTextEditor
- **CodeHighlight:** the playground has its own code panel, but it isn't part of the widget library.
