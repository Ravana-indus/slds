import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Selected and deselected',
  type: SldsCheckButton,
  path: '[Input]/Check Button',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1164-7065',
)
Widget checkButtonUseCase(BuildContext context) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SldsCheckButton(label: 'Option One', selected: true, onChanged: (_) {}),
        const SizedBox(width: 16),
        SldsCheckButton(label: 'Option One', selected: false, onChanged: (_) {}),
      ],
    );
