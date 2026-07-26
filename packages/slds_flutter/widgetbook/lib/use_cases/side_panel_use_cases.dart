import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsSidePanel,
  path: '[Overlay]/Side Panel',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1165-2587',
)
Widget sidePanelUseCase(BuildContext context) => SldsSidePanel(
      title: 'Case Detail Panel',
      closeSemanticLabel: 'Close panel',
      onClose: () {},
      child: const Text(
        'A side panel provides contextual information or asks for a decision.',
      ),
      footerActions: [
        SldsButton.label(
          label: 'Cancel',
          variant: SldsButtonVariant.secondary,
          onPressed: () {},
        ),
        SldsButton.label(label: 'Save Changes', onPressed: () {}),
      ],
    );
