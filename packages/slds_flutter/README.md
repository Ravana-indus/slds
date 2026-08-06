# SLDS Flutter

`slds_flutter` is the Flutter package for the SLDS Alpha design system. The authoritative Alpha specification is the `SLDS_Alpha v0.1` Figma design system file, supported by the shared token source in `tokens/slds_alpha.tokens.json`.

## Tier 1 Components

- Button
- Input
- Text Area
- Checkbox
- Radio
- Toggle
- Dropdown
- Badge
- Card
- Dialog
- Snackbar

## Tier 2 Components

- Tab
- Accordion
- List
- Pagination
- Progress
- Stepper
- Avatar
- Chip
- Tag
- Tooltip
- Navigation Drawer

## Component Source

Every component lives in `lib/src/components/` as one file per component, named `slds_<component>.dart` (for example `slds_button.dart`, `slds_date_picker.dart`). Each file's top-doc comment cites the Figma node ID it was built from (for example `` Figma-backed top navigation bar (`346:3816`) ``), so you can jump straight from a component to its design source. All public widgets are re-exported from the single package entry point `lib/slds_flutter.dart` — that file is the fastest way to see the full component inventory at a glance.

Design tokens (color, spacing, typography, radius) are consumed via `context.slds` inside any component. Never hardcode a color/size in a component — add or reuse a token instead. See [Design Tokens](#design-tokens) for how to change or extend them.

## Design Tokens

`tokens/slds_alpha.tokens.json` is the **single source of truth**. `lib/src/tokens/slds_tokens.dart` is generated from it and must never be hand-edited — a header comment says so, and CI fails the build on drift.

To change or add a token:

```bash
# 1. edit tokens/slds_alpha.tokens.json
# 2. regenerate
cd packages/slds_flutter
dart run tool/generate_tokens.dart
```

`dart run tool/generate_tokens.dart --check` verifies the committed Dart matches the JSON without writing; this runs in CI.

### Applying project branding

Branding is a token change, not a component change. Two supported routes:

**Via Material theming** (recommended — tokens travel with `Theme.of(context)`, so Material widgets inherit the same values):

```dart
final brand = SldsTokenSet.light().copyWith(
  colors: SldsColorTokens.light().copyWith(
    buttonPrimaryBackground: const Color(0xff8d153a),
  ),
  typography: const SldsTypographyTokens(fontFamily: 'Inter'),
);

MaterialApp(
  theme: SldsThemeExtension.materialTheme(brand),
  darkTheme: SldsThemeExtension.materialTheme(
    SldsTokenSet.dark(),
    brightness: Brightness.dark,
  ),
);
```

**Via an explicit wrapper**, which takes precedence over the theme extension when both are present:

```dart
SldsTheme(data: brand, child: child)
```

Dimensions are overridden by name: `SldsDimensionTokens(overrides: {'inputHeight': 48})`.

## Presenting overlays

Overlay components are presentational: they render a dialog or sheet body and
report callbacks. The route, barrier, safe area, and dismissal live in helpers
so applications do not each rebuild that plumbing.

```dart
final confirmed = await showSldsDialog<bool>(
  context: context,
  builder: (dialogContext) => SldsConfirmationDialog(
    title: 'Discard changes?',
    description: 'Your edits will be lost.',
    confirmAction: SldsButton.label(
      label: 'Discard',
      onPressed: () => Navigator.of(dialogContext).pop(true),
    ),
  ),
);
```

`showSldsBottomSheet` behaves the same way and is scroll-controlled, so a tall
body scrolls and the sheet lifts above the keyboard.

`showSldsSnackbar` presents a floating snackbar through an overlay entry rather
than `ScaffoldMessenger`, which keeps the Figma geometry and works without a
`Scaffold`. It auto-dismisses after 4 seconds by default; pass `duration: null`
for one that stays until you call `dismiss()` on the returned controller.

Each helper re-provides the calling context's tokens inside the route, so an
overlay keeps your branding even when `SldsTheme` is mounted below the
`Navigator`.

## Widgetbook

[Widgetbook](https://widgetbook.io) is the visual catalog for every component in this package, organized by category (Actions, Forms & Inputs, Navigation, Feedback & Status, Display & Data, Overlays) with light/dark/high-contrast/reduced-motion theme switching built in.

Run it locally:

```bash
cd packages/slds_flutter/widgetbook
flutter run -d chrome --web-port 7357
```

Then use the left sidebar tree or the search box to find a component (search matches both the category and the widget class name, e.g. `SldsButton`). Each leaf node under a component is a "use case" — a specific configuration/state of that widget, defined in `widgetbook/lib/use_cases/<component>_use_cases.dart`. Editing or adding a use case there is the way to add new catalog entries; each `@widgetbook.UseCase` annotation can carry a `designLink` pointing back at the relevant Figma node.

A hosted build also deploys via Vercel (see `widgetbook/vercel.json`); check the Vercel project dashboard for the current preview URL.

## Modes

The package exposes token modes for:

- Light
- Dark
- High Contrast
- Reduced Motion

## Locale Coverage

Example content and docs include English, Sinhala, and Tamil strings. Host apps must set Flutter localization delegates and supported locales.

```dart
MaterialApp(
  localizationsDelegates: const [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: const [
    Locale('en'),
    Locale('si'),
    Locale('ta'),
  ],
  home: SldsTheme(
    data: SldsTokenSet.light(),
    child: const ExampleScreen(),
  ),
);
```

## Verification Status

Current verification baseline: Flutter 3.44.4.

- `flutter analyze`
- `flutter test`

See `docs/handoff-checklist.md` for completed and pending handoff gates.
