import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';
import 'slds_date_picker.dart';

/// A controlled inclusive date range.
class SldsDateRange {
  /// Creates an ordered date range.
  const SldsDateRange(this.start, this.end);
  final DateTime start;
  final DateTime end;
}

/// Two synchronized month calendars based on Figma Date Range Pickers `1113:2708`.
class SldsDateRangePicker extends StatelessWidget {
  /// Creates an SLDS Date Range Picker.
  const SldsDateRangePicker({
    super.key,
    required this.displayedMonth,
    required this.onDisplayedMonthChanged,
    required this.onRangeChanged,
    required this.monthLabelBuilder,
    required this.weekdayLabels,
    required this.previousMonthSemanticLabel,
    required this.nextMonthSemanticLabel,
    this.range,
    this.firstDate,
    this.lastDate,
    required this.cancelLabel,
    required this.applyLabel,
    this.onCancel,
    this.onApply,
    this.width,
  });
  final DateTime displayedMonth;
  final ValueChanged<DateTime> onDisplayedMonthChanged;
  final ValueChanged<SldsDateRange?> onRangeChanged;
  final String Function(DateTime month) monthLabelBuilder;
  final List<String> weekdayLabels;
  final String previousMonthSemanticLabel;
  final String nextMonthSemanticLabel;
  final SldsDateRange? range;
  final DateTime? firstDate;
  final DateTime? lastDate;

  /// Localized cancel label. Required so the picker never ships an
  /// English default into a Sinhala or Tamil screen.
  final String cancelLabel;

  /// Localized apply label.
  final String applyLabel;
  final VoidCallback? onCancel;
  final VoidCallback? onApply;
  final double? width;

  @override
  Widget build(BuildContext context) {
    assert(weekdayLabels.length == DateTime.daysPerWeek);
    final tokens = context.slds;
    final firstMonth = DateTime(displayedMonth.year, displayedMonth.month);
    final secondMonth = DateTime(firstMonth.year, firstMonth.month + 1);
    const referenceWidth = 648.0;
    return LayoutBuilder(builder: (context, constraints) {
      final desired = width ?? referenceWidth;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      final stacked = resolved < referenceWidth;
      final calendars = [
        _RangeCalendar(
          month: firstMonth,
          monthLabel: monthLabelBuilder(firstMonth),
          weekdayLabels: weekdayLabels,
          range: range,
          firstDate: firstDate,
          lastDate: lastDate,
          previousMonthSemanticLabel: previousMonthSemanticLabel,
          showPrevious: true,
          showNext: false,
          onPrevious: () => onDisplayedMonthChanged(
              DateTime(firstMonth.year, firstMonth.month - 1)),
          onNext: () {},
          onDateSelected: _select,
        ),
        _RangeCalendar(
          month: secondMonth,
          monthLabel: monthLabelBuilder(secondMonth),
          weekdayLabels: weekdayLabels,
          range: range,
          firstDate: firstDate,
          lastDate: lastDate,
          nextMonthSemanticLabel: nextMonthSemanticLabel,
          showPrevious: false,
          showNext: true,
          onPrevious: () {},
          onNext: () => onDisplayedMonthChanged(
              DateTime(firstMonth.year, firstMonth.month + 1)),
          onDateSelected: _select,
        ),
      ];
      return Material(
        color: tokens.colors.surfacePage,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        child: SizedBox(
          width: resolved,
          child: Padding(
            padding: EdgeInsets.all(tokens.dimensions.space24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              stacked
                  ? Column(mainAxisSize: MainAxisSize.min, children: [
                      calendars[0],
                      SizedBox(height: tokens.dimensions.space24),
                      calendars[1],
                    ])
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: calendars),
              SizedBox(height: tokens.dimensions.space12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SldsButton.label(
                    label: cancelLabel,
                    variant: SldsButtonVariant.secondary,
                    size: SldsButtonSize.small,
                    onPressed: onCancel,
                  ),
                  SizedBox(width: tokens.dimensions.space8),
                  SldsButton.label(
                    label: applyLabel,
                    size: SldsButtonSize.small,
                    onPressed: onApply,
                  ),
                ],
              ),
            ]),
          ),
        ),
      );
    });
  }

  void _select(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    if (range == null || !normalized.isAfter(_dateOnly(range!.start))) {
      onRangeChanged(SldsDateRange(normalized, normalized));
      return;
    }
    onRangeChanged(SldsDateRange(_dateOnly(range!.start), normalized));
  }

  DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);
}

class _RangeCalendar extends StatelessWidget {
  const _RangeCalendar({
    required this.month,
    required this.monthLabel,
    required this.weekdayLabels,
    required this.range,
    required this.firstDate,
    required this.lastDate,
    required this.showPrevious,
    required this.showNext,
    required this.onPrevious,
    required this.onNext,
    required this.onDateSelected,
    this.previousMonthSemanticLabel,
    this.nextMonthSemanticLabel,
  });
  final DateTime month;
  final String monthLabel;
  final List<String> weekdayLabels;
  final SldsDateRange? range;
  final DateTime? firstDate, lastDate;
  final bool showPrevious, showNext;
  final VoidCallback onPrevious, onNext;
  final ValueChanged<DateTime> onDateSelected;
  final String? previousMonthSemanticLabel, nextMonthSemanticLabel;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final navStyle = IconButton.styleFrom(
      minimumSize: const Size(32, 32),
      padding: const EdgeInsets.all(6),
      side: BorderSide(color: tokens.colors.inputBorderDefault),
      shape: const CircleBorder(),
      foregroundColor: tokens.colors.textPrimary,
    );
    return SizedBox(
      width: 280,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Row(children: [
          if (showPrevious)
            IconButton(
                onPressed: onPrevious,
                style: navStyle,
                tooltip: previousMonthSemanticLabel,
                icon: const Icon(Icons.chevron_left, size: 14)),
          if (showPrevious) const SizedBox(width: 8),
          Expanded(
              child: Center(
                  child: Text(monthLabel, style: tokens.typography.body2))),
          if (showNext) const SizedBox(width: 8),
          if (showNext)
            IconButton(
                onPressed: onNext,
                style: navStyle,
                tooltip: nextMonthSemanticLabel,
                icon: const Icon(Icons.chevron_right, size: 14)),
        ]),
        SizedBox(height: tokens.dimensions.space8),
        SldsCalendarGrid(
          month: month,
          selectedDate: null,
          firstDate: firstDate,
          lastDate: lastDate,
          weekdayLabels: weekdayLabels,
          onDateSelected: onDateSelected,
          rangeStart: range?.start,
          rangeEnd: range?.end,
        ),
      ]),
    );
  }
}
