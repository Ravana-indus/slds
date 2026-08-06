import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildPicker({ValueChanged<DateTime>? onSelected, double? width}) =>
      MaterialApp(
        home: Scaffold(
          body: SldsTheme(
            data: SldsTokenSet.light(),
            child: SldsDatePicker(
              cancelLabel: 'Cancel',
              applyLabel: 'Apply',
              displayedMonth: DateTime(2026, 1),
              selectedDate: DateTime(2026, 1, 3),
              firstDate: DateTime(2026, 1, 2),
              lastDate: DateTime(2026, 1, 30),
              onDisplayedMonthChanged: (_) {},
              onDateSelected: onSelected ?? (_) {},
              monthLabelBuilder: (_) => 'January',
              weekdayLabels: const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
              previousMonthSemanticLabel: 'Previous month',
              nextMonthSemanticLabel: 'Next month',
              width: width,
            ),
          ),
        ),
      );

  testWidgets('renders the Figma 7-column month grid and selected date',
      (tester) async {
    await tester.pumpWidget(buildPicker());
    expect(find.text('January'), findsOneWidget);
    expect(find.text('2026'), findsOneWidget);
    expect(find.text('Mo'), findsOneWidget);
    // January 2026 starts on Thursday, so the 5-row grid also renders the
    // trailing December/February spillover days per the Figma calendar.
    expect(find.byType(SldsDateCell), findsNWidgets(35));
  });

  testWidgets('selects only enabled calendar dates', (tester) async {
    DateTime? selected;
    await tester
        .pumpWidget(buildPicker(onSelected: (value) => selected = value));
    await tester.tap(find.bySemanticsLabel('3/1/2026'));
    expect(selected, DateTime(2026, 1, 3));
    await tester.tap(find.bySemanticsLabel('31/1/2026'));
    expect(selected, DateTime(2026, 1, 3));
  });

  testWidgets('clamps to a mobile parent instead of overflowing',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(280, 700));
    await tester.pumpWidget(buildPicker(width: 328));
    await tester.pump();
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
