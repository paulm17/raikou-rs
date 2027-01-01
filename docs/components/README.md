# Component map

Start here to find a component, see what it is joined to, or add a new one.

## How to use this

- **To use a component:** open its `README.md`. It has an example, every option and what the app must do.
- **To change one:** open its `develop.md`. It lists its files, what it uses, what uses it, and what to watch out for. Check everything under "Used by" afterwards.
- **To see what is missing:** open its `tbd.md`, or the [main list](tbd.md) for components that don't exist and issues that affect all of them.
- **To add one:** see below.

**Standalone** means its file uses no other widget file. **Knitted** means it does. Either kind can be used by others, so read both columns. Components can also share a look: `develop.md` lists those under "Looks and sums it calls".

A folder has the same name as the source file, in `crates/raikou-widgets`. The look of `button.blood` is usually in `crates/raikou-style/button_recipe.blood`.

## Adding a component

1. Look in the [main list](tbd.md) for why it isn't there yet, and in the [comparison](../comparison.md) for what Mantine has.
2. Follow the [rules for every component](develop.md).
3. Pick a similar one below to start from, and reuse what it uses:
   - Text field: [field_frame](_shared/field_frame.md), or wrap a [TextInput](text_input/develop.md). For several lines see [Textarea](textarea/develop.md)
   - Control with a label beside it: [choice_row](_shared/choice_row.md)
   - Button: [Button](button/develop.md), or [UnstyledButton](unstyled_button/develop.md) for your own content
   - Anything that floats: [overlays](_shared/overlays.md) and [overlay_layers](_shared/overlay_layers.md)
   - Dropdown list: [overlay_list](_shared/overlay_list.md)
   - Panel over a dimmed window: [dialog](_shared/dialog.md)
   - Long scrolling list: [list_state](_shared/list_state.md)
   - Slides: [slide_track](_shared/slide_track.md)
   - Text in several styles: [text_lines](_shared/text_lines.md)
4. Give it a folder here with `README.md`, `develop.md` and `tbd.md`, and a row below.
5. Update "Used by" on the pages of everything it uses, and run `scripts/check_docs.sh`.

`scripts/check_docs.sh --links` prints which widget files use which.

## Components

### Layout and text

| Component | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [Box](box/README.md) | `box.blood` | Standalone |  |  |
| [Stack](stack/README.md) | `stack.blood` | Standalone |  | flex, group |
| [Group](group/README.md) | `group.blood` | Knitted | stack | chip, flex, grid, multi_select |
| [Flex](flex/README.md) | `flex.blood` | Knitted | group, stack |  |
| [Container](container/README.md) | `container.blood` | Standalone |  |  |
| [SimpleGrid](simple_grid/README.md) | `simple_grid.blood` | Standalone |  |  |
| [Grid](grid/README.md) | `grid.blood` | Knitted | group |  |
| [Paper](paper/README.md) | `paper.blood` | Standalone |  |  |
| [Label](label/README.md) | `label.blood` | Knitted | text_lines | anchor, blockquote, data_list, dialog, divider, dropzone, fieldset, list, mark, number_formatter, typography |
| [Title](title/README.md) | `title.blood` | Knitted | text_lines | typography |
| [Divider](divider/README.md) | `divider.blood` | Knitted | label | data_list, timeline, typography |
| [Image](image/README.md) | `image.blood` | Standalone |  | typography |
| [UnstyledButton](unstyled_button/README.md) | `unstyled_button.blood` | Standalone |  | anchor |
| [Mark](mark/README.md) | `mark.blood` | Knitted | label |  |
| [Highlight](highlight/README.md) | `highlight.blood` | Knitted | text_lines | spoiler |
| [Code](code/README.md) | `code.blood` | Knitted | text_lines | typography |
| [Kbd](kbd/README.md) | `kbd.blood` | Standalone |  |  |
| [Blockquote](blockquote/README.md) | `blockquote.blood` | Knitted | icon, label | typography |
| [List](list/README.md) | `list.blood` | Knitted | icon, label, text_lines | typography |
| [Center](center/README.md) | `center.blood` | Standalone |  |  |
| [Space](space/README.md) | `space.blood` | Standalone |  |  |
| [VisuallyHidden](visually_hidden/README.md) | `visually_hidden.blood` | Standalone |  |  |
| [Overlay](overlay/README.md) | `overlay.blood` | Standalone |  |  |
| [Portal](portal/README.md) | `portal.blood` | Standalone |  | affix |
| [Affix](affix/README.md) | `affix.blood` | Knitted | portal |  |
| [FloatingIndicator](floating_indicator/README.md) | `floating_indicator.blood` | Standalone |  |  |
| [NumberFormatter](number_formatter/README.md) | `number_formatter.blood` | Knitted | label |  |
| [Typography](typography/README.md) | `typography.blood` | Knitted | blockquote, code, divider, image, label, list, text_lines, title |  |

