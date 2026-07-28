# Navigation and overlay visual review

Date: 2026-07-28  
Figma source: `SLDS_Alpha V0.1` (`FicNTPKmH6HF7KZaZYRDKG`)  
Comparison sheet: `/tmp/slds-navigation-review/navigation-review.png`

## Figma references

- Bottom tab bar: `342:254` / `342:584`
- Breadcrumb Blocks: `956:3723`
- Top Navigation Bar: `346:3816`
- Confirmation Dialog: `1165:1272`
- Popover: `1186:1353`
- Side Panel: `1165:2587`

## Fixes applied

- Bottom Tab Bar was rechecked against the 56px × 32px icon state layer, 24px icon slot, 16px active radius, 12px label metrics, and badge placement from the Figma source; the existing implementation already matched those geometry rules.
- Breadcrumb separators now use the same 28px icon-button slot and 16px icon size as the Figma component instead of a bare chevron glyph.
- Mobile header title now uses the Figma Heading 4 metrics (20px, bold, 40px line height, -0.5px tracking) and the trailing action uses the Figma menu icon treatment.
- Confirmation Dialog now uses the Figma elevation tokens and localized text layout while retaining the exact 462px / 32px horizontal / 24px vertical composition.
- Popover now caps Basic/Advance variants at the Figma 300px width, uses the Figma Body 1 and Caption 1 line metrics, and keeps Advance actions in equal row slots with narrow-layout scaling.
- Side Panel now caps at the 400px Figma reference width while remaining parent-safe, with the Figma header/body/footer stroke and spacing composition preserved.
- Side Panel exposes an optional `bodyHeight`; the Widgetbook reference sets the Figma 900px body while application usage can leave it unset for content-sized panels.

## Verification

`test/navigation_visual_review_capture_test.dart` captures all six components in a deterministic review surface. Focused navigation/overlay tests pass for Bottom Tab Bar, Breadcrumbs, Header, Confirmation Dialog, Popover, and Side Panel.

The Flutter capture uses the workspace font fallback in golden tests, so text appears as raster bars; icon geometry, spacing, strokes, and dimensions remain reviewable against the frozen Figma screenshots.
