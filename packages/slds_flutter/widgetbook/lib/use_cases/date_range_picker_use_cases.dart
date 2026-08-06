import 'package:flutter/material.dart';
import 'package:slds_flutter/slds_flutter.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'Range selection',
  type: SldsDateRangePicker,
  path: '[Input]/Date Range Picker',
  designLink:
      'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG/SLDS_Alpha-V0.1?node-id=1113-2708',
)
Widget dateRangePickerUseCase(BuildContext context) => _DateRangeDemo();

class _DateRangeDemo extends StatefulWidget {
  @override
  State<_DateRangeDemo> createState() => _DateRangeDemoState();
}

class _DateRangeDemoState extends State<_DateRangeDemo> {
  SldsDateRange? _range = SldsDateRange(
    DateTime(2026, 1, 3),
    DateTime(2026, 2, 4),
  );
  DateTime _month = DateTime(2026, 1);
  @override
  Widget build(BuildContext context) => SldsDateRangePicker(
    cancelLabel: 'Cancel',
    applyLabel: 'Apply',
    displayedMonth: _month,
    onDisplayedMonthChanged: (value) => setState(() => _month = value),
    onRangeChanged: (value) => setState(() => _range = value),
    range: _range,
    monthLabelBuilder: (date) => date.month == 1 ? 'January' : 'February',
    weekdayLabels: const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
    previousMonthSemanticLabel: 'Previous month',
    nextMonthSemanticLabel: 'Next month',
  );
}
