import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaCheckbox =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=542-442';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsCheckbox,
  path: '[Input]/Checkbox',
  designLink: _figmaCheckbox,
)
Widget checkboxInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final disabled = knobs.boolean(label: 'Disabled');
  return Center(
    child: SldsCheckbox(
      value: knobs.boolean(label: 'Checked'),
      indeterminate: knobs.boolean(label: 'Indeterminate'),
      size: knobs.object.dropdown(
        label: 'Size',
        options: SldsCheckboxSize.values,
        labelBuilder: (value) => value.name,
      ),
      focused: knobs.boolean(label: 'Focused'),
      onChanged: disabled ? null : (_) {},
      label: knobs.string(
        label: 'Label',
        initialValue: 'Accept terms and conditions',
      ),
    ),
  );
}
