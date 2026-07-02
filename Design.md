# SLDS Design System

SLDS is the design system for Sri Lanka's government digital services. It gives citizen-facing mobile apps, progressive web apps, internal dashboards, and ministry or department websites a shared visual language, reusable component model, and accessible token foundation.

This document summarizes the current repository implementation. The detailed source of truth lives in:

- `src/data/tokens.ts` for color, typography, spacing, grid, elevation, shape, motion, accessibility, status, and data visualization tokens.
- `src/data/designTokensGuide.ts` for token tiers, naming, and change-management rules.
- `src/data/components.ts` for the component catalog and platform coverage.
- `src/app/globals.css` for the active CSS custom properties, light mode, dark mode, and high-contrast mappings.

## Status

Current milestone: `v1.0 - Foundations`.

The system currently documents the foundations in full. Component pages exist as catalog/spec placeholders, with live variants and implementation details intended to land as each component is designed.

Component inventory:

| Metric | Count |
| --- | ---: |
| Total components catalogued | 140 |
| Planned for v1 | 123 |
| Planned for post-v1 | 17 |
| Platforms covered | 4 |
| Languages supported by design intent | 3 |

Platform coverage:

| Platform | Purpose | Catalogued components |
| --- | --- | ---: |
| Mobile App | Native iOS and Android service journeys | 52 |
| Web (PWA) | Citizen-facing progressive web app | 62 |
| Dashboard | Internal government staff and admin tools | 69 |
| Websites | Ministry and department public websites | 63 |

## Design Principles

1. Design for public services first.
   Interfaces should be clear, procedural, trustworthy, and resilient. Avoid decorative complexity where users need to complete government tasks quickly and accurately.

2. Use tokens, not raw values.
   Components must consume semantic tokens. Primitive tokens document the palette and scales, but components should not reference raw hex, pixel, shadow, or duration values directly.

3. Accessibility is a baseline.
   SLDS targets WCAG 2.2 AA. Focus states, contrast, keyboard access, target size, reduced motion, and high-contrast behavior are required design constraints.

4. Build once, adapt per platform.
   The same foundations serve mobile, web, dashboard, and website surfaces. Component behavior and density may vary by platform, but visual decisions should resolve through the shared token system.

5. Support English, Sinhala, and Tamil.
   Language changes must preserve layout stability. Text must be tested in all supported scripts, and language-specific typography should be handled by token or variable modes instead of manual overrides.

## Token Model

SLDS uses four token tiers:

| Tier | Role | Component usage |
| --- | --- | --- |
| Raw value | Literal value such as `#FFC700` or `16px` | Never used directly in components |
| Primitive token | Foundational scale value such as `slds-color-gold-500` | Used only as alias targets |
| Semantic token | UI role such as `Action/Primary` or `Text/Secondary` | Default token type for components |
| Component token | Scoped component hook such as `slds-btn-primary-bg` | Use only when a semantic token is not specific enough |

Naming pattern:

```text
slds-{category}-{role}-{modifier}
```

Examples:

- `slds-color-action-primary`
- `slds-color-text-secondary`
- `slds-color-surface-card`
- `slds-space-16`
- `slds-radius-md`
- `slds-motion-duration-normal`
- `slds-z-modal`

Rules:

- Name the design decision, not the current value.
- Prefer semantic names over color names in component code.
- Add component tokens only for component-specific decisions.
- Deprecate tokens before removing them.
- Token modifications are high-impact changes and require usage audit, before/after review, testing, and migration notes.

## Color

Primary brand/action color:

| Token | Value | Usage |
| --- | --- | --- |
| `slds-color-gold-500` | `#FFC700` | Primary action, brand surface |
| `Action/Primary` | `#FFC700` | Primary button background |
| `Action/Primary Foreground` | `#111111` | Text/icon on primary button |
| `Border/Focus` | `#B38A00` in light mode | Focus ring |

Gold is the primary action color. It is not blue. Use it for primary actions, focus highlights, and brand moments. Do not use it for long text labels unless contrast has been verified.

Primitive families:

- Gold: brand, action, warning.
- Neutral: surface, text, structure, disabled, dark surfaces.
- Red: error and destructive states.
- Green: success and approved states.
- Teal and blue: info, submitted, and in-review states.
- Orange: warning and escalated states.
- Purple: on-hold status and data visualization.
- Maroon: heritage accent, used sparingly.
- Dark subtle colors: dark-mode status and feedback backgrounds.

Semantic color groups:

- Text
- Surface
- Action
- Border
- Icon
- Feedback
- Status
- DataViz

Mode support:

