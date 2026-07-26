import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsWarningText,
  path: '[Feedback]/Warning Text',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1237-9377',
)
Widget warningTextUseCase(BuildContext context) => const Padding(
      padding: EdgeInsets.all(16),
      child: SldsWarningText(
        message:
            'You can be fined up to 50,000 LKR if you do not register your changes immediately.',
      ),
    );
