import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Clock selection',
  type: SldsTimePicker,
  path: '[Input]/Time Picker',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1093-12339',
)
Widget timePickerUseCase(BuildContext context) => const _TimePickerDemo();

class _TimePickerDemo extends StatefulWidget {
  const _TimePickerDemo();
  @override
  State<_TimePickerDemo> createState() => _TimePickerDemoState();
}

class _TimePickerDemoState extends State<_TimePickerDemo> {
  TimeOfDay _value = const TimeOfDay(hour: 0, minute: 0);
  SldsTimePickerField _field = SldsTimePickerField.hour;
  @override
  Widget build(BuildContext context) => SldsTimePicker(
    cancelLabel: 'Cancel',
    applyLabel: 'Apply',
    title: 'Set your time',
    value: _value,
    onChanged: (value) => setState(() => _value = value),
    activeField: _field,
    onActiveFieldChanged: (value) => setState(() => _field = value),
    amLabel: 'AM',
    pmLabel: 'PM',
    hourSemanticLabelBuilder: (value) => 'Hour $value',
    minuteSemanticLabelBuilder: (value) => 'Minute $value',
    onCancel: () {},
    onApply: () {},
  );
}
