import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';
import 'slds_date_cell.dart';

/// A month calendar picker based on Figma Date Pickers `1091:8108`.
///
/// The picker is controlled: applications own the selected date and month,
/// while this widget supplies the Figma calendar layout and accessible controls.
class SldsDatePicker extends StatelessWidget {
  /// Creates an SLDS Date Picker.
  const SldsDatePicker({
    super.key,
    required this.displayedMonth,
    required this.onDisplayedMonthChanged,
    required this.onDateSelected,
    required this.monthLabelBuilder,
    required this.weekdayLabels,
    required this.previousMonthSemanticLabel,
    required this.nextMonthSemanticLabel,
    this.selectedDate,
    this.firstDate,
    this.lastDate,
    required this.cancelLabel,
    required this.applyLabel,
    this.onCancel,
    this.onApply,
    this.width,
  });

  /// The first day of the visible month.
  final DateTime displayedMonth;

  /// Called when the user moves to the previous or next month.
  final ValueChanged<DateTime> onDisplayedMonthChanged;

  /// Called when an enabled day is selected.
  final ValueChanged<DateTime> onDateSelected;

  /// The currently selected date.
  final DateTime? selectedDate;

  /// Inclusive earliest selectable date.
  final DateTime? firstDate;

  /// Inclusive latest selectable date.
  final DateTime? lastDate;


  /// Localized cancel label. Required so the picker never ships an
  /// English default into a Sinhala or Tamil screen.
  final String cancelLabel;

  /// Localized apply label.
  final String applyLabel;
  final VoidCallback? onCancel;
  final VoidCallback? onApply;

  /// Builds the localized visible month name.
  final String Function(DateTime month) monthLabelBuilder;

  /// Localized labels for Monday through Sunday.
  final List<String> weekdayLabels;

  /// Localized accessible name for the previous-month control.
  final String previousMonthSemanticLabel;

  /// Localized accessible name for the next-month control.
  final String nextMonthSemanticLabel;

  /// Preferred width, clamped to its parent rather than fixed to Figma's frame.
  final double? width;

  @override
  Widget build(BuildContext context) {
    assert(weekdayLabels.length == DateTime.daysPerWeek,
        'weekdayLabels must contain Monday through Sunday.');
    final tokens = context.slds;
    final month = DateTime(displayedMonth.year, displayedMonth.month);
    const referenceWidth = 328.0;
    return LayoutBuilder(builder: (context, constraints) {
      final desired = width ?? referenceWidth;
      final resolvedWidth = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return Material(
        color: tokens.colors.surfacePage,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        child: SizedBox(
          width: resolvedWidth,
          child: Padding(
            padding: EdgeInsets.all(tokens.dimensions.space24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: tokens.colors.inputBorderDefault),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: tokens.dimensions.space12),
                  child: Column(children: [
                    _MonthHeader(
                      month: month,
                      monthLabel: monthLabelBuilder(month),
                      previousMonthSemanticLabel: previousMonthSemanticLabel,
                      nextMonthSemanticLabel: nextMonthSemanticLabel,
                      onPrevious: () => onDisplayedMonthChanged(
                        DateTime(month.year, month.month - 1),
                      ),
                      onNext: () => onDisplayedMonthChanged(
                        DateTime(month.year, month.month + 1),
                      ),
                    ),
                    SizedBox(height: tokens.dimensions.space8),
                    SldsCalendarGrid(
                      month: month,
                      selectedDate: selectedDate,
                      firstDate: firstDate,
                      lastDate: lastDate,
                      weekdayLabels: weekdayLabels,
                      onDateSelected: onDateSelected,
                    ),
                  ]),
                ),
              ),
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
                  SizedBox(width: tokens.dimensions.space12),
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
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({
    required this.month,
    required this.monthLabel,
    required this.previousMonthSemanticLabel,
    required this.nextMonthSemanticLabel,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime month;
  final String monthLabel;
  final String previousMonthSemanticLabel;
  final String nextMonthSemanticLabel;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final buttonStyle = OutlinedButton.styleFrom(
      minimumSize: const Size(0, 36),
      padding: const EdgeInsets.all(6),
      side: BorderSide(color: tokens.colors.inputBorderDefault),
      shape: const StadiumBorder(),
      foregroundColor: tokens.colors.textPrimary,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
    return Row(children: [
      Expanded(
        child: OutlinedButton(
          onPressed: onPrevious,
          style: buttonStyle,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Semantics(
              label: previousMonthSemanticLabel,
              button: true,
              child: const Icon(Icons.chevron_left, size: 14),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(monthLabel,
                  style: tokens.typography.body2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right, size: 14),
          ]),
        ),
      ),
      const SizedBox(width: 8),
      OutlinedButton(
        onPressed: () {},
        style: buttonStyle,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('${month.year}', style: tokens.typography.body2),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 14),
        ]),
      ),
    ]);
  }
}

/// Reusable 280dp month grid shared by single and range date pickers.
class SldsCalendarGrid extends StatelessWidget {
  /// Creates a calendar grid.
  const SldsCalendarGrid({
    required this.month,
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    required this.weekdayLabels,
    required this.onDateSelected,
    this.rangeStart,
    this.rangeEnd,
  });

