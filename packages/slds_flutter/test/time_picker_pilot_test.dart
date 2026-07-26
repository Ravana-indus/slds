import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildPicker({
    required SldsTimePickerField field,
    ValueChanged<TimeOfDay>? onChanged,
  }) =>
      MaterialApp(
          home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body: SldsTimePicker(
          title: 'Set your time',
          value: const TimeOfDay(hour: 0, minute: 0),
          onChanged: onChanged ?? (_) {},
          activeField: field,
          onActiveFieldChanged: (_) {},
          amLabel: 'AM',
          pmLabel: 'PM',
          hourSemanticLabelBuilder: (value) => 'Hour $value',
          minuteSemanticLabelBuilder: (value) => 'Minute $value',
        )),
      ));

  testWidgets('matches the Figma 12-hour clock composition', (tester) async {
    await tester.pumpWidget(buildPicker(field: SldsTimePickerField.hour));
    expect(find.text('Set your time'), findsOneWidget);
    expect(find.bySemanticsLabel('Hour 12'), findsOneWidget);
    expect(find.bySemanticsLabel('Hour 11'), findsOneWidget);
    expect(find.bySemanticsLabel('Hour 1'), findsOneWidget);
  });

  testWidgets('selects an hour and an accessible five-minute increment',
      (tester) async {
    TimeOfDay? selected;
    await tester.pumpWidget(buildPicker(
      field: SldsTimePickerField.hour,
      onChanged: (value) => selected = value,
    ));
    await tester.tap(find.bySemanticsLabel('Hour 3'));
    expect(selected, const TimeOfDay(hour: 3, minute: 0));
    await tester.pumpWidget(buildPicker(
      field: SldsTimePickerField.minute,
      onChanged: (value) => selected = value,
    ));
    await tester.tap(find.bySemanticsLabel('Minute 15'));
    expect(selected, const TimeOfDay(hour: 0, minute: 15));
  });

  testWidgets('clamps to a narrow mobile parent', (tester) async {
    await tester.binding.setSurfaceSize(const Size(220, 700));
    await tester.pumpWidget(buildPicker(field: SldsTimePickerField.hour));
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
