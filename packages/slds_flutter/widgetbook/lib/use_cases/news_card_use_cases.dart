import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Both variants',
  type: SldsNewsCard,
  path: '[Display]/News Card',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1081-5493',
)
Widget newsCardUseCase(BuildContext context) => const Padding(
  padding: EdgeInsets.all(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SldsNewsCard(
        title: 'Ministry of Finance Unveils New Economic Growth Strategy',
        description:
            'The Ministry of Finance has introduced a comprehensive plan aimed at boosting the nation\'s economic development.',
      ),
      SizedBox(height: 32),
      SldsNewsCard(
        title: 'Ministry of Finance Unveils New Economic Growth Strategy',
        variant: SldsNewsCardVariant.withoutDescription,
      ),
    ],
  ),
);