| Mode | Behavior |
| --- | --- |
| Light | Default semantic color mode |
| Dark | Semantic tokens resolve to dark surfaces and adjusted foregrounds |
| High Contrast | White surfaces, black text/icons/borders, darkest accessible status colors |

High contrast decisions:

- Surfaces resolve to white.
- Text and icons resolve to black.
- Borders become black for separation.
- Gold primary action remains `#FFC700` with black foreground.
- Feedback, status, and data visualization colors use darker accessible shades.

Status colors:

| Status | Text/icon token family | Subtle background family |
| --- | --- | --- |
| Approved | Green | Green |
| Submitted | Teal | Teal |
| In Review | Blue | Blue |
| On Hold | Purple | Purple |
| Escalated | Orange | Orange |
| Rejected | Red | Red |
| Draft | Neutral | Neutral |
| Archived | Neutral | Neutral |

Data visualization:

- Use the 8-color `DataViz` palette.
- `DataViz/1` is gold and is for graphical marks only, never text.
- Do not rely on hue alone. Pair charts with labels, legends, patterns, or direct annotation where needed.

## Typography

Primary font stack:

```css
Google Sans, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif
```

Font status:

Google Sans glyph coverage for Sinhala and Tamil is still marked as pending confirmation in the repository. Treat Sinhala and Tamil production rendering as provisional until the font packaging and fallback strategy are validated.

Default body styles:

| Context | Token | Size / line-height | Weight |
| --- | --- | --- | --- |
| Mobile | `slds-font-mobile-body-1` | `15px / 20px` | Regular |
| Desktop | `slds-font-desktop-body-1` | `16px / 26px` | Regular |

Rules:

- Do not use visible text smaller than `12px`.
- Use Body 1 for running copy.
- Preserve heading order: H1, H2, H3, H4.
- Deck Heading styles are reserved for full-bleed hero or campaign screens.
- Do not manually override font family or size for language changes.
- Overline text uses sentence case; do not force uppercase.

Multi-script behavior:

- SLDS supports English, Sinhala, and Tamil design modes.
- Sinhala and Tamil glyphs occupy more vertical space than Latin glyphs at the same nominal size.
- The typography variable collection uses reduced Sinhala and Tamil values to preserve layout density and prevent overflow.
- Set language at the frame/root-container level so typography tokens resolve automatically.

## Spacing And Grid

Spacing uses a 4px-based scale:

| Token | Value | Typical usage |
| --- | ---: | --- |
| `slds-space-4` | 4px | Tight inline spacing |
| `slds-space-8` | 8px | Badge padding, chip gap |
| `slds-space-12` | 12px | Button/input padding |
| `slds-space-16` | 16px | Mobile card padding, list gaps |
| `slds-space-20` | 20px | Form field gaps |
| `slds-space-24` | 24px | Desktop card and modal padding |
| `slds-space-32` | 32px | Section gap, panel padding |
| `slds-space-40` | 40px | Large section gap |
| `slds-space-48` | 48px | Component vertical rhythm |
| `slds-space-64` | 64px | Page section gap |
| `slds-space-80` | 80px | Desktop page horizontal padding |
| `slds-space-96` | 96px | Large hero padding |
| `slds-space-120` | 120px | Generous section rhythm |
| `slds-space-160` | 160px | Maximum section vertical padding |

Grid:

| Breakpoint | Columns | Gutter | Margin | Max content width |
| --- | ---: | ---: | ---: | --- |
| Mobile, `<= 767px` | 4 | 16px | 16px | 100% |
| Tablet, `768-1199px` | 8 | 24px | 32px | 100% |
| Desktop, `>= 1200px` | 12 | 24px | 80px | 1440px |

Rules:

- Use spacing tokens for padding, margin, and gap.
- Avoid arbitrary one-off spacing values in components.
- Keep dashboard layouts denser than public website layouts while still using the same scale.

## Shape

| Token | Value | Usage |
| --- | ---: | --- |
| `slds-radius-none` | 0px | Tables, full-bleed images, dividers |
| `slds-radius-sm` | 4px | Tags, chips, badges, small buttons |
| `slds-radius-md` | 8px | Inputs, selects, default buttons |
| `slds-radius-lg` | 12px | Cards, list containers, alerts |
| `slds-radius-xl` | 16px | Modals, drawers, large panels |
| `slds-radius-2xl` | 24px | Feature cards, hero cards |
| `slds-radius-full` | 9999px | Pills, avatars, toggle switches |

Use the smallest radius that matches the component role. Operational dashboard and form surfaces should generally stay at `md` or `lg`.

## Elevation And Layering

