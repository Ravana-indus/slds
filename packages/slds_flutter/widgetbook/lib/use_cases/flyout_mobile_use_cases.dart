import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Expanded',
  type: SldsFlyoutMobile,
  path: '[Navigation]/Flyout Mobile',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1018-33957',
)
Widget flyoutMobileUseCase(BuildContext context) => SldsFlyoutMobile(
  type: SldsFlyoutMobileType.expanded,
  rows: [
    SldsFlyoutItem(
      title: 'Services',
      icon: const Icon(Icons.keyboard_arrow_up),
      onPressed: () {},
    ),
  ],
  sections: [
    SldsFlyoutSection(
      title: 'Services',
      items: [
        SldsFlyoutItem(
          title: 'Apply online',
          icon: const Icon(Icons.description_outlined),
          onPressed: () {},
        ),
      ],
    ),
  ],
);
