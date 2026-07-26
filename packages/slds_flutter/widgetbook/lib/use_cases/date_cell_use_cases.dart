import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Figma states',
  type: SldsDateCell,
  path: '[Input]/Base Date Component',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1091-7673',
)
Widget dateCellUseCase(BuildContext context) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final state in SldsDateCellState.values)
          SldsDateCell(label: '03', state: state, onSelected: () {}),
      ],
    );
