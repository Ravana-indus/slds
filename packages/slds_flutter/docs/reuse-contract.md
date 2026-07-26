# SLDS reuse contract

SLDS is Figma-first, not Figma-frame-locked. Figma dimensions define a
component's preferred geometry and visual regression reference; parent layout
constraints determine its actual width on a device.

## Non-negotiable rules

1. A component must never overflow a bounded parent because of a Figma width.
   Optional preferred widths are clamped to the available width; a component
   without a preferred width fills its bounded parent.
2. Tokens are defaults, not app lock-in. Before a component is approved, its
   semantic color, dimensions, typography and motion must be overrideable from
   an app-level token set without copying unrelated values.
3. All user-visible strings and accessibility labels are inputs or localizable
   resources. No English fallback is accepted for a reusable component.
4. Form controls expose standard Flutter workflow APIs: controller, focus node,
   validation, formatting, read-only mode and submission callbacks where they
   apply.
5. Interactive overlays use an overlay/route anchored to their trigger; they
   must not be clipped by a scrolling parent.
6. Every public component is exported from `slds_flutter.dart` and has a phone
   width test, keyboard/semantics test, and locale test before approval.

## Current remediation gates

- `SldsInput`, `SldsTextArea` and `SldsFormField` now clamp preferred widths
  to parent constraints and expose standard form APIs.
- `SldsTokenSet`, `SldsColorTokens`, `SldsTypographyTokens`,
  `SldsDimensionTokens` and `SldsMotionTokens` support partial overrides.
  Color and typography overrides are named; dimensions accept a small map of
  token names so one spacing or preferred-size value can change without
  rebuilding the 76-value dimension set.
- Existing fixed-width, hardcoded-copy and overlay components are legacy Alpha
  debt. They are not accepted as implementation patterns for new components.

```dart
final base = SldsTokenSet.light();
final brand = base.copyWith(
  colors: base.colors.copyWith(buttonPrimaryBackground: const Color(0xff0057b8)),
  dimensions: base.dimensions.copyWith(overrides: const {'space24': 28}),
  typography: base.typography.copyWith(fontFamily: 'Noto Sans Sinhala'),
);
```
