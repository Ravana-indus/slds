# Button

Status: **Flutter review pending**. Figma component set [`213:1969`](https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=213-1969) is the visual authority. The frozen reference and checksum are in `design/figma/button/metadata.json`.

## Purpose

Buttons trigger a discrete user action. Use the primary variant for the single most important action in a context; use secondary, ghost, and destructive to communicate their respective hierarchy or consequence.

Do not use a Button for navigation, selection, a status, an inline link, or an icon-only action. The latter belongs to the future Icon Button component.

## Anatomy and content

The component accepts the Figma properties `buttonLabel`, `leadingIcon`, `trailingIcon`, `type`, `size`, and `state` through `label`, `leading`, `trailing`, `variant`, `size`, and `visualState`. Prefer short, specific, verb-led labels; long English, Sinhala, and Tamil labels are exercised in the catalog and tests.

There are four variants (Primary, Secondary, Ghost, Destructive), four sizes (Small, Medium, Large, Extra Large), and six states (Default, Hover, Focus, Pressed, Disabled, Loading): 96 reviewed combinations. Success, error, empty, icon-only, and full-width are not Button variants.

For a full-width layout, constrain the parent instead of changing the Button contract:

```dart
SizedBox(width: double.infinity, child: SldsButton.label(label: 'Continue', onPressed: submit))
```

## Accessibility

Provide a concise visible label or `semanticLabel` when the visible content needs clarification. Decorative icons must exclude their own semantics; meaningful leading/trailing icons need labels. Buttons support Tab focus plus Enter and Space activation. Focus is visibly indicated, loading and disabled buttons cannot activate, and reduced-motion tokens remove transition time.

## Import and API reference

```dart
import 'package:slds_flutter/slds_flutter.dart';

SldsButton.label(
  label: 'Continue',
  onPressed: submit,
  variant: SldsButtonVariant.primary,
  size: SldsButtonSize.extraLarge,
)
```

Run `dart doc` in `packages/slds_flutter` for generated constructor and property reference. Widgetbook exposes the live controls, locale/theme modes, Figma state matrix, and source code for this contract.
