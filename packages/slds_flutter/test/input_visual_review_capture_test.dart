import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child, Size size) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
            body: Center(child: SizedBox.fromSize(size: size, child: child))),
      ),
    );

String _month(DateTime value) => value.month == 1 ? 'January' : 'February';

void main() {
  testWidgets('date picker and range captures', (tester) async {
    const dateSize = Size(368, 432);
    await tester.binding.setSurfaceSize(dateSize);
    await tester.pumpWidget(_app(
        SldsDatePicker(
          cancelLabel: 'Cancel',
          applyLabel: 'Apply',
          displayedMonth: DateTime(2026, 1),
          selectedDate: DateTime(2026, 1, 18),
          onDisplayedMonthChanged: (_) {},
          onDateSelected: (_) {},
          monthLabelBuilder: _month,
          weekdayLabels: const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
          previousMonthSemanticLabel: 'Previous month',
          nextMonthSemanticLabel: 'Next month',
        ),
        dateSize));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/input_date_picker.png'));

    const rangeSize = Size(688, 444);
    await tester.binding.setSurfaceSize(rangeSize);
    await tester.pumpWidget(_app(
        SldsDateRangePicker(
          cancelLabel: 'Cancel',
          applyLabel: 'Apply',
          displayedMonth: DateTime(2026, 1),
          range: SldsDateRange(DateTime(2026, 1, 13), DateTime(2026, 1, 18)),
          onDisplayedMonthChanged: (_) {},
          onRangeChanged: (_) {},
          monthLabelBuilder: _month,
          weekdayLabels: const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
          previousMonthSemanticLabel: 'Previous month',
          nextMonthSemanticLabel: 'Next month',
        ),
        rangeSize));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/input_date_range.png'));
  });

  testWidgets('dropdown and search captures', (tester) async {
    const size = Size(393, 802);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SldsDropdown<String>(
              label: 'District',
              items: const [
                SldsDropdownItem(value: 'a', label: 'Option One'),
                SldsDropdownItem(value: 'b', label: 'Option Two')
              ],
              onChanged: (_) {},
              visualState: SldsDropdownVisualState.selectedOpen,
              helperText: 'Helper text',
            ),
            SldsSearchBar(
                placeholder: 'Search',
                visualState: SldsSearchBarState.suggestions,
                suggestions: const ['Birth Certificate', 'Driving License']),
          ],
        ),
        size));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/input_dropdown_search.png'));
  });

  testWidgets('time picker capture', (tester) async {
    const size = Size(298, 434);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
      SldsTimePicker(
        cancelLabel: 'Cancel',
        applyLabel: 'Apply',
        title: 'Set Your Time',
        value: const TimeOfDay(hour: 7, minute: 0),
        onChanged: (_) {},
        activeField: SldsTimePickerField.hour,
        onActiveFieldChanged: (_) {},
        amLabel: 'AM',
        pmLabel: 'PM',
        hourSemanticLabelBuilder: (value) => 'Hour $value',
        minuteSemanticLabelBuilder: (value) => 'Minute $value',
      ),
      size,
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/input_time_picker.png'));
  });

  testWidgets('combo, OTP, and upload captures', (tester) async {
    const size = Size(392, 720);
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(_app(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SldsComboBox(
            label: 'District',
            placeholder: 'Select district',
            options: const ['Batticaloa', 'Colombo', 'Jaffna'],
            selectedValues: const ['Colombo', 'Jaffna'],
            multiple: true,
            visualState: SldsComboBoxState.multiSelect,
            onSelectionChanged: (_) {},
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final state in SldsOtpFieldState.values)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: SldsOtpField(
                    size: SldsOtpFieldSize.small,
                    visualState: state,
                    semanticLabel: 'OTP ${state.name}',
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          SldsUpload(
            label: 'Upload',
            uploadActionLabel: 'Upload',
            supportingText: 'PDF, JPEG or PNG less than 5MB',
            onSelectRequested: () {},
          ),
        ],
      ),
      size,
    ));
    await expectLater(find.byType(Scaffold),
        matchesGoldenFile('goldens/input_combo_otp_upload.png'));
  });
}
