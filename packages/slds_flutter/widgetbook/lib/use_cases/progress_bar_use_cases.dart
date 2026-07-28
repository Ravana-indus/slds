import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma levels',
  type: SldsProgressBar,
  path: '[Feedback]/Progress Bar',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=346-4321',
)
Widget progressBarUseCase(BuildContext context) => Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var value = 0; value <= 100; value += 10) ...[
        SldsProgressBar(value: value),
        const SizedBox(height: 12),
      ],
      const SldsProgressBar(value: 50, showLabel: false),
    ],
  ),
);
