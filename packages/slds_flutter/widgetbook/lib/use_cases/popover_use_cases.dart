import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'All variants',
  type: SldsPopover,
  path: '[Overlay]/Popover',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1186-1353',
)
Widget popoverUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const SldsPopover(
      title: 'This is a Popover',
      description:
          'A popover is a small overlay that appears above app content to show additional information or options without interrupting the workflow.',
    ),
    const SizedBox(height: 16),
    const SldsPopover(
      title: 'This is a simple popover',
      variant: SldsPopoverVariant.minimal,
    ),
    const SizedBox(height: 16),
    SldsPopover(
      title: 'This is an advance popover',
      description:
          'A popover is a small overlay that appears above app content to show additional information or options without interrupting the workflow.',
      variant: SldsPopoverVariant.advance,
      secondaryAction: SldsButton.label(
        label: 'Got it',
        variant: SldsButtonVariant.secondary,
        onPressed: () {},
      ),
      primaryAction: SldsButton.label(label: 'Learn More', onPressed: () {}),
    ),
  ],
);

@widgetbook.UseCase(
  name: 'Advance action-slot matrix',
  type: SldsPopover,
  path: '[Overlay]/Popover',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1186-1353',
)
Widget popoverActionSlotsUseCase(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    SldsPopover(
      title: 'Primary action only',
      description: 'The primary nested action slot is populated.',
      variant: SldsPopoverVariant.advance,
      primaryAction: SldsButton.label(label: 'Continue', onPressed: () {}),
    ),
    const SizedBox(height: 16),
    SldsPopover(
      title: 'Secondary action only',
      description: 'The secondary nested action slot is populated.',
      variant: SldsPopoverVariant.advance,
      secondaryAction: SldsButton.label(
        label: 'Dismiss',
        variant: SldsButtonVariant.secondary,
        onPressed: () {},
      ),
    ),
  ],
);
