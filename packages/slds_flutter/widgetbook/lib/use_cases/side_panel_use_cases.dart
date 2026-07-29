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
  bodyHeight: 900,
  closeSemanticLabel: 'Close panel',
  onClose: () {},
  footerActions: [
    SldsButton.label(
      label: 'Cancel',
      variant: SldsButtonVariant.secondary,
      onPressed: () {},
    ),
    SldsButton.label(label: 'Save Changes', onPressed: () {}),
  ],
  child: const Text(
    'A side panel provides contextual information or asks for a decision.',
  ),
);

@widgetbook.UseCase(
  name: 'Optional regions and content slot',
  type: SldsSidePanel,
  path: '[Overlay]/Side Panel',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1165-2587',
)
Widget sidePanelOptionalRegionsUseCase(BuildContext context) => SldsSidePanel(
  title: 'Read-only detail',
  child: const Text('Content slot without close control or footer actions.'),
);
