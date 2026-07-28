# Input and Forms visual review

Date: 2026-07-28  
Figma source: `SLDS_Alpha V0.1` (`FicNTPKmH6HF7KZaZYRDKG`)  
Comparison sheets: `/tmp/slds-input-review/input-review-updated.png`, `/tmp/slds-input-review/time.png`

## Fixes applied

- Date Picker and Date Range Picker now cap to their Figma reference widths instead of expanding to desktop constraints.
- Date Picker and Date Range Picker now expose nested localized Cancel/Apply SLDS buttons for mobile and desktop compositions.
- Calendar grids now render only the required number of week rows, preventing mobile footer overflow.
- Dropdown helper text is rendered immediately below the control before forced/open menu content, so it does not move with the dropdown menu.
- Feedback Widget and Time Picker now cap to their Figma reference widths on desktop instead of stretching to the parent.
- Time Picker now includes the Figma leading clock icon and nested Cancel/Apply buttons, with a fixed 204px clock face that stays inside the mobile card.
- Combo Box now uses Figma focus styling (focused stroke and ring) for filling/input-expanded states and caps at its 361px reference width.
- Search Bar, Masked Input, and Upload now cap at their Figma reference widths instead of stretching to a wide desktop parent; Upload's surface is reduced to the Figma 64px compact height.

## Comparison result

The fixed-size capture test covers Date Picker, Date Range Picker, Dropdown, Search Bar, Time Picker, Combo Box, OTP, and Upload (`test/goldens/input_*.png`). The source layouts and responsive bounds are now comparable; remaining differences are primarily exact icon artwork and Flutter golden text rasterization. Filters, mobile/password/newsletter inputs, and the remaining state matrices still require dedicated Figma captures before approval.