### Buttons, indicators and basic inputs

| Component | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [Button](button/README.md) | `button.blood` | Knitted | icon, loading_indicator | button_group, copy_button, download_trigger, file_button |
| [ActionIcon](action_icon/README.md) | `action_icon.blood` | Knitted | icon, loading_indicator | action_icon_group, alert, close_button, copy_button, dialog |
| [ActionIconGroup](action_icon_group/README.md) | `action_icon_group.blood` | Knitted | action_icon, button_group |  |
| [CloseButton](close_button/README.md) | `close_button.blood` | Knitted | action_icon | notification |
| [Anchor](anchor/README.md) | `anchor.blood` | Knitted | label, unstyled_button | breadcrumbs, spoiler |
| [ThemeIcon](theme_icon/README.md) | `theme_icon.blood` | Knitted | icon |  |
| [Badge](badge/README.md) | `badge.blood` | Knitted | icon | button_group, tabs |
| [Avatar](avatar/README.md) | `avatar.blood` | Standalone |  | avatar_group, persona |
| [AvatarGroup](avatar_group/README.md) | `avatar_group.blood` | Knitted | avatar |  |
| [LoadingIndicator](loading_indicator/README.md) | `loading_indicator.blood` | Standalone |  | action_icon, button, field_frame, loading_overlay, notification, stepper |
| [ProgressBar](progress_bar/README.md) | `progress_bar.blood` | Knitted | overlays, trigger | navigation_progress |
| [LoadingOverlay](loading_overlay/README.md) | `loading_overlay.blood` | Knitted | loading_indicator |  |
| [Alert](alert/README.md) | `alert.blood` | Knitted | action_icon, icon |  |
| [Collapse](collapse/README.md) | `collapse.blood` | Standalone |  | accordion, nav_link |
| [Skeleton](skeleton/README.md) | `skeleton.blood` | Standalone |  | stat |
| [Notification](notification/README.md) | `notification.blood` | Knitted | close_button, icon, loading_indicator |  |
| [Checkbox](checkbox/README.md) | `checkbox.blood` | Knitted | choice_row, icon | chip, choice_group, color_picker |
| [Radio](radio/README.md) | `radio.blood` | Knitted | choice_row, icon | radio_group |
| [RadioGroup](radio_group/README.md) | `radio_group.blood` | Knitted | choice_group, choice_row, radio, tabs |  |
| [Switch](switch/README.md) | `switch.blood` | Knitted | choice_row, icon | choice_group |
| [SegmentedControl](segmented_control/README.md) | `segmented_control.blood` | Knitted | icon, tabs |  |
| [InputLabel](input_label/README.md) | `input_label.blood` | Standalone |  |  |
| [Textarea](textarea/README.md) | `textarea.blood` | Knitted | field_frame | json_input |
| [TextInput](text_input/README.md) | `text_input.blood` | Knitted | field_frame | autocomplete, date_input, mask_input |
| [FileInput](file_input/README.md) | `file_input.blood` | Knitted | field_frame, icon, overlay_list |  |
| [Chip, ChipGroup](chip/README.md) | `chip.blood` | Knitted | checkbox, group, icon |  |
| [Pill](pill/README.md) | `pill.blood` | Knitted | icon, overlay_list | multi_select, tags_input |
| [CopyButton](copy_button/README.md) | `copy_button.blood` | Knitted | action_icon, button |  |
| [Burger](burger/README.md) | `burger.blood` | Knitted | accordion |  |
| [Indicator](indicator/README.md) | `indicator.blood` | Knitted | text_lines |  |
| [RingProgress](ring_progress/README.md) | `ring_progress.blood` | Knitted | overlays |  |
| [Rating](rating/README.md) | `rating.blood` | Knitted | icon |  |
| [Breadcrumbs](breadcrumbs/README.md) | `breadcrumbs.blood` | Knitted | anchor, icon |  |
| [NavLink](nav_link/README.md) | `nav_link.blood` | Knitted | accordion, collapse, icon |  |
| [Timeline](timeline/README.md) | `timeline.blood` | Knitted | divider, icon |  |
| [Spoiler](spoiler/README.md) | `spoiler.blood` | Knitted | anchor, highlight |  |
| [ColorSwatch](color_swatch/README.md) | `color_swatch.blood` | Standalone |  |  |
| [SemiCircleProgress](semi_circle_progress/README.md) | `semi_circle_progress.blood` | Standalone |  |  |
| [Fieldset](fieldset/README.md) | `fieldset.blood` | Knitted | label |  |
| [NativeSelect](native_select/README.md) | `native_select.blood` | Knitted | overlays, select |  |
| [Toggle](toggle/README.md) | `toggle.blood` | Knitted | icon |  |
| [FileButton](file_button/README.md) | `file_button.blood` | Knitted | button |  |
| [DownloadTrigger](download_trigger/README.md) | `download_trigger.blood` | Knitted | button |  |
| [ButtonGroup](button_group/README.md) | `button_group.blood` | Knitted | badge, button | action_icon_group |
| [ChoiceGroup](choice_group/README.md) | `choice_group.blood` | Knitted | checkbox, field_frame, switch | radio_group |
| [Input](input/README.md) | `input.blood` | Knitted | field_frame |  |

