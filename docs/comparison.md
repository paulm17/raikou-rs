# Raikou compared with Mantine

Pages for each component are in the [map](components/README.md).

Raikou at the end of M14, with Textarea and a JsonInput of several lines added since, against Mantine 9.9.2 (the copy in `mantine/`), on 2026-12-28. Hooks and `@mantine/form` are left out.

This compares the options and code on each side. The components weren't run next to each other. The Mostly and Partly ratings are judgement calls.

**Matches functionality**

- **Yes:** does what Mantine's does.
- **Mostly:** only smaller options are missing.
- **Partly:** a main feature is missing.
- **–:** not in raikou.

The main gaps are listed, not every missing option. These apply almost everywhere, so they aren't repeated or counted against a component:

- Colours and sizes come from fixed lists. Mantine also takes any CSS value.
- Icons are SF Symbols, so they only show on Apple systems.
- Gradients run left to right only.
- Web-only options, such as CSS classes, refs and hidden form inputs, don't apply.

## Summary

| Group | Mantine | In raikou | Yes | Mostly | Partly | Missing |
|---|--:|--:|--:|--:|--:|--:|
| 1. Primitives: layout, text and building blocks | 30 | 26 | 8 | 9 | 9 | 4 |
| 2. Simple: buttons, indicators and basic inputs | 47 | 46 | 9 | 30 | 7 | 1 |
| 3. Complex: composed inputs, overlays and navigation | 44 | 25 | 0 | 13 | 12 | 19 |
| 4. Advanced: data, app structure and rich interaction | 9 | 4 | 0 | 1 | 3 | 5 |
| 5. Dates (`@mantine/dates`) | 20 | 1 | 0 | 0 | 1 | 19 |
| 6. Charts (`@mantine/charts`) | 22 | 0 | 0 | 0 | 0 | 22 |
| 7. Schedule (`@mantine/schedule`) | 11 | 0 | 0 | 0 | 0 | 11 |
| 8. Other Mantine packages | 10 | 5 | 1 | 2 | 2 | 5 |
| **Total** | **193** | **107** | **18** | **55** | **34** | **86** |

## 1. Primitives: layout, text and building blocks

| Component | Exists | Matches functionality |
|---|---|---|
| Box | Yes | Partly: padding is the same on every side, no margin |
| Stack | Yes | Yes |
| Group | Yes | Partly: wrapping must be told every width; no equal-width `grow` |
| Flex | Yes | Partly: no wrapping, reversed directions, or separate row and column gaps |
| Container | Yes | Yes |
| SimpleGrid | Yes | Mostly: no minimum column width, separate vertical gap, or parent-width breakpoints |
| Grid | Yes | Partly: always 12 columns; no offset, order, grow, or alignment |
| Paper | Yes | Yes |
| Text | Yes, as `Label` | Partly: no gradient, mixed styles in one text, or selecting; "…" only on one line |
| Title | Yes | Partly: no alignment, line limit, or size separate from its level |
| Divider | Yes | Mostly: no dashed or dotted lines; label is text only |
| Image | Yes | Partly: needs a size in points and a picture the app has uploaded; no fallback picture |
| UnstyledButton | Yes | Yes |
| Center | Yes | Yes |
| Space | Yes | Yes |
| AspectRatio | No | – |
| BackgroundImage | No | – |
| Overlay | Yes | Mostly: blur is a strength from 0 to 1, on a Mac only; gradients run across or down |
| Portal | Yes | Mostly: always over the whole window; no choice of target |
| FocusTrap | No | – |
| Transition | No | – |
| VisuallyHidden | Yes | Mostly: takes one point of room; VoiceOver calls it a group |
| FloatingIndicator | Yes | Mostly: drawn inside the chosen item; no messages when it starts or stops moving |
| Typography | Yes | Partly: takes parts instead of HTML; no bold words, links or tables inside text |
| Mark | Yes | Yes |
| Highlight | Yes | Partly: needs its width in points to wrap; one colour for all words; accents and case can't be set |
| Code | Yes | Mostly: long lines wrap instead of scrolling |
| Kbd | Yes | Yes |
| Blockquote | Yes | Mostly: the icon's circle takes up room above the quote instead of hanging outside |
| List | Yes | Mostly: items are plain text in one style |

## 2. Simple: buttons, indicators and basic inputs

