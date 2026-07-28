# Widgetbook ↔ Figma audit — 2026-07-28

## Scope and method

This is a live-source audit, not an approval claim. The six SLDS component
pages in Figma file `FicNTPKmH6HF7KZaZYRDKG` were read on 2026-07-28. Their
component-set properties, dimensions, text styles, states, booleans, slots,
and instance-swap properties were compared with the Flutter exports and
Widgetbook use-case inventory.

Figma has 89 source components in the six component areas. The Flutter package
has 85 `slds_*.dart` component files and Widgetbook has 70 use-case files with
98 annotated catalog entries.
Those counts are not one-to-one: several Flutter files are primitives, and
several Figma components are composites or component-set variants. Therefore,
every component below remains **unapproved** until it has a source-size capture
and a Figma-versus-Flutter image review.

## Findings

| Priority | Finding | Evidence | Required resolution |
| --- | --- | --- | --- |
| Resolved | Text Input used 15/20 `body1` for labels and required markers while the live Figma set uses 16/20 regular. | Figma `391:2787`; `SldsTypographyTokens.fieldLabel`; input-family source and golden captures. | A dedicated 16/20 `fieldLabel` token now supplies labels/required markers for Text Input, Text Area, Mobile Number, Masked Input, Combo Box, and Dropdown. The input and text-area Figma goldens were compared and updated after the source check. |
| Resolved | Existing Flutter components lacked catalog entries. | Structural inventory. | Widgetbook now includes Alert Dialog, Card, Footer, Icon Card, In-page Navigation, Inset, Navigation Drawer, Process List, Slot, Snackbar, Step Indicator, Summary List, Tabs, and Tag. Their catalog entries include Figma links and state/slot matrices. `focus` and `state` remain internal primitives. |
| Partially resolved | The Figma library includes action components with no corresponding Flutter contract. | Actions page: Floating Action Button, Link Button, Button Group, Bulk Action Bar, Action Menu, Sidebar Buttons, Pagination Buttons. | Floating Action Button, Link Button, Button Group, Bulk Action Bar, and Action Menu now have Flutter contracts and Widgetbook matrices. Sidebar Buttons and Pagination Buttons remain to be implemented or explicitly marked out of scope; do not imply that Button and Icon Button cover them. |
| P1 | Figma component properties are not uniformly represented in Widgetbook controls. | Input includes compact mode, show-title/helper/required/info/leading/trailing controls; Sidebar Navigation, Flyout, Filters, Bottom Sheet, and Pagination use slots. | Create a per-component matrix that enumerates every Figma `VARIANT`, `BOOLEAN`, `SLOT`, `TEXT`, and `INSTANCE_SWAP` property. Each Figma state must be selectable, and every slot must have an occupied and empty example. |
| P1 | Icon parity cannot be inferred from Material fallbacks. | 43 Material icon fallbacks in Widgetbook and 68 across component sources; Figma uses instance-swap icon properties and an icon library. | Replace review-critical fallback icons with the matching exported/vector icons, and test icon slot size independently from the container size. |
| P1 | Figma dimensions are reference geometry, not fixed application widths. | Figma includes 390/393px mobile, 361px form, 432px card, 840px panel, and 1480px desktop references. | For each catalog example, compare at the source reference width and at 390px and 1440px viewports. Components must clamp to parent constraints and preserve their documented icon/text slot dimensions. |

## Live Figma state inventory

