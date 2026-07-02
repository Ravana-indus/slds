# SLDS Flutter Handoff Checklist

## Complete

- Semantic package version: `0.1.0-alpha.0`.
- Changelog, roadmap, contribution model, deprecation policy, and CI workflow added.
- Tier 1 Flutter components implemented: Button, Input, Text Area, Checkbox, Radio, Toggle, Dropdown, Badge, Card, Dialog, Snackbar.
- Tier 2 Flutter components implemented: Tab, Accordion, List, Pagination, Progress, Stepper, Avatar, Chip, Tag, Tooltip, Navigation Drawer.
- Shared token source added at `tokens/slds_alpha.tokens.json`; component styling resolves through `SldsTokenSet`.
- Light, Dark, High Contrast, and Reduced Motion token modes added.
- English, Sinhala, and Tamil sample content added to docs, tests, and example app.
- Design parity review completed for Tier 1 components against the `SLDS_Alpha v0.1` specification on 2026-07-02.
- Design parity review completed for available Tier 2 source nodes on 2026-07-02; Tag, Pagination, and Navigation Drawer are mapped from related SLDS primitives where dedicated source nodes were not available.
- Automated tests passing on the Flutter 3.44.4 verification baseline:
  - `flutter analyze`
  - `flutter test`
- CI matrix targets Flutter 3.44.4 and 3.41.0.

## Pending Handoff Inputs

- Assign named design, product, development, and package maintainer owners in `CONTRIBUTING.md`.
- Publish package after registry target and credentials are confirmed; Alpha package currently uses `publish_to: none`.
- Capture manual TalkBack and VoiceOver evidence for Button, Input, and Checkbox in English, Sinhala, and Tamil.
- Capture manual TalkBack and VoiceOver evidence for Tier 2 components in English, Sinhala, and Tamil.
- Capture low-end Android 8 device evidence on 2GB-3GB RAM devices.
- Confirm production app patterns for network resilience, offline tolerance, and save-progress flows; these are host-app behaviors, not component-library internals.
- Define adoption metrics source for component reuse and consistency across services.
