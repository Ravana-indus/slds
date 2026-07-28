import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default',
  type: SldsConfirmationDialog,
  path: '[Overlay]/Confirmation Dialog',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1165-1272',
)
Widget confirmationDialogUseCase(
  BuildContext context,
) => SldsConfirmationDialog(
  title: 'Do you want to delete your information',
  description:
      'Do you really want to delete your information permanently. This process cannot be undone.',
  cancelAction: SldsButton.label(
    label: 'Cancel',
    variant: SldsButtonVariant.secondary,
    onPressed: () {},
  ),
  confirmAction: SldsButton.label(label: 'Yes, Delete', onPressed: () {}),
);

@widgetbook.UseCase(
  name: 'Confirmation action only',
  type: SldsConfirmationDialog,
  path: '[Overlay]/Confirmation Dialog',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1165-1272',
)
Widget confirmationDialogPrimaryOnlyUseCase(BuildContext context) =>
    SldsConfirmationDialog(
      title: 'Discard draft',
      description: 'Your unsaved changes will be permanently discarded.',
      confirmAction: SldsButton.label(
        label: 'Discard',
        variant: SldsButtonVariant.destructive,
        onPressed: () {},
      ),
    );