| Level | Token | Usage |
| --- | --- | --- |
| 0 Flat | `slds-shadow-none` | Backgrounds, flat surfaces, disabled states |
| 1 Raised | `slds-shadow-sm` | Cards, input fields, small dropdowns |
| 2 Elevated | `slds-shadow-md` | Dropdown menus, tooltips, popovers |
| 3 Floating | `slds-shadow-lg` | Modals, date pickers, command palettes |
| 4 Overlay | `slds-shadow-xl` | Side drawers, slide-over panels |
| 5 Screen | `slds-shadow-2xl` | Full-screen overlays, lightboxes |

Z-index scale:

| Token | Value | Usage |
| --- | ---: | --- |
| `slds-z-base` | 0 | Default stacking context |
| `slds-z-raised` | 1 | Slightly elevated cards |
| `slds-z-dropdown` | 10 | Dropdowns and select menus |
| `slds-z-sticky` | 100 | Sticky headers and fixed nav |
| `slds-z-overlay` | 200 | Modal backdrops |
| `slds-z-modal` | 300 | Modal dialogs |
| `slds-z-toast` | 400 | Toast notifications |
| `slds-z-tooltip` | 500 | Tooltips |

Rules:

- Use elevation to communicate layering, not decoration.
- Do not stack multiple shadows on nested cards.
- Modal and drawer components must have explicit backdrop, focus, and scroll behavior.

## Motion

Motion is minimal by default. Use it to communicate state changes, guide attention, or provide feedback. Do not use motion for decoration.

Durations:

| Token | Value | Usage |
| --- | ---: | --- |
| `slds-motion-duration-instant` | 0ms | Immediate state change |
| `slds-motion-duration-fast` | 100ms | Hover states, icon swaps |
| `slds-motion-duration-normal` | 200ms | Button feedback, focus rings, toggles |
| `slds-motion-duration-moderate` | 300ms | Dropdowns, accordion expansion |
| `slds-motion-duration-slow` | 400ms | Modals and drawers entering |
| `slds-motion-duration-deliberate` | 500ms | Page transitions, complex reveals |

Easing:

| Token | Curve | Usage |
| --- | --- | --- |
| `slds-motion-easing-standard` | `cubic-bezier(0.4, 0, 0.2, 1)` | Movement within the screen |
| `slds-motion-easing-decelerate` | `cubic-bezier(0, 0, 0.2, 1)` | Entering elements |
| `slds-motion-easing-accelerate` | `cubic-bezier(0.4, 0, 1, 1)` | Exiting elements |
| `slds-motion-easing-sharp` | `cubic-bezier(0.4, 0, 0.6, 1)` | Quick dismissals |

Rules:

- Respect `prefers-reduced-motion: reduce`.
- Reduced-motion mode maps all duration tokens to `0ms`.
- Animate `transform` and `opacity`, not layout properties.
- Limit concurrent animations to one or two elements.
- Avoid cascading page-load entrance animations.
- Any animated component must document its reduced-motion behavior.

## Accessibility

SLDS targets WCAG 2.2 AA.

Minimum contrast:

| Context | Minimum |
| --- | ---: |
| Normal text | 4.5:1 |
| Large text | 3:1 |
| UI components and graphical objects | 3:1 |
| Disabled states | Exempt, but visually distinguishable |
| Decorative elements | Exempt |

Required behavior:

- Every interactive element needs a visible focus indicator.
- Use a 2px focus ring with offset for default focus.
- Invalid inputs use the error focus treatment.
- Focus order follows reading order.
- Modal dialogs trap focus while open and restore focus to the trigger on close.
- Minimum interactive target is 44px by 44px.
- Keep at least 8px between adjacent touch targets.
- Do not require users to re-enter information already provided in the same session.
- Drag interactions need a single-pointer alternative.
- Authentication must not depend on inaccessible cognitive tests.
- Never use color alone to communicate meaning.
- Decorative images use empty alt text.
- Informative icons need visible text or an accessible label.

High-contrast implementation:

- Use semantic tokens so high-contrast mode can remap values globally.
- Test forced-colors and high-contrast white/black environments.
- Do not use background images to convey interactive state.
- Focus indicators must remain visible in high-contrast mode.

Reduced-motion implementation:

```css
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0ms !important;
    transition-duration: 0ms !important;
  }
}
```

## Component System

Component categories:

| Category | Count |
| --- | ---: |
| Actions | 10 |
| Forms & Inputs | 29 |
| Navigation | 22 |
| Feedback & Status | 9 |
| Display & Data | 18 |
| Overlays | 5 |
| Layout | 4 |
| Data & Analytics | 10 |
| Workflow & Case Management | 6 |
| Hero & Banners | 3 |
| Content Blocks | 10 |
| Cards & Collections | 7 |
| Media | 4 |
| Lists & Data | 3 |

