import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaComboBox =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=543-5821';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsComboBox,
  path: '[Input]/Combo Box',
  designLink: _figmaComboBox,
)
Widget comboBoxInteractiveUseCase(BuildContext context) {
  final state = context.knobs.object.dropdown(
    label: 'Figma state',
    options: SldsComboBoxState.values,
    labelBuilder: (value) => value.name,
  );
  return Center(
    child: SldsComboBox(
      label: 'District',
      placeholder: 'Select district',
      options: const ['Colombo', 'Jaffna', 'Kegalle', 'Trincomalee'],
      selectedValues: state == SldsComboBoxState.defaultState
          ? const []
          : const ['Colombo', 'Jaffna'],
      multiple: true,
      visualState: state,
      onSelectionChanged: (_) {},
      clearSelectionSemanticLabel: 'Remove district',
    ),
  );
}
