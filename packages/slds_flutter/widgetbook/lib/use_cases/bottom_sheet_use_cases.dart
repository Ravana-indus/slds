import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Navigation controls',
  type: SldsBottomSheet,
  path: '[Overlay]/Bottom Sheet',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=533-4755',
)
Widget bottomSheetUseCase(BuildContext context) => SldsBottomSheet(
      title: 'Onboarding Steps',
      onBack: () {},
      onClose: () {},
      backSemanticLabel: 'Back',
      closeSemanticLabel: 'Close',
      child: const SizedBox(
        height: 300,
        child: Center(child: Text('Bottom sheet content slot')),
      ),
    );
