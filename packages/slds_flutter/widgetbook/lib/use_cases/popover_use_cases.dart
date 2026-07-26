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
          description: 'Additional contextual information.',
        ),
        const SizedBox(height: 16),
        const SldsPopover(
          title: 'This is a simple popover',
          variant: SldsPopoverVariant.minimal,
        ),
        const SizedBox(height: 16),
        SldsPopover(
          title: 'This is an advance popover',
          description: 'Additional contextual information.',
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