  final DateTime month;
  final DateTime? selectedDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final List<String> weekdayLabels;
  final ValueChanged<DateTime> onDateSelected;

  /// Inclusive range start, when rendered in a range picker.
  final DateTime? rangeStart;

  /// Inclusive range end, when rendered in a range picker.
  final DateTime? rangeEnd;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final firstWeekday = DateTime(month.year, month.month, 1).weekday - 1;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final cellCount = ((firstWeekday + daysInMonth + 6) ~/ 7) * 7;
    final previousMonth = DateTime(month.year, month.month - 1, 1);
    final daysInPreviousMonth = DateTime(month.year, month.month, 0).day;
    final cells = <Widget>[
      for (var index = 0; index < cellCount; index++)
        if (index < firstWeekday)
          _dateCell(
            context,
            DateTime(previousMonth.year, previousMonth.month,
                daysInPreviousMonth - firstWeekday + 1 + index),
            inMonth: false,
          )
        else if (index >= firstWeekday + daysInMonth)
          _dateCell(
            context,
            DateTime(month.year, month.month + 1,
                index - firstWeekday - daysInMonth + 1),
            inMonth: false,
          )
        else
          _dateCell(
            context,
            DateTime(month.year, month.month, index - firstWeekday + 1),
            inMonth: true,
          ),
    ];
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Wrap(spacing: 0, runSpacing: 0, children: [
        for (final label in weekdayLabels)
          SizedBox(
            width: 40,
            height: 40,
            child: Center(
              child: Text(label, style: tokens.typography.body2),
            ),
          ),
      ]),
      SizedBox(height: tokens.dimensions.space8),
      Wrap(spacing: 0, runSpacing: tokens.dimensions.space1, children: cells),
    ]);
  }

  Widget _dateCell(BuildContext context, DateTime date,
      {required bool inMonth}) {
    final normalized = DateTime(date.year, date.month, date.day);
    final isSelected =
        selectedDate != null && DateUtils.isSameDay(normalized, selectedDate);
    final isRangeStart = rangeStart != null &&
        DateUtils.isSameDay(normalized, _dateOnly(rangeStart!));
    final isRangeEnd = rangeEnd != null &&
        DateUtils.isSameDay(normalized, _dateOnly(rangeEnd!));
    final inRange = rangeStart != null &&
        rangeEnd != null &&
        normalized.isAfter(_dateOnly(rangeStart!)) &&
        normalized.isBefore(_dateOnly(rangeEnd!));
    final disabled = !inMonth ||
        (firstDate != null && normalized.isBefore(_dateOnly(firstDate!))) ||
        (lastDate != null && normalized.isAfter(_dateOnly(lastDate!)));
    return SldsDateCell(
      label: '${date.day}',
      semanticLabel: '${date.day}/${date.month}/${date.year}',
      state: disabled
          ? SldsDateCellState.disabled
          : isSelected || isRangeStart || isRangeEnd
              ? SldsDateCellState.selected
              : SldsDateCellState.defaultState,
      leftPanel:
          inRange || (isRangeEnd && !DateUtils.isSameDay(rangeStart, rangeEnd)),
      rightPanel: inRange ||
          (isRangeStart && !DateUtils.isSameDay(rangeStart, rangeEnd)),
      onSelected: !inMonth || disabled ? null : () => onDateSelected(normalized),
    );
  }

  DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);
}
