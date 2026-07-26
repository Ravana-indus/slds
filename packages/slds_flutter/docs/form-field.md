# Form Field

**Figma reference:** [Form Fieldset, node 1097:5141](https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=1097-5141)

## Purpose

`SldsFormField` groups related controls under one visible legend and semantic
group name. Use it for a mailing address, a date range, or another logical
subsection of a larger form.

Do not use it to label one input: `SldsInput` and `SldsTextArea` own the label,
required marker, helper and control-specific validation for individual fields.

## Import

```dart
import 'package:slds_flutter/slds_flutter.dart';
```

## Example

```dart
SldsFormField(
  label: 'Mailing Address',
  width: 600,
  children: const [
    SldsInput(label: 'Street Address', width: 536),
    SldsInput(label: 'City', width: 536),
  ],
)
```

The default Figma composition is 600 px wide, with a 32 px inner inset and a
24 px gap between child controls. The wrapper supports English, Sinhala and
Tamil legends; pass a parent constraint for responsive layouts instead of
creating a separate full-width variant.

For an app-wide brand change, override `SldsTokenSet` in `SldsTheme`. For a
single composition, pass `SldsFormFieldStyle` to override the fill, outline,
radius, inset, child spacing or legend typography without copying the widget.

## Accessibility

- Exposes the legend as one semantic group name.
- Use `required` when the group contains required information.
- Use `errorText` for a group-level error; it is announced as a live region.
- Each child control must retain its own accessible label and validation.