| Area | Verified live contracts that must be represented in Flutter/Widgetbook |
| --- | --- |
| Actions | Button and Icon Button: 4 types × 4 sizes × 6 states = 96 variants each. Also Floating Action Button has 3 types × 6 states; Link Button has 2 types × 2 states; Button Group has text/icon and selected/disabled/hover states plus a slot. |
| Input | Text Input: 4 states × compact, with six visibility/icon properties. OTP: 3 sizes × 8 states. Upload: default/uploading/success/failed. Combo Box: default/filling/multi-select/input-expanded × compact. Search Bar: web/mobile × four states. Slider: default/focused/hover/pressed/disabled. |
| Navigation | Bottom navigation active/default/pressed, Header default/progress, Breadcrumb default/current/disabled, Sidebar expanded/collapsed with six slots and a Tooltip boolean, Pagination five layouts with number slots, Flyout four layouts with ten slots, In-page Navigation 4 levels × 5 states. |
| Display & Data | Avatar: 7 sizes × 3 content types; Chips: 4 content combinations × compact; List and Service Card: four states plus slots/badge controls; Icon Card: 3 states with a slot; Accordion: collapsed/expanded; Table Cell Elements: 12 variants. |
| Feedback & Status | Progress Bar: 0–100% in 10% steps; Badge: 13 semantic types; Notification Banner: four types plus link visibility; Error State: four types; Empty State contains a slot. |
| Overlay | Bottom Sheet has content slot and independent close/back visibility; Popover has Basic/Minimal/Advance variants. |

## Typography baseline from the live source

The dominant SLDS body/component styles are Google Sans Regular 16/20, 14/22,
12/16, and 12/18 (+0.2 tracking), plus Google Sans Medium 18/24, 18/28,
20/32, 24/36, and 26/28. Headers additionally use 20/40 bold (-0.5), 22/36
bold (-0.5), 28/40 bold (-0.2), 36/44 medium (-2), and 44/56 bold (-0.3).

The source includes a small number of Inter, SF Pro, Manrope, and DM Sans
examples. Those must be confirmed as intentional embedded-content styles before
they enter the SLDS token set; they are not a reason to substitute a fallback
font throughout Flutter.

## Acceptance gate for every component

1. Record the Figma node id and enumerate all properties in the use-case file.
2. Use named typography, colour, dimension, radius, elevation, and icon tokens;
   no raw design values in component widgets.
3. Provide default, hover, focus, pressed/active, selected, disabled, loading,
   error, success, empty, and expanded/collapsed states when Figma supplies
   them. Mark unsupported Figma states explicitly rather than omitting them.
4. Exercise every nested slot with both populated and empty examples.
5. Capture Flutter at the Figma reference geometry, 390px mobile, and 1440px
   desktop, then attach the side-by-side comparison before marking it approved.

## Immediate remediation completed in this audit

Service Card and Summary Box now consume named Figma-backed semantic colour
tokens instead of embedding raw colour values. This restores theme scaling and
makes the token-parity test pass without changing their live-Figma light-mode
appearance.

Input-family labels and required markers now use a dedicated Figma 16/20 token
instead of inheriting the 15/20 mobile body style. The corresponding Text Input
and Text Area goldens were compared to the stored Figma component-set captures
before they were updated.

The live Typography foundation was also reconciled into
`SldsTypographyTokens`: Mobile Body 1 (16/20), Mobile Title 1 (18/24), Mobile
Heading 2 (24/32), Mobile Heading 3 (22/36, -0.5 tracking), and Desktop
Heading 4 (24/32, -0.1 tracking) now match their named Figma styles. The
`typography_figma_parity_test.dart` test locks all exported source-backed type
contracts, including font family, size, line height, weight, and tracking.

Five Action components that were absent from the package now expose the live
Figma contracts in both Flutter and Widgetbook: Floating Action Button (3 types
× 6 states, 56px container and 24px icon slot), Link Button (2 types × 2
states, 16/20 text), Button Group (text-and-icon and icon nested slots), Bulk
Action Bar (primary plus two icon-action slots), and Action Menu (five semantic
action slots). `action_components_pilot_test.dart` locks their state coverage,
reference geometry, responsive clamping, and populated nested-slot behavior.

In-page Navigation now follows Figma component set `1342:7368` at its source
geometry: level 1 is 368×60 with centered Google Sans Medium 18/28 text,
level 2 is 368×38 by default and 368×46 with its 312px divider in the other
states, level 3 is 368×38 by default and 368×36 otherwise, and level 4 is
368×24 with a fitted 16px icon slot and Google Sans Regular 12/16 text. Its
Widgetbook use case enumerates all four levels and all five Figma states.
The 368px reference width is a maximum constraint, so narrow parents clamp
without overflow instead of forcing the Figma desktop width.

