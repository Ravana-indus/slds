# Feedback visual review

Date: 2026-07-28  
Figma source: `SLDS_Alpha V0.1` (`FicNTPKmH6HF7KZaZYRDKG`)  
Comparison sheet: `/tmp/slds-feedback-review/feedback-review.png`

## Fixes applied

- Dialog default width now follows the 324px Figma component reference. Title line height, compact message metrics, three-line message behavior, and action spacing were aligned to the source composition.
- Empty State Widgetbook imagery now uses a create-folder treatment with the source add affordance intent.
- Error State Widgetbook examples now use distinct maintenance, not-found, unavailable, and unauthorized imagery instead of one repeated error icon.
- Loading Spinner now uses the Figma three-stroke loading mark instead of a circular progress indicator, with compact label typography.
- Notification Banner action links use the compact label contract while retaining variant-specific surfaces and dismiss controls.
- Panel heading/button metrics were aligned to the source; the reference block now uses a dashed rounded stroke and the Figma 48px action button size.
- Summary Box now uses the Figma cyan `#00A7BD` stroke, icon, and heading color, with the design-system heading style.

## Review result

The fixed-size Flutter capture test passes for Dialog, States, Loading/Notifications, Panel, and Summary Box. The comparison remains a review artifact rather than approval: imagery still uses local/widget examples rather than the exact Figma illustration assets, and the Flutter golden font rasterization differs from the live Figma text rasterization.
