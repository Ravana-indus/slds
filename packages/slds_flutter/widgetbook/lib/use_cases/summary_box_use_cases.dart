import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'With and without icon',
  type: SldsSummaryBox,
  path: '[Feedback]/Summary Box',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1075-260',
)
Widget summaryBoxUseCase(BuildContext context) => const Padding(
  padding: EdgeInsets.all(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SldsSummaryBox(
        title: 'Important Notice',
        message:
            'Please ensure you bring your verified biometric identification document and proof of address to your scheduled face-to-face appointment.',
      ),
      SizedBox(height: 20),
      SldsSummaryBox(
        title: 'Important Notice',
        message:
            'Please ensure you bring your verified biometric identification document and proof of address to your scheduled face-to-face appointment.',
        variant: SldsSummaryBoxVariant.withoutIcon,
      ),
    ],
  ),
);