Pagination component set `1023:34230` now preserves its live source contract:
all five layouts use a centered 68px-high row, 36px page controls, 12px gaps,
Google Sans Regular 14/22 labels, and 20px icon slots. First/last controls are
limited to the Start, Middle, and End layouts and appear before/after the
previous/next controls as in Figma. Widgetbook supplies the source-number
slots for each layout instead of unrelated range and page-size metadata.

Side Panel source `1165:2587` now uses its 400×1052 reference composition:
76px title and footer regions, a 900px content region, 36px action/close
controls with a 20px close icon, Google Sans Medium 20/32 (-0.1) title, and
Google Sans Regular 16/26 inherited content text. Widgetbook covers both the
source populated regions and the optional close/footer-empty composition.

Popover component set `1186:1353` now preserves Basic (300×108), Minimal
(167×42), and Advance (300×164) source geometry. Basic/Advance use the source
16/26 title and 12/18 (+0.2) description styles; Minimal uses its 167px
reference width instead of stretching. Widgetbook includes both Figma source
variants and the independent Advance action-slot cases.

Bottom Sheet source `533:4755` now preserves its 361×480 reference layout:
the 36px back/close controls retain 20px icon slots, the title is Google Sans
Medium 18/24, the drag indicator is 50×5, and its content slot starts at x20
with a 321×380 minimum region. Widgetbook includes the source full-controls
case plus each supported optional-control combination.

Confirmation Dialog source `1165:1272` now preserves its 462×192 reference
composition: 18/28 medium title, 14/22 description, 32px action separation,
and two 36px action slots with an 8px gap. Widgetbook carries both the source
two-action dialog and the supported primary-action-only composition.

Dialog source `533:3910` now preserves its 300×178 source frame, Google Sans
Medium 18/28 title, Google Sans Regular 14/22 three-line description, 20px
action separation, and 36px nested action slots. Widgetbook includes the
source two-action dialog and the supported primary-only slot composition. Its
older golden baseline is intentionally not accepted as evidence because it
predates this source correction and local capture lacks Google Sans.

Snackbar source `408:3047` now preserves its 361×68 composition: Google Sans
Regular 14/22 title, 12/18 (+0.2) description, and a 36px medium action button
instead of the previous 28px small button. Widgetbook includes the source
populated action and the optional empty action slot alongside legacy state
review entries.

Alert Dialog source `430:4660` is now separate from Dialog: it preserves the
300×152 frame, 18/28 title, two-line 14/22 description, 20px action gap, and
36px Decline/Confirm slots. Widgetbook uses the source content and actions;
the legacy optional cancellation action remains supported and scales in the
same nested action row.

Feedback Widget source `1117:1619` now uses its 404×112 composition, Google
Sans Medium 18/28 question, 12px action gap, and two 180×36 nested button
slots. The existing narrow-width stacked treatment remains as responsive
behavior outside the single Figma source variant.

Banner source `1025:34665` was revalidated as five 800×52 variants: the
Default content starts at x12, while Warning, Error, Success, and Information
use a 28px nested icon button with a 16px icon at x12 and 14/22 text at x44.
The reference height is now explicit while parent-width clamping remains.

Loading Spinner source `459:1328` now preserves its 393×98 layout, centered
72px spinner slot, 6px label gap, and Google Sans Regular 16/20 label. The
Figma `loading_gray` image asset is not present in the repository, so the
existing vector painter remains a temporary visual substitute rather than an
approval claim.

Cookie consent source `1009:30715` now uses Google Sans Medium 18/28 titles
for Default/Expanded, 12px gaps between paired 150px actions, and exact
Minimal 100px action slots with a single 10px gap. Widgetbook now exercises
the Default, Expanded (five preference rows), and Minimal source layouts.

