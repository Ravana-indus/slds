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
          cancelLabel: 'Cancel',
          applyLabel: 'Apply',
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
    final frame = find.descendant(
      of: find.byType(SldsTimePicker),
      matching: find.byType(Material),
    );
    expect(tester.getSize(frame.first), const Size(258, 394));
    expect(find.text('Set your time'), findsOneWidget);
    expect(tester.getSize(find.byIcon(Icons.access_time_outlined)),
        const Size(24, 24));
    final title = tester.widget<Text>(find.text('Set your time')).style!;
    expect(title.fontSize, 16);
    expect(title.height, closeTo(26 / 16, .0001));
    final period = tester.widget<Text>(find.text('AM')).style!;
    expect(period.fontSize, 18);
    expect(period.height, closeTo(28 / 18, .0001));
    final hourField = find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.constraints?.maxWidth == 44 &&
          widget.constraints?.maxHeight == 40,
    );
    final minuteField = find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.constraints?.maxWidth == 49 &&
          widget.constraints?.maxHeight == 40,
    );
    expect(tester.getSize(hourField), const Size(44, 40));
    expect(tester.getSize(minuteField), const Size(49, 40));
    expect(
        tester.getSize(find.bySemanticsLabel('Hour 12')), const Size(48, 48));
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Apply'), findsOneWidget);
    // 28 is now a minimum that scales with the user's text size rather than a
    // hard height, so the label is never clipped at accessibility sizes.
    final actionSize = tester.getSize(find.byType(SldsButton).first);
    expect(actionSize.width, 109);
    expect(actionSize.height, greaterThanOrEqualTo(28));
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