| Component | Exists | Matches functionality |
|---|---|---|
| Button | Yes | Mostly: no Button.Group |
| ActionIcon | Yes | Mostly: groups can't include a text section |
| CloseButton | Yes | Mostly: the cross can't be swapped for another icon |
| Anchor | Yes | Mostly: one line only; screen readers call it a button |
| ThemeIcon | Yes | Yes |
| Badge | Yes | Yes |
| Avatar | Yes | Mostly: the avatars in a group must be given together |
| Loader | Yes, as `LoadingIndicator` | Partly: only the spinning arc; no bars or dots |
| Progress | Yes, as `ProgressBar` | Partly: one plain bar; no sections, labels, stripes, animation, or vertical form |
| LoadingOverlay | Yes | Mostly: dimming and indicator type can't be changed |
| Alert | Yes | Yes |
| Collapse | Yes | Partly: fades, but doesn't animate its height; no horizontal form |
| Skeleton | Yes | Mostly: must be told its size; can't take that of its content |
| Notification | Yes | Mostly: the card only, as in Mantine; no custom close button |
| Checkbox | Yes | Partly: no Checkbox.Group, Card, Indicator, or custom icon |
| Radio | Yes, as `Radio`, `RadioGroup` | Partly: no Radio.Card or Indicator; arrow keys don't move between options |
| Switch | Yes | Mostly: no Switch.Group or thumb icon |
| SegmentedControl | Yes | Mostly: options are text only and can't be disabled one at a time |
| Input | Yes, only `InputLabel` | Partly: the frame shared by text fields is internal, so apps can't build their own field with it |
| TextInput | Yes | Mostly: side sections hold only icons; no success or loading state |
| Textarea | Yes | Mostly: no read-only form, resize handle or bottom section; the wheel doesn't scroll it |
| PasswordInput | No | – |
| NativeSelect | Yes | Mostly: our own list, not the system's |
| FileButton | Yes | Mostly: the app opens the picker; file types are endings, not MIME types |
| FileInput | Yes | Mostly: the app opens the picker and sets the file types; no custom way to draw the names |
| Fieldset | Yes | Mostly: can't disable everything inside it at once |
| Chip | Yes | Mostly: the tick can't be swapped for another icon |
| Pill | Yes | Mostly: a group of pills is a Group; no dragging to reorder |
| Toggle | Yes | Yes |
| CopyButton | Yes | Partly: the app writes to the clipboard from its window loop |
| DownloadTrigger | Yes | Mostly: the app saves the file from its window loop |
| Burger | Yes | Yes |
| ColorSwatch | Yes | Yes |
| Indicator | Yes | Mostly: no pulse |
| RingProgress | Yes | Mostly: no section tooltips or gaps |
| SemiCircleProgress | Yes | Mostly: the move to a new value has one speed |
| Rating | Yes | Mostly: whole or half symbols only |
| NumberFormatter | Yes | Mostly: no numbers kept as text, so about 15 digits |
| Breadcrumbs | Yes | Yes |
| NavLink | Yes | Mostly: the right-hand side takes text or an icon, not any component |
| EmptyState | Yes | Yes |
| Stat | Yes | Mostly: the app keeps the countdown |
| Persona | Yes | Mostly: no fading dot for a state that is loading |
| DataList | Yes | Yes |
| Timeline | Yes | Mostly: line on the left only, always solid |
| Spoiler | Yes | Mostly: doesn't slide open; needs the text's width in points |
| Affix | Yes | Mostly: has to be drawn after the page; no z-index, because later ones are on top |

## 3. Complex: composed inputs, overlays and navigation

| Component | Exists | Matches functionality |
|---|---|---|
| Card | Yes | Mostly: no horizontal form |
| NumberInput | Yes, as `StepInput` | Partly: no prefix, suffix, thousands separator, or way to hide the arrows |
| Slider | Yes | Partly: no value label, mark labels, vertical form, or custom scale |
| Select | Yes | Partly: no option groups, disabled options, custom option content, or deselecting by picking again |
| Combobox | Yes | Partly: a searchable Select, not Mantine's toolkit for building custom dropdowns |
| MultiSelect | Yes | Partly: width in points; no option groups, disabled or custom options, or hiding picked ones; search is a separate field |
| Autocomplete | Yes | Partly: no option groups, disabled or custom options, clear button, or limit; the list doesn't follow a scrolling page |
| Tooltip | Yes, as `Trigger.tooltip` | Partly: text only; no arrow, delay, colour, pointer-following, or groups |
| Popover | Yes | Partly: fixed width in points; blocks the page while open; closing rules can't be changed |
| HoverCard | Yes, with `Trigger.hover_card` | Mostly: fixed width in points; no groups that share a delay |
| Menu | Yes, as `MenuItem`, `Trigger.menu`, `Trigger.context_menu` | Partly: submenus and right-click work; no checkbox or radio items, search, or opening on hover |
| Menubar | Yes, as `MenuBar` | Mostly: same item gaps as Menu |
| Modal | Yes | Partly: no full screen, hiding the cross, or turning off outside-click and Escape closing |
| Drawer | Yes | Partly: same gaps as Modal; fades instead of sliding; no offset or radius |
| Tabs | Yes | Mostly: no colour per tab, deselecting, or tabs at the right or bottom |
| Stepper | Yes | Mostly: no colour or custom finished icon per step, and icons are only on the left; the app draws the content |
| Accordion | Yes | Mostly: opens without a height animation; no custom arrow |
| Pagination | Yes | Mostly: no first and last buttons or custom icons |
| ScrollArea | Yes | Partly: vertical only, no scrollbar, and the app can't read or set the position |
| RangeSlider | Yes | Mostly: horizontal; values aren't shown while dragging |
| AngleSlider | No | – |
| HueSlider | No | – |
| AlphaSlider | No | – |
| TagsInput | Yes | Mostly: tags can't be reordered; unfinished text isn't added on leaving |
| PillsInput | No | – |
| PinInput | Yes | Mostly: boxes can't be changed one at a time; characters can't be hidden |
| MaskInput | Yes | Mostly: no custom tokens or optional parts; unfilled places aren't shown |
| PhoneInput | No | – |
| JsonInput | Yes | Mostly: no read-only form, and always two spaces a level; mistakes show while typing, and say where they are |
| ColorPicker | Yes | Mostly: hex only; no eyedropper |
| ColorInput | No | – |
| ColorWheel | No | – |
| ComboboxPopover | No | – |
| Dialog | No | – |
| ActionBar | No | – |
| Toolbar | No | – |
| Scroller | No | – |
| OverflowList | No | – |
| TableOfContents | No | – |
| Marquee | No | – |
| CompareSlider | No | – |
| RollingNumber | No | – |
| Tilt | No | – |
| QRCode | No | – |

