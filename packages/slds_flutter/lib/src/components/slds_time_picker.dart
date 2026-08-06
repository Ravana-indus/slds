import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';

/// The clock value currently edited by [SldsTimePicker].
enum SldsTimePickerField { hour, minute }

/// A controlled 12-hour clock picker based on Figma Time Picker `1093:12339`.
///
/// All visible copy is supplied by the application so the component remains
/// locale-neutral. The application owns the selected [value].
class SldsTimePicker extends StatelessWidget {
  /// Creates an SLDS Time Picker.
  const SldsTimePicker({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    required this.activeField,
    required this.onActiveFieldChanged,
    required this.amLabel,
    required this.pmLabel,
    required this.hourSemanticLabelBuilder,
    required this.minuteSemanticLabelBuilder,
    this.titleLeading,
    required this.cancelLabel,
    required this.applyLabel,
    this.onCancel,
    this.onApply,
    this.width,
  });

  /// Localized picker title.
  final String title;

  /// Current selected time.
  final TimeOfDay value;

  /// Receives a newly selected time.
  final ValueChanged<TimeOfDay> onChanged;

  /// Whether the clock is selecting an hour or five-minute increment.
  final SldsTimePickerField activeField;

  /// Changes the active field.
  final ValueChanged<SldsTimePickerField> onActiveFieldChanged;

  /// Localized AM label.
  final String amLabel;

  /// Localized PM label.
  final String pmLabel;

  /// Builds an accessible localized label for a 12-hour clock value.
  final String Function(int hour) hourSemanticLabelBuilder;

  /// Builds an accessible localized label for a minute increment.
  final String Function(int minute) minuteSemanticLabelBuilder;

  /// Optional Figma-backed leading clock icon supplied by the application.
  final Widget? titleLeading;


  /// Localized cancel label. Required so the picker never ships an
  /// English default into a Sinhala or Tamil screen.
  final String cancelLabel;

  /// Localized apply label.
  final String applyLabel;
  final VoidCallback? onCancel;
  final VoidCallback? onApply;

  /// Preferred width, clamped to a narrower parent.
  final double? width;

  bool get _isPm => value.hour >= 12;

  int get _displayHour {
    final hour = value.hour % 12;
    return hour == 0 ? 12 : hour;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    const referenceWidth = 258.0;
    return LayoutBuilder(builder: (context, constraints) {
      final desired = width ?? referenceWidth;
      final resolvedWidth = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return Material(
        color: tokens.colors.surfaceCard,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        child: Container(
          width: resolvedWidth,
          height: resolvedWidth < referenceWidth ? null : 394,
          child: Padding(
            padding: EdgeInsets.all(tokens.dimensions.space16),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: tokens.colors.inputBorderDefault),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: tokens.dimensions.space16),
                  child: Row(children: [
                    titleLeading ??
                        const Icon(Icons.access_time_outlined, size: 24),
                    SizedBox(width: tokens.dimensions.space10),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(title,
                            maxLines: 1,
                            style: tokens.typography.timePickerLabel
                                .copyWith(color: tokens.colors.textPrimary)),
                      ),
                    ),
                  ]),
                ),
              ),
              SizedBox(height: tokens.dimensions.space16),
              _TimeFields(
                displayHour: _displayHour,
                minute: value.minute,
                isPm: _isPm,
                activeField: activeField,
                amLabel: amLabel,
                pmLabel: pmLabel,
                onActiveFieldChanged: onActiveFieldChanged,
                onPeriodChanged: _setPeriod,
              ),
              SizedBox(height: tokens.dimensions.space16),
              Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: _ClockFace(
                    activeField: activeField,
                    selectedHour: _displayHour,
                    selectedMinute: value.minute,
                    onHourSelected: _setHour,
                    onMinuteSelected: _setMinute,
                    hourSemanticLabelBuilder: hourSemanticLabelBuilder,
                    minuteSemanticLabelBuilder: minuteSemanticLabelBuilder,
                  ),
                ),
              ),
              SizedBox(height: tokens.dimensions.space16),
              Align(
                alignment: Alignment.centerRight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 109,
                        child: SldsButton.label(
                          label: cancelLabel,
                          variant: SldsButtonVariant.secondary,
                          size: SldsButtonSize.small,
                          onPressed: onCancel,
                        ),
                      ),
                      SizedBox(width: tokens.dimensions.space8),
                      SizedBox(
                        width: 109,
                        child: SldsButton.label(
                          label: applyLabel,
                          size: SldsButtonSize.small,
                          onPressed: onApply,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ]),
          ),
        ),
      );
    });
  }

  void _setHour(int displayHour) {
    final base = displayHour == 12 ? 0 : displayHour;
    onChanged(TimeOfDay(hour: _isPm ? base + 12 : base, minute: value.minute));
  }

  void _setMinute(int minute) =>
      onChanged(TimeOfDay(hour: value.hour, minute: minute));

  void _setPeriod(bool pm) {
    if (pm == _isPm) return;
    onChanged(TimeOfDay(
      hour: pm ? value.hour + 12 : value.hour - 12,
      minute: value.minute,
    ));
  }
}

class _TimeFields extends StatelessWidget {
  const _TimeFields({
    required this.displayHour,
    required this.minute,
    required this.isPm,
    required this.activeField,
    required this.amLabel,
    required this.pmLabel,
    required this.onActiveFieldChanged,
    required this.onPeriodChanged,
  });

