import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Loading',
  type: SldsLoadingSpinner,
  path: '[Feedback]/Loading Spinner',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=459-1328',
)
Widget loadingSpinnerUseCase(BuildContext context) => const Padding(
  padding: EdgeInsets.all(16),
  child: SldsLoadingSpinner(label: 'Loading...'),
);
