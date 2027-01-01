# Raikou

Raikou is a library of ready-made parts for desktop apps written in Blood: buttons, fields, menus, tables and more. They look like [Mantine](https://mantine.dev), in light and dark, and draw in a real window without a browser.

```blood
raikou.widgets.button<Msg>("Save").variant(.Light).color(.Teal).on_click(.Save).build(mut v, "save", t)
```

## Try it

You need Blood 0.0.30, and preferably a Mac: icons, the file picker and dropped files don't work on other systems.

```sh
blood run playground.main
```

The playground has a page for nearly every component. Change its settings and copy the code it shows.

To see the components together on one page, run `blood run gallery.main`. To try dropping files and dragging rows, run `blood run drag_drop.main`.

## Components

- **Layout:** Affix, AppShell, Box, Card, Center, Container, Flex, Grid, Group, Overlay, Paper, Portal, ScrollArea, SimpleGrid, Space, Stack
- **Text:** Blockquote, Code, Highlight, Kbd, Label, List, Mark, NumberFormatter, Spoiler, Title, Typography
- **Buttons and links:** ActionIcon, ActionIconGroup, Anchor, Burger, Button, ButtonGroup, CloseButton, CopyButton, DownloadTrigger, FileButton, Toggle, UnstyledButton
- **Fields:** Autocomplete, ColorPicker, Combobox, DateInput, Dropzone, Fieldset, FileInput, Input, JsonInput, MaskInput, MultiSelect, NativeSelect, PinInput, Select, StepInput, TagsInput, Textarea, TextInput, TreeSelect
- **Choices and sliders:** Checkbox, Chip, ChipGroup, ChoiceGroup, Radio, RadioGroup, RangeSlider, Rating, SegmentedControl, Slider, Switch
- **Finding your way:** Breadcrumbs, MenuBar, NavLink, Pagination, Spotlight, Stepper, Tabs
- **Messages and progress:** Alert, EmptyState, LoadingIndicator, LoadingOverlay, NavigationProgress, Notification, ProgressBar, RingProgress, SemiCircleProgress, Skeleton
- **Things that open:** Accordion, Collapse, ContextMenu, Drawer, HoverCard, Menu, Modal, Popover, Tooltip
- **Showing things:** Avatar, AvatarGroup, Badge, Carousel, ColorSwatch, DataList, FloatingIndicator, Icon, Image, Indicator, Lightbox, Persona, Pill, Sortable, Stat, Table, ThemeIcon, Timeline, Tree
- **Small helpers:** Divider, InputLabel, ThemeScope, TitleBar, Trigger, VisuallyHidden

## Learn more

- [Component map](docs/components/README.md): how to use, change or add each component. AI tools should start here too.
- [Compared with Mantine](docs/comparison.md)
- [What is still open](docs/components/tbd.md)
- [History](docs/history/MILESTONES.md): what each milestone added

Raikou is young, and so is Blood. Expect both to change.