Back to Top source `1002:7338` was verified without implementation changes:
its Default, Hover, and Pressed variants are 60px circles with a centered
36px icon-button region and 20px CaretUp slot. The pilot test now locks both
outer and nested icon geometry.

Skip Link source `1237:9375` now uses a source-shaped 20px ArrowSquareRight
vector instead of a Material arrow fallback. Its 264×56 shell, inner 256×48
button, and Google Sans Medium 18/24 label remain source-locked; custom
trailing content is fitted into the same 20px slot.

Avatar source `502:3768` has been revalidated across all seven size variants
and its three Figma types. The 16/20/24/32/40/48/56px shells, Google Sans text
metrics (9.6/12.8 through 22/36), and 11.2/14/16/20/24/24/28px icon slots are
now locked by focused tests and selectable independently in Widgetbook.

Button source `213:1969` now renders its actual 28/36/48/56px Figma visual
heights rather than wrapping smaller controls in a 48px visual shell. Its
labels explicitly receive the source 14/24, 16/20, or Medium 18/24 styles,
and the 16/20/20/24px leading/trailing icon slots are tested across all size
contracts. Widgetbook already exposes the full 4 type × 4 size × 6 state
matrix and independent leading/trailing icon booleans. Reference English width
is intentionally not asserted from local raster output because Google Sans is
not installed; label width must remain content-driven for localization.

Icon Button source `217:9203` was revalidated at 28/36/48/56px with its
16/20/24/24px nested icon slots. Widgetbook now uses the source-shaped outline
Plus vector from the live default variant, replacing its Material `add`
fallback, and its 96 state/type/size combinations plus slot scaling are
covered by focused tests.

Checkbox source `542:442` now uses its 12px Default and 18px Large nested
check/minus mark slots rather than Material glyph sizing (previously 8px and
16px). The mark is rendered from the source-shaped Figma vector geometry;
Widgetbook includes every Size × Indeterminate × Checked × Focused × Disabled
combination. Radio source `541:307` now uses its correct 6px Default and 8px
Large selected-dot geometry, with its complete Size × Selected × Focused ×
Disabled matrix catalogued. Toggle source `543:6036` was verified at the
50.4×28 track and 22.4×22.4 thumb geometry; its six source states were
already represented in Widgetbook.

OTP source `515:803` retains its 44×60, 48×68, and 56×80 cell geometries but
now applies the actual Figma digit styles: Small is Google Sans Medium 26/28,
while Medium and Large are Google Sans Bold 22/36 with −0.5 tracking. The
Widgetbook Filled examples now provide a visible digit rather than rendering
the source state as an empty cell; every three-size/four-state combination is
already displayed in its matrix.

Upload source `543:5715` now preserves its actual 361×88 Default frame and
361×82 Uploading/Success/Failed frames. Its border-aware 7px Flutter inset
places the 48px default action and 24px/36px status/remove slots at Figma’s
8px visual inset without expanding the reference frame. The label/required
marker uses 16/20, helper and status copy use 12/16, and Widgetbook includes
all four states plus an occupied/empty remove-action composition.

Search Bar source `797:8840` now exposes its Figma Device property: Web uses
the 362×52 field reference and Mobile uses the 345×52 field nested in the
mobile shell. The source 16/20 field text and 20px leading search slot are
retained; Filled/Typing now use the live 28px clear control with a 16px
source-shaped X rather than Flutter Material’s 48px touch-target frame. Its
Widgetbook matrix shows both devices and all four documented field states.
Figma’s 393×852 Mobile typing/fill/search screens include Header, keyboard,
bottom navigation, and recent-search application content; those outer-shell
compositions are intentionally not claimed as `SldsSearchBar` parity.

Password Input source `510:2758` was revalidated at its 361×98 reference
composition: the 16/20 label/required marker, 361×52 field, 12/16 helper or
error copy, and 36px trailing eye action with a 20px icon slot are source
locked. Widgetbook now displays State × Show Password × Show Required rather
than a single visibility/required configuration for each state; the disabled
property remains represented by the disabled state contract.

