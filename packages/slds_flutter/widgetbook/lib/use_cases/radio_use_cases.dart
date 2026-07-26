import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _figmaRadio =
    'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=541-307';

@widgetbook.UseCase(
  name: 'Interactive contract',
  type: SldsRadio<int>,
  path: '[Input]/Radio',
  designLink: _figmaRadio,
)
Widget radioInteractiveUseCase(BuildContext context) {
  final knobs = context.knobs;
  final selected = knobs.boolean(label: 'Selected');
  final disabled = knobs.boolean(label: 'Disabled');
  return Center(
    child: SldsRadio<int>(
      value: 1,
      groupValue: selected ? 1 : 2,
      size: knobs.object.dropdown(
        label: 'Size',
        options: SldsRadioSize.values,
        labelBuilder: (value) => value.name,
      ),
      focused: knobs.boolean(label: 'Focused'),
      onChanged: disabled ? null : (_) {},
      label: knobs.string(label: 'Label', initialValue: 'Option'),
    ),
  );
}
