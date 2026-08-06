import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Default calendar',
  type: SldsDatePicker,
  path: '[Input]/Date Picker',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1091-8108',
)
Widget datePickerUseCase(BuildContext context) => const _DatePickerDemo();

class _DatePickerDemo extends StatefulWidget {
  const _DatePickerDemo();

  @override
  State<_DatePickerDemo> createState() => _DatePickerDemoState();
}

class _DatePickerDemoState extends State<_DatePickerDemo> {
  DateTime _selected = DateTime(2026, 1, 3);
  DateTime _month = DateTime(2026, 1);

  @override
  Widget build(BuildContext context) => SldsDatePicker(
    cancelLabel: 'Cancel',
    applyLabel: 'Apply',
    displayedMonth: _month,
    selectedDate: _selected,
    onDisplayedMonthChanged: (value) => setState(() => _month = value),
    onDateSelected: (value) => setState(() => _selected = value),
    monthLabelBuilder: _englishMonth,
    weekdayLabels: const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
    previousMonthSemanticLabel: 'Previous month',
    nextMonthSemanticLabel: 'Next month',
  );

  static String _englishMonth(DateTime date) => const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ][date.month - 1];
}
