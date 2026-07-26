# SLDS Alpha — Figma-first implementation plan

**Figma authority:** `SLDS_Alpha V0.1` (`FicNTPKmH6HF7KZaZYRDKG`)  
**Scan date:** 2026-07-26  
**Delivery rule:** Flutter is implemented and visually approved against Figma before the matching Next.js component is ported to Storybook.

The machine-readable, captured source contract is in
[`design/figma/core-components.json`](../design/figma/core-components.json).

## What the scan found

The Figma library is organized into six component areas:

| Figma area | Examples found | Delivery focus |
| --- | --- | --- |
| Actions | Button, Icon Button, Floating Action Button, Link Button, Button Group | Button family |
| Input | Text Input, Textarea, Dropdown, Checkbox, Radio, Toggle, Password, OTP, Search, Date, Range, Upload, Combo Box | Form foundations first |
| Navigation | Top Navigation Bar, Bottom Navigation, Tabs, Breadcrumb, Sidebar, Pagination, Pull to Refresh | Top navigation first |
| Display | Badge, Avatar, Divider, Tooltip, Chips, List Item, Service Card, Icon Card, Accordion | Badge in core batch |
| Feedback | Progress Bar, Error State, Badge, Notification Banner | Later batch |
| Overlay | Dialog, Confirmation Dialog, Side Panel, Popover | Dialog in core batch |

The existing Flutter package already contains implementations or earlier prototypes for Button, Input, Text Area, Checkbox, Radio, Toggle, Dropdown, Badge, Dialog, Card, Accordion, Avatar, Chip, Tooltip, Progress, Snackbar, Tabs, Pagination, List and Navigation Drawer. These are **not approval evidence**: each must be reconciled with its Figma source before it is catalogued or ported.

## Source-of-truth component map

| Priority | Component | Figma node | Planned Flutter output | Planned web output |
| ---: | --- | --- | --- |
| 0 | Button | `213:1969` | `SldsButton` | `SldsButton` Storybook story |
| 0 | Icon Button | `217:9203` | `SldsIconButton` | Next.js port after Flutter approval |
| 1 | Text Input | `391:2787` | `SldsTextInput` plus Form Field contract | Storybook component |
| 1 | Textarea | `515:991` | `SldsTextArea` | Storybook component |
| 1 | Dropdown | `543:6439` | `SldsDropdown` | Storybook component |
| 1 | Checkbox | `542:442` | `SldsCheckbox` | Storybook component |
| 1 | Radio | `541:307` | `SldsRadio` / group contract | Storybook component |
| 1 | Toggle | `543:6036` | `SldsToggle` | Storybook component |
| 2 | Badge | `459:1448` | `SldsBadge` | Storybook component |
| 2 | Dialog | `533:3910` | `SldsDialog` | Storybook component |
| 2 | Top Navigation Bar | `346:3816` | `SldsHeader` / navigation contract | Storybook component |
| 2 | Form Fieldset | `1097:5141` | `SldsFormField` wrapper | Storybook component |

## Implementation sequence

### Phase 0 — shared catalog and evidence baseline

1. Freeze metadata, node dimensions, screenshots and SHA-256 checksums under `design/figma/<component>/` for every planned component.
2. Extend the Widgetbook and Storybook catalog shells with the same component naming, Figma URL, import snippet, constructor/props reference and documented contract headings.
3. Define a shared test manifest: visual matrix, interaction, keyboard, semantics/accessibility, responsive viewports, locale labels, light/dark/high-contrast, and reduced-motion coverage.
4. Add a CI job that runs Flutter analysis/tests/goldens and web lint/Storybook tests/build. Cloud publishing remains an explicit follow-up when credentials are supplied.

### Phase 1 — actions foundation

1. Complete the Button review artifact, then obtain visual approval.
2. Complete Icon Button: fixed-dimension golden matrix, frozen-Figma-versus-Flutter review image, Widgetbook controls and local approval.
3. Only after each Flutter approval, port the matching component to Next.js/Storybook with the same variant/state matrix and tests.
4. Defer FAB, Link Button and Button Group until the Button contracts and tokens are accepted.

### Phase 2 — form controls

Implement in this order: Form Field wrapper, Text Input, Textarea, Checkbox, Radio, Toggle, Dropdown.

The Form Field wrapper owns labels, descriptions, required indicator, validation message, error association and field spacing. Inputs consume that contract rather than duplicating accessibility behavior. For every control, capture all Figma variants/states before code changes and test keyboard behavior (Tab, arrows where applicable, Space/Enter), errors, disabled, focus treatment and long Sinhala/Tamil labels.

### Phase 3 — feedback and overlay

1. Badge, including every semantic status represented in Figma.
2. Dialog, including focus trapping, Escape behavior, accessible title/description association, modal scroll behavior and responsive presentation.
3. Treat Confirmation Dialog, Notification Banner, Progress and Error State as the next candidates once the core batch has been approved.

### Phase 4 — navigation

Implement Top Navigation Bar after Dialog because both require robust focus management. Its acceptance suite covers desktop/mobile layouts, overflow behavior, current-page semantics, keyboard navigation, language expansion and contrast modes. Bottom navigation, tabs, breadcrumbs, sidebar and pagination follow after the top-nav contract is stable.

### Phase 5 — display and expanded inputs

Use the approved foundations to deliver Avatar, Divider, Tooltip, Chips, List Item, Card/Service Card, Icon Card and Accordion, then Password, OTP, Search, Date, Range, File Upload and Combo Box. This phase is intentionally after the core 12 so it reuses established typography, focus, validation and overlay conventions.

## Per-component definition of done

Before visual approval, every component must include:

1. A frozen Figma source record: file key, node ID, dimensions, capture timestamp, checksum and screenshot.
2. A Flutter Widgetbook entry with controls for supported variants, states, props, light/dark/high-contrast/reduced-motion modes, English/Sinhala/Tamil short and long labels, and mobile/desktop viewports.
3. Documentation: purpose, use/not-use guidance, anatomy, content guidance, accessibility, import snippet, Figma reference and full variant/state matrix.
4. Widget tests for component combinations, keyboard interaction, semantics, labels, disabled/loading behavior and relevant responsive/theme/locale behavior.
5. Fixed-dimension golden matrix plus representative locale and theme snapshots.
6. A Figma-versus-Flutter review artifact. A reviewer approves that artifact before a matching Next.js implementation starts.
7. A Next.js Storybook port only after Flutter approval, with Controls, generated API/prop docs, three-language examples, accessibility checks, interaction tests, responsive testing, visual regression target and Figma reference.

## Approval gates and ownership

| Gate | Evidence | Outcome |
| --- | --- | --- |
| Figma completeness | Required variants, states, themes and language typography exist in Figma | Missing design states block approximation in code |
| Flutter technical | Analysis, widgets, semantics and goldens pass | Component is reviewable |
| Flutter visual | Figma-vs-Flutter artifact accepted | Matching Next.js port may begin |
| Web technical | Storybook build, interaction and accessibility tests pass | Web component is reviewable |
| Web visual | Figma comparison and visual regression accepted | Component is accepted for SLDS Alpha |
| Publish | Widgetbook/Storybook Cloud credentials supplied | Cloud approval link is published |

## Immediate next work

1. Finish the Icon Button Flutter review artifact and request its visual approval.
2. Begin the Form Field wrapper scan and contract only after that approval.
3. Do not start further Next.js ports until their Flutter counterparts have passed the visual gate.
