# Text Input

## Purpose

Capture a single line of editable text. The visual contract is frozen from [SLDS_Alpha V0.1, node 391:2787](https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=391-2787).

## Use / avoid

Use for short, single-line values such as email addresses and reference numbers. Use `SldsTextArea` for multi-line content and `SldsDropdown` for a constrained choice.

## Anatomy

1. Visible label, with an optional required marker.
2. 52 dp editable control, with optional leading and trailing content.
3. Helper text or error text.

## Figma contract

`SldsInputState` exposes only `defaultState`, `focused`, `error`, and `disabled`, matching Figma. The generic `state` parameter is deprecated compatibility only.

## Accessibility

Always provide a visible `label`. Use `semanticLabel` only when the visible wording is insufficient. Icon widgets must carry their own semantics when they represent an action or meaning. A supplied `FocusNode` receives the real keyboard focus treatment; validation uses the standard ancestor `Form` and `validator` APIs.

## Import

```dart
import 'package:slds_flutter/slds_flutter.dart';

SldsInput(
  label: 'Email',
  placeholder: 'info@example.com',
  keyboardType: TextInputType.emailAddress,
  validator: (value) => value == null || value.isEmpty ? 'Enter an email' : null,
)
```

The default reference width is 361 dp, but the control clamps to a bounded parent. Use a parent layout constraint for responsive or full-width layouts rather than a separate visual variant.
