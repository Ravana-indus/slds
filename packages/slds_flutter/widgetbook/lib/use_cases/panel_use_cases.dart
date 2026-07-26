import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Completion',
  type: SldsPanel,
  path: '[Feedback]/Panel',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1237-9378',
)
Widget panelUseCase(BuildContext context) => Padding(
      padding: const EdgeInsets.all(16),
      child: SldsPanel(
        title: 'Application Complete',
        message:
            'Your submission was successful. We have sent a comprehensive receipt confirmation to your registered email address.',
        referenceLabel: 'Your Reference Number',
        reference: 'HDJ2-123F-99XA',
        actionLabel: 'Go to Homepage',
        onAction: () {},
      ),
    );