  final int displayHour;
  final int minute;
  final bool isPm;
  final SldsTimePickerField activeField;
  final String amLabel;
  final String pmLabel;
  final ValueChanged<SldsTimePickerField> onActiveFieldChanged;
  final ValueChanged<bool> onPeriodChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final timeFields = Row(mainAxisSize: MainAxisSize.min, children: [
      _TimeField(
        value: displayHour.toString().padLeft(2, '0'),
        width: 44,
        selected: activeField == SldsTimePickerField.hour,
        onPressed: () => onActiveFieldChanged(SldsTimePickerField.hour),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(':', style: tokens.typography.title1),
      ),
      _TimeField(
        value: minute.toString().padLeft(2, '0'),
        width: 49,
        selected: activeField == SldsTimePickerField.minute,
        onPressed: () => onActiveFieldChanged(SldsTimePickerField.minute),
      ),
    ]);
    final periodFields = Row(mainAxisSize: MainAxisSize.min, children: [
      _PeriodLabel(
          label: amLabel,
          selected: !isPm,
          onPressed: () => onPeriodChanged(false)),
      const SizedBox(width: 10),
      _PeriodLabel(
          label: pmLabel,
          selected: isPm,
          onPressed: () => onPeriodChanged(true)),
    ]);
    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth < 220) {
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          timeFields,
          SizedBox(height: tokens.dimensions.space8),
          periodFields,
        ]);
      }
      return Row(children: [
        timeFields,
        const Spacer(),
        periodFields,
      ]);
    });
  }
}

class _TimeField extends StatelessWidget {
  const _TimeField({
    required this.value,
    required this.width,
    required this.selected,
    required this.onPressed,
  });
  final String value;
  final double width;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      selected: selected,
      label: value,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
        child: Container(
          width: width,
          height: 40,
          decoration: BoxDecoration(
            color: selected
                ? tokens.colors.badgePendingBackground
                : tokens.colors.surfaceCard,
            border: selected
                ? null
                : Border.all(color: tokens.colors.inputBorderDefault),
            borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
          ),
          child: Center(
            child: Text(value,
                style: tokens.typography.body2.copyWith(
                  color: selected
                      ? tokens.colors.buttonPrimaryBackground
                      : tokens.colors.textPrimary,
                )),
          ),
        ),
      ),
    );
  }
}

class _PeriodLabel extends StatelessWidget {
  const _PeriodLabel(
      {required this.label, required this.selected, required this.onPressed});
  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onPressed,
        child: Text(label,
            style: tokens.typography.timePickerPeriod.copyWith(
              color: selected
                  ? tokens.colors.buttonPrimaryBackground
                  : tokens.colors.textSecondary,
            )),
      ),
    );
  }
}

class _ClockFace extends StatelessWidget {
  const _ClockFace({
    required this.activeField,
    required this.selectedHour,
    required this.selectedMinute,
    required this.onHourSelected,
    required this.onMinuteSelected,
    required this.hourSemanticLabelBuilder,
    required this.minuteSemanticLabelBuilder,
  });
  final SldsTimePickerField activeField;
  final int selectedHour;
  final int selectedMinute;
  final ValueChanged<int> onHourSelected;
  final ValueChanged<int> onMinuteSelected;
  final String Function(int hour) hourSemanticLabelBuilder;
  final String Function(int minute) minuteSemanticLabelBuilder;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final isHour = activeField == SldsTimePickerField.hour;
    final selectedIndex = isHour ? selectedHour % 12 : selectedMinute ~/ 5;
    return SizedBox.square(
      dimension: 204,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: tokens.colors.surfaceCard,
          shape: BoxShape.circle,
          border: Border.all(color: tokens.colors.inputBorderDefault),
        ),
        child: Stack(children: [
          _ClockHand(index: selectedIndex),
          for (var index = 0; index < 12; index++)
            _ClockValue(
              index: index,
              selected: index == selectedIndex,
              value: isHour ? (index == 0 ? 12 : index) : index * 5,
              label: isHour
                  ? hourSemanticLabelBuilder(index == 0 ? 12 : index)
                  : minuteSemanticLabelBuilder(index * 5),
              onPressed: () => isHour
                  ? onHourSelected(index == 0 ? 12 : index)
                  : onMinuteSelected(index * 5),
            ),
          Center(
              child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                      color: tokens.colors.buttonPrimaryBackground,
                      shape: BoxShape.circle))),
        ]),
      ),
    );
  }
}

class _ClockHand extends StatelessWidget {
  const _ClockHand({required this.index});
  final int index;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    const radius = 64.0;
    final radians = (index * 30 - 90) * math.pi / 180;
    return Center(
      child: Transform.rotate(
        angle: radians + math.pi / 2,
        alignment: Alignment.centerLeft,
        child: Container(
            width: radius,
            height: 2,
            color: tokens.colors.buttonPrimaryBackground),
      ),
    );
  }
}

class _ClockValue extends StatelessWidget {
  const _ClockValue(
      {required this.index,
      required this.value,
      required this.label,
      required this.selected,
      required this.onPressed});
  final int index;
  final int value;
  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    const center = 102.0;
    const radius = 78.0;
    final radians = (index * 30 - 90) * math.pi / 180;
    final left = center + radius * math.cos(radians) - 24;
    final top = center + radius * math.sin(radians) - 24;
    return Positioned(
      left: left,
      top: top,
      child: Semantics(
        container: true,
        excludeSemantics: true,
        button: true,
        selected: selected,
        label: label,
        onTap: onPressed,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: Container(
              // Figma nests a smaller 36px gold indicator inside the 48px
              // tap target rather than filling it.
              width: selected ? 36 : 48,
              height: selected ? 36 : 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected
                    ? tokens.colors.buttonPrimaryBackground
                    : tokens.colors.surfaceCard.withValues(alpha: 0),
                shape: BoxShape.circle,
              ),
              child: Text(value.toString().padLeft(2, '0'),
                  style: tokens.typography.timePickerLabel
                      .copyWith(color: tokens.colors.textPrimary)),
            ),
          ),
        ),
        ),
      ),
    );
  }
}
