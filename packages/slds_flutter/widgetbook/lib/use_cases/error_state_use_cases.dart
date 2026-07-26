import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Error types',
  type: SldsErrorState,
  path: '[Feedback]/Error State',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=408-3103',
)
Widget errorStateUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    for (final type in SldsErrorStateType.values) ...[
      SldsErrorState(
        type: type,
        illustration: const Icon(Icons.error_outline, size: 120),
        title: type == SldsErrorStateType.maintenance
            ? 'System is down for Maintenance'
            : 'This page isn’t working',
        description: 'Please try again later.',
        action: type == SldsErrorStateType.maintenance
            ? null
            : SldsButton.label(label: 'Go to Home', onPressed: () {}),
      ),
      const SizedBox(height: 32),
    ],
  ],
);
