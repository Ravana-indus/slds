import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaDialog =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=533-3910';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsDialog,
  path: '[Feedback]/Dialog',
  designLink: _figmaDialog,
)
Widget dialogInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  return Center(
    child: SldsDialog(
      title: knobs.string(label: 'Title', initialValue: 'Basic dialog title'),
      message: knobs.string(
        label: 'Message',
        initialValue:
            'A dialog is a modal window that appears in front of app content to provide critical information or ask for a decision',
      ),
      secondaryAction: SldsButton(
        label: knobs.string(
          label: 'Secondary action label',
          initialValue: 'Cancel',
        ),
        variant: SldsButtonVariant.secondary,
        size: SldsButtonSize.medium,
        onPressed: () {},
      ),
      primaryAction: SldsButton(
        label: knobs.string(
          label: 'Primary action label',
          initialValue: 'Continue',
        ),
        size: SldsButtonSize.medium,
        onPressed: () {},
      ),
    ),
  );
}

@widgetbook.UseCase(
  name: 'Optional action slot',
  type: SldsDialog,
  path: '[Feedback]/Dialog',
  designLink: _figmaDialog,
)
Widget dialogPrimaryOnlyUseCase(BuildContext context) => Center(
  child: SldsDialog(
    title: 'Unsaved changes',
    message: 'Your changes will be lost if you continue.',
    primaryAction: SldsButton.label(label: 'Continue', onPressed: () {}),
  ),
);