Base Date Component source `1091:7673` was revalidated as a 40×40 day cell
with its Google Sans Regular 14/22 label. Widgetbook now exposes the full
five-state matrix together with Figma’s independent Left Panel and Right Panel
range-selection booleans, rather than only showing the five standalone states.

Time Picker source `1093:12339` now preserves its 258×394 desktop reference:
24px title icon, source 16/26 title and clock-label style, 44×40 and 49×40
time fields, 18/28 AM/PM controls, 204px clock, and equal 109×28 Cancel/Apply
slots. Button labels scale inside those fixed Figma slots instead of
overflowing when the local font fallback measures wider. The component relaxes
the fixed height only below the 258px source width, where its documented
responsive stacked controls require additional vertical space.

Warning Text source `1237:9377` now preserves its 760×44 reference frame,
Google Sans Medium 18/28 warning copy, and 28px source-shaped WarningCircle
slot. The Material error fallback was removed; the component still clamps and
wraps safely at narrow widths outside the single-line Figma reference.

Check Button source `1164:7065` now preserves both of its text-only selected
and deselected 42px variants. Its label uses the live 16/26 Google Sans
Regular style, and border-aware Flutter padding produces Figma’s 16px/8px
visual insets without inflating the outer control to 44px. The source has no
check icon, disabled state, or nested slot beyond its text property.

Range Slider source `1112:1635` was revalidated without implementation
changes. Its only three Figma variants are Default, 50%, and Disabled; all use
the 608×16 frame, 4px track, and 16px slider-block slot. Widgetbook already
shows those values and focused tests now lock their geometry rather than
inventing absent hover/focus/pressed variants.

Slider Blocks source `1110:1264` now preserves the 16×16 base thumb in all
five Figma states. Focused alone paints its 20×20 ring outside the 16px
component bounds; previously Flutter made every state 20px. Widgetbook already
exposes the complete Default/Hover/Pressed/Focused/Disabled source matrix.

Divider source `502:3758` now preserves its 373px one-pixel line and replaces
the Material center action with the Figma 28px button composition: 16px Plus
slot and 14/24 regular label. The source’s 86px English sample width remains
content-driven in Flutter to support localization; local fallback-font raster
width is not treated as a Figma approval measurement.

Input with Prefix/Suffix source `544:2445` now preserves the 361×98 reference
across Default, Focused, Error, and Disabled: 16/20 label, prefix, value, and
suffix text; a 361×52 field; and 12/16 support copy. Affix text now owns the
source 4px internal insets and retains intrinsic width, so localized prefixes
and suffixes scale their slots instead of being clipped into a fixed icon box.
Widgetbook’s Figma state matrix already presents all four source states.

Input Mask source `877:3553` now preserves its 361×98 composition and the
border-aware 12px visual mask insets, with 16/20 text in the leading, value,
and trailing segments and 12/16 support text. Widgetbook now covers all four
Figma states crossed with Leading Mask, Trailing Mask, and Show Required,
rather than documenting only the fully populated mask combination.

Mobile Number source `510:3072` now uses source-sized nested slots in
Widgetbook: a 21×15 flag inside the 36px country action, 16/20 calling-code
and number text, and 20px status glyphs in 36px action slots. Its Error
variant can now reserve the source 72px pair of clear and error-status
actions. The catalog crosses all five states with Figma’s Show Required
property and renders the state-specific nested status arrangement.

Sidebar Navigation now implements Figma's `Tooltip` boolean for collapsed
icon-only actions. Its Widgetbook example renders expanded plus both collapsed
tooltip settings, and `sidebar_navigation_pilot_test.dart` locks the runtime
behavior while preserving the live 312px expanded and 72px collapsed widths.

Flyout now uses the live background/card composition for every Figma layout,
not only Basic. Widgetbook exposes Default, Double, Single, and Basic with an
occupied background slot; `flyout_pilot_test.dart` locks the Figma content-card
geometry at 544×492, 544×230, 256×230, and 664×358 respectively.

