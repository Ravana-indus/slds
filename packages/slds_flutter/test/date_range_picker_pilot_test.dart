import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  Widget buildPicker(
          {ValueChanged<SldsDateRange?>? onChanged, SldsDateRange? range}) =>
      MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body: SldsDateRangePicker(
                cancelLabel: 'Cancel',
                applyLabel: 'Apply',
                displayedMonth: DateTime(2026, 1),
                onDisplayedMonthChanged: (_) {},
                onRangeChanged: onChanged ?? (_) {},
                range: range,
                monthLabelBuilder: (date) =>
                    date.month == 1 ? 'January' : 'February',
                weekdayLabels: const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
                previousMonthSemanticLabel: 'Previous month',
                nextMonthSemanticLabel: 'Next month',
              ))));
  testWidgets('renders the paired Figma calendar geometry', (tester) async {
    await tester.pumpWidget(buildPicker(
        range: SldsDateRange(DateTime(2026, 1, 3), DateTime(2026, 2, 4))));
    expect(find.text('January'), findsOneWidget);
    expect(find.text('February'), findsOneWidget);
    // Both 5-row grids (Jan starts Thu, Feb starts Sun) render Dec/Mar
    // spillover days per the Figma calendar.
    expect(find.byType(SldsDateCell), findsNWidgets(70));
  });
  testWidgets('starts and completes an ordered date range', (tester) async {
    SldsDateRange? result;
    await tester.pumpWidget(buildPicker(onChanged: (value) => result = value));
    await tester.tap(find.bySemanticsLabel('3/1/2026'));
    expect(result?.start, DateTime(2026, 1, 3));
    expect(result?.end, DateTime(2026, 1, 3));
    await tester.pumpWidget(
        buildPicker(range: result, onChanged: (value) => result = value));
    await tester.tap(find.bySemanticsLabel('5/1/2026'));
    expect(result?.end, DateTime(2026, 1, 5));
  });
  testWidgets('stacks calendar panels within a phone constraint',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 1000));
    await tester.pumpWidget(buildPicker());
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