### Composed inputs, overlays and navigation

| Component | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [Card](card/README.md) | `card.blood` | Standalone |  |  |
| [StepInput](step_input/README.md) | `step_input.blood` | Knitted | field_frame |  |
| [Slider](slider/README.md) | `slider.blood` | Standalone |  | range_slider |
| [RangeSlider](range_slider/README.md) | `range_slider.blood` | Knitted | slider |  |
| [Select](select/README.md) | `select.blood` | Knitted | field_frame, icon, menu_item, overlay_list, overlays, tree_select | native_select, tree_select |
| [Combobox](combobox/README.md) | `select.blood` | Part of select | see select | see select |
| [MultiSelect](multi_select/README.md) | `multi_select.blood` | Knitted | field_frame, group, icon, menu_item, overlays, pill, tree_select | overlays, tags_input, tree_select |
| [Autocomplete](autocomplete/README.md) | `autocomplete.blood` | Knitted | field_frame, menu_item, overlay_list, overlays, text_input | tags_input |
| [Tooltip](tooltip/README.md) | `trigger.blood` | Part of trigger | see trigger | see trigger |
| [Popover](popover/README.md) | `popover.blood` | Knitted | overlay_layers, overlays | hover_card |
| [HoverCard](hover_card/README.md) | `hover_card.blood` | Knitted | overlay_layers, overlays, popover |  |
| [Menu (MenuItem)](menu_item/README.md) | `menu_item.blood` | Standalone |  | autocomplete, menu_bar, multi_select, overlays, select, spotlight, tags_input, tree_select, trigger |
| [ContextMenu](context_menu/README.md) | `trigger.blood` | Part of trigger | see trigger | see trigger |
| [Trigger](trigger/README.md) | `trigger.blood` | Knitted | menu_item, overlays | progress_bar |
| [MenuBar](menu_bar/README.md) | `menu_bar.blood` | Knitted | menu_item, overlays |  |
| [Modal](modal/README.md) | `modal.blood` | Knitted | dialog, overlays |  |
| [Drawer](drawer/README.md) | `drawer.blood` | Knitted | dialog, overlays |  |
| [Tabs](tabs/README.md) | `tabs.blood` | Knitted | badge, icon | accordion, radio_group, segmented_control |
| [Stepper](stepper/README.md) | `stepper.blood` | Knitted | icon, loading_indicator |  |
| [Accordion](accordion/README.md) | `accordion.blood` | Knitted | collapse, icon, tabs | burger, nav_link |
| [Pagination](pagination/README.md) | `pagination.blood` | Knitted | icon |  |
| [ScrollArea](scroll_area/README.md) | `scroll_area.blood` | Standalone |  |  |
| [TagsInput](tags_input/README.md) | `tags_input.blood` | Knitted | autocomplete, field_frame, icon, menu_item, multi_select, overlays, pill |  |
| [PinInput](pin_input/README.md) | `pin_input.blood` | Standalone |  |  |
| [MaskInput](mask_input/README.md) | `mask_input.blood` | Knitted | field_frame, text_input |  |
| [JsonInput](json_input/README.md) | `json_input.blood` | Knitted | field_frame, textarea |  |
| [ColorPicker](color_picker/README.md) | `color_picker.blood` | Knitted | checkbox |  |
| [DataList](data_list/README.md) | `data_list.blood` | Knitted | divider, label |  |
| [EmptyState](empty_state/README.md) | `empty_state.blood` | Knitted | icon |  |
| [Persona](persona/README.md) | `persona.blood` | Knitted | avatar |  |
| [Stat](stat/README.md) | `stat.blood` | Knitted | icon, skeleton |  |

