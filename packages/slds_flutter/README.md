# SLDS Flutter

`slds_flutter` is the Flutter package for the SLDS Alpha design system. The accepted Alpha source of truth is the Figma file `SLDS_Alpha v0.1`, accessed through the local Figma Dev Mode MCP server.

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

Verified locally with Flutter 3.44.4:

- `flutter analyze`
- `flutter test`

See `docs/handoff-checklist.md` for completed and pending handoff gates.
