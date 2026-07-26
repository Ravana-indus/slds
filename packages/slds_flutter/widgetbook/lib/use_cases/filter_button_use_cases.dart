import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Selected and deselected',
  type: SldsFilterButton,
  path: '[Input]/Filter Buttons',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1163-6045',
)
Widget filterButtonUseCase(BuildContext context) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SldsFilterButton(label: 'Date posted', selected: true, count: 3, onPressed: () {}),
        const SizedBox(width: 16),
        SldsFilterButton(label: 'Filter one', selected: false, onPressed: () {}),
      ],
    );