Header now reflects the source-specific 72px Default and 64px Progress
heights. Progress retains its leading ghost action, exposes Figma's `Progress
Bar` visibility boolean, and uses six 33.5px segments at the 393px reference
width. These state and sizing details are exercised in Widgetbook and locked
by `header_pilot_test.dart`.

Breadcrumb Blocks now constrain both caller icon slots to the live 16px size,
retain the source 8px gap before a trailing action, and are catalogued as a
Default/Current/Disabled plus icon-visibility matrix. `breadcrumb_pilot_test.dart`
locks the 14/22 Google Sans label token and the two scaled icon slots.

Bottom Navigation now has a dedicated Figma 12/18 (+0.2 tracking) label token
while retaining 12/16 badge labels. Caller icons are constrained to the live
24px slot, the bar keeps its 393px reference width on wide parents, and
Widgetbook exercises every two-to-five destination count alongside Active,
Default, Pressed, and badge content.

Notification Banner now locks its live 452×60 reference geometry, 14/22
message text, and 16/20 tertiary-colour link text. Its Widgetbook matrix covers
all four semantic variants plus Figma's link-visible/link-hidden property;
the non-source close control is no longer shown in that source comparison.

Badge has been source-validated without an implementation change: its existing
Widgetbook matrix covers all 13 Figma types, and `badge_pilot_test.dart` now
locks the shared Google Sans 16/20 text and 28px reference height. The Figma
component set has no further state or nested-slot properties.

Progress Bar now has its source 339×20 outer geometry enforced, including ten
contiguous 28.7×6 segments, the 12px label gap, and a 40px 16/20 percentage
label. Widgetbook now exposes all 0–100% Figma levels and the Percentage
boolean; `progress_bar_pilot_test.dart` protects the reference geometry.

Accordion now preserves the source 400px frame on wide parents, uses the
36px Toggle Button slot around its 20px icon, and locks 400×44 collapsed plus
400×168 expanded geometry. Widgetbook now shows both Figma states with an
occupied 88px nested content slot matching the live 104px content frame.

Error State now uses the Figma titles, descriptions, and secondary-large
recovery action in Widgetbook. The component reserves and scales the live
216×180 illustration slot and restores the 6px title gap after its illustration
or error code; its 18/24 title and 11/20 description styles are covered by
`error_state_pilot_test.dart`.

Empty State now constrains caller artwork to the live 216×180 illustration
frame and uses Figma's large action button in Widgetbook. Its 18/24 title and
11/20 description hierarchy plus the scaled illustration slot are protected by
`empty_state_pilot_test.dart`.

Tooltip now exposes all three Figma content variants together in Widgetbook.
Its live 18/24 heading, 11/20 supporting/detail copy, and corrected 14/24
action-button label are covered by `tooltip_pilot_test.dart`.

Tag now exposes Figma's four variants (Information, Approved, Critical, Notice)
rather than the inherited 13 Badge types, preserves legacy badge-type mapping,
and locks its 12/16 label and 20px source height. Dedicated semantic tokens now
cover source Approved `#059669` and Notice `#F57C00` fills; Information and
Critical use their existing exact semantic tokens.

Chips now implements Figma's `Compact` property. Widgetbook exposes all eight
content/compact combinations, and caller icons/avatars are fitted to the live
20px/16px image and 20px/14px icon slots. `chip_pilot_test.dart` locks compact
12/16 text and 24px geometry alongside the standard variants.

Stepper has been source-validated without an implementation change: its existing
393×14 composition uses Figma's 16px insets, six 53.5×6 segments, and 8px
gaps. `step_indicator_pilot_test.dart` now locks that reference geometry.

## Current verification status

Focused input-family tests, token-parity tests, and the Widgetbook shell pass.
The package-wide Flutter suite has 12 unrelated existing golden mismatches,
including Accordion, Avatar, Button, Dialog, Dropdown, Icon Button, Tooltip,
and aggregate review captures. Those images were not updated in this audit:
each needs the same live-Figma comparison performed for the input-family
correction before its baseline can be accepted.