## 4. Advanced: data, app structure and rich interaction

| Component | Exists | Matches functionality |
|---|---|---|
| Table | Yes | Partly: no footer, caption, or merged cells; scrolling tables hold only one-line text |
| Tree | Yes | Partly: no checkboxes, multiple selection, drag and drop, or connecting lines |
| AppShell | Yes | Partly: header, left rail and main area only; no footer, right side, resizing, or slide-in rail |
| TreeSelect | Yes | Mostly: a parent doesn't tick its children; no lazy loading |
| Cascader | No | – |
| Mentions | No | – |
| Splitter | No | – |
| FloatingWindow | No | – |
| Tour | No | – |

## 5. Dates (`@mantine/dates`)

| Component | Exists | Matches functionality |
|---|---|---|
| DateInput | Yes | Partly: typed `YYYY-MM-DD` only; no calendar, other formats, time, or presets |
| Calendar | No | – |
| MiniCalendar | No | – |
| DatePicker | No | – |
| DatePickerInput | No | – |
| DateTimePicker | No | – |
| InlineDateTimePicker | No | – |
| MaskedDateInput | No | – |
| MonthPicker | No | – |
| MonthPickerInput | No | – |
| QuarterPicker | No | – |
| QuarterPickerInput | No | – |
| WeekPicker | No | – |
| WeekPickerInput | No | – |
| YearPicker | No | – |
| YearPickerInput | No | – |
| TimeInput | No | – |
| TimePicker | No | – |
| TimeGrid | No | – |
| TimeValue | No | – |

## 6. Charts (`@mantine/charts`)

| Component | Exists | Matches functionality |
|---|---|---|
| AreaChart | No | – |
| BarChart | No | – |
| LineChart | No | – |
| CompositeChart | No | – |
| PieChart | No | – |
| DonutChart | No | – |
| RadarChart | No | – |
| RadialBarChart | No | – |
| ScatterChart | No | – |
| BubbleChart | No | – |
| BarsList | No | – |
| Sparkline | No | – |
| Heatmap | No | – |
| FunnelChart | No | – |
| GaugeChart | No | – |
| BulletChart | No | – |
| Treemap | No | – |
| SunburstChart | No | – |
| SankeyChart | No | – |
| MatrixChart | No | – |
| WaffleChart | No | – |
| CandlestickChart | No | – |

## 7. Schedule (`@mantine/schedule`)

| Component | Exists | Matches functionality |
|---|---|---|
| Schedule | No | – |
| DayView | No | – |
| WeekView | No | – |
| MonthView | No | – |
| YearView | No | – |
| AgendaView | No | – |
| MobileMonthView | No | – |
| ResourcesSchedule | No | – |
| ResourcesDayView | No | – |
| ResourcesWeekView | No | – |
| ResourcesMonthView | No | – |

## 8. Other Mantine packages

| Component | Exists | Matches functionality |
|---|---|---|
| Carousel | Yes | Mostly: needs a size in points; no looping, free scrolling, autoplay or custom icons |
| CodeHighlight | No | – |
| Dropzone | Yes | Partly: macOS only; can't refuse kinds or sizes of file |
| EmojiPicker | No | – |
| Lightbox | Yes | Partly: download only sends a message; no video, looping, pinch zoom or custom toolbar buttons |
| ModalsProvider | No | – |
| Notifications | No | – |
| NavigationProgress | Yes | Yes |
| Spotlight | Yes | Mostly: one shortcut letter; no custom filter or custom action content |
| RichTextEditor | No | – |

## Notes on missing ones

- **PasswordInput, Transition and FocusTrap** are out of scope, and **AspectRatio and BackgroundImage** are waiting for Blood. The reasons are in the [main list](components/tbd.md).
- **CodeHighlight:** the playground has its own code panel, but it isn't part of the widget library.

## Only in raikou

Icon, TitleBar and ThemeScope have no Mantine component that does the same job. Mantine takes icons from other libraries and sets themes through its provider.