Core v1 component families:

- Actions: primary, secondary, tertiary, text/link, icon, destructive buttons, button groups, action menus, bulk action bars.
- Forms: text input, password input, phone input, OTP, textarea, select, combo box, checkbox, radio, toggle, date pickers, file upload, search, prefix/suffix input, masks, fieldsets, validation, error summary.
- Navigation: bottom tabs, top navigation, pull-to-refresh, mobile hamburger navigation, breadcrumbs, tabs, language selector, skip link, footer, cookie banner, sidebar navigation, dashboard header, pagination, masthead, sticky header, rich footer.
- Feedback: notification banners, toast/snackbar, alert dialogs, loading spinner, skeleton loader, progress bar, status badge, empty state, error state.
- Display and data: service card, icon card, list item, summary list, description list, stepper, process list, accordion, tag/chip, avatar, divider, tooltip, simple table, collection card, inset text, warning text, callout, panel.
- Overlays: bottom sheet, modal/dialog, dashboard drawer/side panel, popover, confirmation dialog.
- Dashboard analytics and workflow: data tables, KPI/stat cards, bar and line charts, activity timeline, workflow status bar, approval action panel, comment thread, case history, priority indicator.
- Website content: hero banners, announcement banners, rich text, image/text blocks, pull quotes, statistics, CTA blocks, icon lists, article/event/document cards, related links, responsive media, document lists, tag lists.

Component design checklist:

- Define purpose, platforms, variants, states, anatomy, and accessibility requirements.
- Use semantic tokens for color, type, spacing, shape, elevation, and motion.
- Specify light, dark, high-contrast, and reduced-motion behavior.
- Include keyboard behavior and focus management.
- Include error, loading, empty, disabled, hover, pressed, selected, and active states where relevant.
- Test English, Sinhala, and Tamil copy.
- Validate minimum target sizes and contrast.
- Document platform differences explicitly.

## Platform Guidance

Mobile App:

- Prefer native interaction patterns.
- Use 44px minimum touch targets.
- Mobile buttons may become full width and 52px tall for primary task flows.
- Bottom sheets are the primary mobile overlay pattern.
- Bottom tab bars should use no more than 5 tabs.
- OTP and phone-number inputs are first-class mobile patterns.

Web PWA:

- Optimize for public service completion flows.
- Use GOV.UK-inspired patterns where present in the catalog: error summary, character count, process list, panel, inset text, warning text.
- Mobile web navigation collapses below 768px.
- Preserve clear page hierarchy and visible progress in multi-step forms.

Dashboard:

- Favor density, scanning, filtering, sorting, and repeated action.
- Sidebar plus main layout is the primary shell.
- Data tables need sorting, selection, sticky headers, pagination, and filter patterns.
- Workflow states must use the status token matrix consistently.
- Destructive and approval actions require confirmation and clear audit context.

Websites:

- Use masthead, sticky header, main navigation, rich footer, hero/banner, and content block patterns.
- Keep public content readable and accessible.
- Use real media responsibly with alt text, captions, and privacy-conscious embeds.
- Avoid using ministry sites as marketing pages when they need to act as service entry points.

## Implementation Notes

The current application is a Next.js project using React, Tailwind CSS, and CSS custom properties.

Current CSS implementation uses custom properties such as:

```css
--color-action-primary: var(--gold-500);
--color-text-primary: var(--neutral-900);
--color-surface-card: var(--neutral-0);
--radius-md: 8px;
--space-16: 16px;
```

Mode classes:

- `.dark` switches semantic tokens into dark mode.
- `.hc` switches semantic tokens into high-contrast mode.

When adding components:

- Prefer existing CSS variables from `src/app/globals.css`.
- Do not hard-code colors or spacing unless defining a token.
- Keep component-specific values behind component tokens if a semantic token is insufficient.
- Update `src/data/components.ts` when catalog metadata changes.
- Update `src/data/tokens.ts` and `src/data/designTokensGuide.ts` when token decisions change.

## Governance

Adding tokens:

- Allowed when a real design need exists.
- Must align with existing scale and naming.
- Must not duplicate an existing token.
- Document name, value, use case, and mode behavior.

Modifying tokens:

- Treat as high-impact.
- Audit usage in Figma and code.
- Provide before/after comparison.
- Test across light, dark, high contrast, and reduced motion where relevant.
- Release with migration notes.

Removing tokens:

- Mark deprecated first.
- Announce transition period.
- Remove only after all references are cleared.

Component maturity:

- `v1` means planned for the first complete component release.
- `post-v1` means planned for a later release after the initial system stabilizes.
- Placeholder pages should not be treated as production-ready specs until variants, behavior, and accessibility requirements are documented.