### Data and app structure

| Component | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [Table](table/README.md) | `table.blood` | Knitted | list_state |  |
| [Tree](tree/README.md) | `tree.blood` | Knitted | icon, list_state, overlay_list | tree_select |
| [TreeSelect](tree_select/README.md) | `tree_select.blood` | Knitted | menu_item, multi_select, overlay_list, overlays, select, tree | multi_select, overlay_list, overlays, select |
| [AppShell](app_shell/README.md) | `app_shell.blood` | Standalone |  |  |

### Dates

| Component | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [DateInput](date_input/README.md) | `date_input.blood` | Knitted | field_frame, text_input |  |

### From Mantine's other packages

| Component | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [Carousel](carousel/README.md) | `carousel.blood` | Knitted | icon, slide_track | lightbox |
| [Dropzone](dropzone/README.md) | `dropzone.blood` | Knitted | icon, label |  |
| [Lightbox](lightbox/README.md) | `lightbox.blood` | Knitted | carousel, icon, overlays, slide_track |  |
| [NavigationProgress](navigation_progress/README.md) | `navigation_progress.blood` | Knitted | progress_bar |  |
| [Spotlight](spotlight/README.md) | `spotlight.blood` | Knitted | icon, menu_item, overlay_layers, overlay_list, overlays |  |

### Only in raikou

| Component | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [Icon](icon/README.md) | `icon.blood` | Standalone |  | accordion, action_icon, alert, badge, blockquote, breadcrumbs, button, carousel, checkbox, chip, dropzone, empty_state, file_input, lightbox, list, multi_select, nav_link, notification, overlay_list, pagination, pill, radio, rating, segmented_control, select, sortable, spotlight, stat, stepper, switch, tabs, tags_input, theme_icon, timeline, toggle, tree |
| [Sortable](sortable/README.md) | `sortable.blood` | Knitted | icon, overlay_list |  |
| [TitleBar](title_bar/README.md) | `title_bar.blood` | Standalone |  |  |
| [ThemeScope](theme_scope/README.md) | `theme_scope.blood` | Standalone |  |  |

### Shared parts

These aren't components, but the components are knitted together through them.

| Part | Source | Kind | Uses | Used by |
|---|---|---|---|---|
| [choice_row](_shared/choice_row.md) | `choice_row.blood` | Standalone |  | checkbox, radio, radio_group, switch |
| [field_frame](_shared/field_frame.md) | `field_frame.blood` | Knitted | loading_indicator | autocomplete, choice_group, date_input, file_input, input, json_input, mask_input, multi_select, select, step_input, tags_input, text_input, textarea |
| [dialog](_shared/dialog.md) | `dialog.blood` | Knitted | action_icon, label, overlay_layers, overlays | drawer, modal |
| [list_state](_shared/list_state.md) | `list_state.blood` | Standalone |  | table, tree |
| [overlays](_shared/overlays.md) | `overlays.blood` | Knitted | menu_item, multi_select, overlay_layers, tree_select | autocomplete, dialog, drawer, hover_card, lightbox, menu_bar, modal, multi_select, native_select, overlay_layers, overlay_list, popover, progress_bar, ring_progress, select, spotlight, tags_input, tree_select, trigger |
| [overlay_layers](_shared/overlay_layers.md) | `overlay_layers.blood` | Knitted | overlay_list, overlays | dialog, hover_card, overlay_list, overlays, popover, spotlight |
| [overlay_list](_shared/overlay_list.md) | `overlay_list.blood` | Knitted | icon, overlay_layers, overlays, tree_select | autocomplete, file_input, overlay_layers, pill, select, sortable, spotlight, tree, tree_select |
| [slide_track](_shared/slide_track.md) | `slide_track.blood` | Standalone |  | carousel, lightbox |
| [text_lines](_shared/text_lines.md) | `text_lines.blood` | Standalone |  | code, highlight, indicator, label, list, title, typography |
