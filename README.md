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

- **Layout:** AppShell, Box, Card, Container, Flex, Grid, Group, Paper, ScrollArea, SimpleGrid, Stack
- **Text:** Blockquote, Code, Highlight, Kbd, Label, List, Mark, Spoiler, Title
- **Buttons and links:** ActionIcon, ActionIconGroup, Anchor, Burger, Button, CloseButton, CopyButton, UnstyledButton
- **Fields:** Autocomplete, ColorPicker, Combobox, DateInput, Dropzone, FileInput, JsonInput, MaskInput, MultiSelect, PinInput, Select, StepInput, TagsInput, Textarea, TextInput, TreeSelect
- **Choices and sliders:** Checkbox, Chip, Radio, RadioGroup, RangeSlider, Rating, SegmentedControl, Slider, Switch
- **Finding your way:** Breadcrumbs, MenuBar, NavLink, Pagination, Spotlight, Stepper, Tabs
- **Messages and progress:** Alert, LoadingIndicator, LoadingOverlay, NavigationProgress, Notification, ProgressBar, RingProgress, Skeleton
- **Things that open:** Accordion, Collapse, ContextMenu, Drawer, HoverCard, Menu, Modal, Popover, Tooltip
- **Showing things:** Avatar, AvatarGroup, Badge, Carousel, Icon, Image, Indicator, Lightbox, Pill, Sortable, Table, ThemeIcon, Timeline, Tree
- **Small helpers:** Divider, InputLabel, ThemeScope, TitleBar, Trigger

## Learn more

- [Component map](docs/components/README.md): how to use, change or add each component. AI tools should start here too.
- [Compared with Mantine](docs/comparison.md)
- [What is still open](docs/components/tbd.md)
- [History](docs/history/MILESTONES.md): what each milestone added

Raikou is young, and so is Blood. Expect both to change.
