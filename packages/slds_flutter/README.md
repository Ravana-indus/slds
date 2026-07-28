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

Design tokens (color, spacing, typography, radius) live in `lib/src/tokens/slds_tokens.dart` and are consumed via `context.slds` (an `SldsTheme` inherited widget) inside any component. Never hardcode a color/size in a component — add or reuse a token instead.

## Widgetbook

[Widgetbook](https://widgetbook.io) is the visual catalog for every component in this package, organized by category (Actions, Forms & Inputs, Navigation, Feedback & Status, Display & Data, Overlays) with light/dark/high-contrast/reduced-motion theme switching built in.

Run it locally:

```bash
cd packages/slds_flutter/widgetbook
flutter run -d chrome --web-port 7357
```

Then use the left sidebar tree or the search box to find a component (search matches both the category and the widget class name, e.g. `SldsButton`). Each leaf node under a component is a "use case" — a specific configuration/state of that widget, defined in `widgetbook/lib/use_cases/<component>_use_cases.dart`. Editing or adding a use case there is the way to add new catalog entries; each `@widgetbook.UseCase` annotation can carry a `designLink` pointing back at the relevant Figma node.

A hosted build also deploys via Vercel (see `widgetbook/vercel.json`); check the Vercel project dashboard for the current preview URL.

## Token Source

`tokens/slds_alpha.tokens.json` is the source token file. Dart token constants in `lib/src/tokens/` are generated derivatives and must not be edited independently.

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
