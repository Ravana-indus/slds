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

@widgetbook.UseCase(
  name: 'Figma range-panel matrix',
  type: SldsDateCell,
  path: '[Input]/Base Date Component',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1091-7673',
)
Widget dateCellMatrixUseCase(BuildContext context) => SingleChildScrollView(
  padding: const EdgeInsets.all(24),
  child: Wrap(
    spacing: 20,
    runSpacing: 16,
    children: [
      for (final state in SldsDateCellState.values)
        for (final leftPanel in [false, true])
          for (final rightPanel in [false, true])
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${state.name} / left $leftPanel / right $rightPanel'),
                const SizedBox(height: 8),
                SldsDateCell(
                  label: '03',
                  state: state,
                  leftPanel: leftPanel,
                  rightPanel: rightPanel,
                  onSelected: () {},
                ),
              ],
            ),
    ],
  ),
);
