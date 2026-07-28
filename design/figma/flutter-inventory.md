# SLDS_Alpha V0.1 — Flutter source inventory

## Status correction — 2026-07-26

The initial Figma scan was incomplete. It covered only the first known
component nodes and did not traverse the file's dedicated component pages.
Those pages do contain further SLDS components. The approved 12-component
Flutter batch remains valid; it is **not** the full Figma inventory.

## Authoritative Figma source inventory — 2026-07-26

Direct traversal of every nested `COMPONENT` and `COMPONENT_SET` on the six
dedicated SLDS pages found **89 source components**. This includes components
inside the Actions section frame, which the initial top-level-only scan missed.

| Page | Count | Figma source components |
| --- | ---: | --- |
| Actions | 2 | Button; Icon Button |
| Input | 31 | Text Input; Mobile Number; Input with prefix/suffix; Input Mask; Password; OTP Verification; Text Area; Input with prefix/suffix/Error Summary; dropdown list item; Radio; Checkbox; Upload; Combo Box; Dropdown; Toggle; Search Bar; Base Date Component; Date Pickers; Time Picker; Newsletter signup; Contact Form; Form Fieldset; Slider Blocks; Range Slider; Date Range Pickers; Feedback Widget; Filter Buttons; Filter Dropdown; Check Button; Filters Side Bar; Filter Top Bar |
| Navigation | 22 | Bottom tab bar; Bottom Navigation element; Pull to refresh; Tab strip; Tab Element; Home In; Status bar; Top Navigation Bar; Breadcrumb Blocks; Sidebar Navigation; Pagination; Top Header Bar; Back to Top; Cookie; Masthead; Main Navigation; Flyout; Flyout Mobile; Banner; Footer; InPage Navigation; Skip Link |
| Display & Data | 19 | Step Indicator; Divider; Avatar; Tooltip; Chips; List Item; Summary List; Process List; Service Card; Icon Card; Accordion (`533:3035`); Slot; Table Blocks; Inset; Summary Box; News Card; Description List; Warning Text; Panel |
| Feedback & Status | 10 | progressbar element; Alert Dialog; Snack Bar; Stepper; Progress Bar; Empty State; Error State; Loading Spinner; Badge; Notification Banner |
| Overlay | 5 | Dialog; Bottom Sheet; Confirmation Dialog; Side Panel; Popover |

The source-node dimensions are reference geometry, not application layout
constraints: Flutter components must stay responsive and accept parent
constraints and appropriate overrides. No component may be called
Figma-exact until it has a captured source node, documented contract,
Widgetbook entry, and Flutter verification.

## Implementation coverage — ongoing

The source inventory contains 89 Figma components. The following have a
dedicated Flutter export, source reference, Widgetbook entry, and focused
verification: Button, Icon Button, Text Input, Text Area, Mobile Number, Input with Prefix/Suffix, Input Mask, Password, Upload, Search Bar, Combo Box, Date Picker, Time Picker, Newsletter signup, Contact Form, Form Fieldset, Slider Blocks, Date Range Pickers, Feedback Widget, Filter Dropdown, Filter Side Bar, Filter Top Bar, Bottom tab bar, Pull to refresh, Breadcrumb Blocks, Pagination, Sidebar Navigation, Back to Top, Cookie, Skip Link, Masthead, Banner,
Checkbox, Radio, Toggle, Badge, Dialog, Alert Dialog, Bottom Sheet,
Confirmation Dialog, Side Panel, Popover, Header, Dropdown, Accordion,
Avatar, Tooltip, Chip, Divider, List Item, Service Card, Step Indicator,
Icon Card, Process List, Summary List, Slot, Inset, Description List, Warning
Text, Panel, Table Blocks, News Card, Summary Box, Loading Spinner,
Notification Banner, Empty State, Error State, Progress Bar, OTP Verification,
Base Date Component, Check Button, Range Slider, Filter Button, Main
Navigation (`1017:32750`), Flyout (`1017:32937`), and Flyout Mobile
(`1018:33957`), Footer (`1052:36390`), and In-Page Navigation (current
Figma source `1342:7368`; the previously recorded `1055:1355` node is stale).

This is deliberately **not** a completion claim: remaining Figma source
components, especially Input composites, Navigation, time/range pickers,
filters, and several Feedback components, still require their
own captured contract and implementation before Next.js work begins.
