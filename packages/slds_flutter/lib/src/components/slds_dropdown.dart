import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Item model for [SldsDropdown].
class SldsDropdownItem<T> {
  /// Creates a dropdown item.
  const SldsDropdownItem({required this.value, required this.label});

  /// Item value.
  final T value;

  /// Item label.
  final String label;
}

/// Figma-backed SLDS dropdown.
class SldsDropdown<T> extends StatefulWidget {
  /// Creates an SLDS dropdown.
  const SldsDropdown({
    super.key,
    required this.label,
    required this.items,
    this.value,
    this.onChanged,
    this.placeholder,
    this.searchPlaceholder = 'Search',
    this.helperText,
    this.required = false,
    this.state,
  });

  /// Field label.
  final String label;

  /// Items.
  final List<SldsDropdownItem<T>> items;

  /// Selected value.
  final T? value;

  /// Change callback.
  final ValueChanged<T?>? onChanged;

  /// Placeholder text.
  final String? placeholder;

  /// Search field placeholder shown in the open menu.
  final String searchPlaceholder;

  /// Helper text.
  final String? helperText;

  /// Whether required.
  final bool required;

  /// Optional forced state.
  final SldsComponentState? state;

  @override
  State<SldsDropdown<T>> createState() => _SldsDropdownState<T>();
}

class _SldsDropdownState<T> extends State<SldsDropdown<T>> {
  var _open = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;
    final selected = _selectedLabel();
    final state = widget.state ??
        (_focused
            ? SldsComponentState.focus
            : _open
                ? SldsComponentState.active
                : SldsComponentState.defaultState);
    final enabled = widget.onChanged != null && !sldsStateIsDisabled(state);
    final borderColor = !enabled
        ? colors.inputBorderDisabled
        : state == SldsComponentState.error
            ? colors.error
            : state == SldsComponentState.success
                ? colors.success
                : state == SldsComponentState.focus ||
                        state == SldsComponentState.active
                    ? colors.inputBorderFocused
                    : colors.inputBorderDefault;
    final background = state == SldsComponentState.hover
        ? colors.surfaceHover
        : colors.surfacePage;

    return SizedBox(
      width: dimensions.inputWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  widget.label,
                  locale: Localizations.maybeLocaleOf(context),
                  style: tokens.typography.body1.copyWith(
                    color:
                        enabled ? colors.inputLabel : colors.disabledForeground,
                  ),
                ),
              ),
              if (widget.required)
                Text(
                  '*',
                  style: tokens.typography.body1.copyWith(color: colors.error),
                ),
            ],
          ),
          SizedBox(height: dimensions.space4),
          FocusableActionDetector(
            enabled: enabled,
            onShowFocusHighlight: (value) => setState(() => _focused = value),
            actions: {
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (_) {
                  if (enabled) {
                    setState(() => _open = !_open);
                  }
                  return null;
                },
              ),
            },
            child: GestureDetector(
              onTap: enabled ? () => setState(() => _open = !_open) : null,
              child: AnimatedContainer(
                duration: tokens.motion.fast,
                height: dimensions.inputHeight,
                padding: EdgeInsets.symmetric(horizontal: dimensions.space8),
                decoration: BoxDecoration(
                  color: background,
                  border: Border.all(color: borderColor),
                  borderRadius: BorderRadius.circular(dimensions.radius2xl),
                  boxShadow: state == SldsComponentState.focus
                      ? sldsFocusRing(tokens)
                      : null,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: dimensions.space8,
                        ),
                        child: Text(
                          selected ?? widget.placeholder ?? '',
                          locale: Localizations.maybeLocaleOf(context),
                          style: tokens.typography.body1.copyWith(
                            color: selected == null
                                ? colors.inputPlaceholder
                                : colors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox.square(
                      dimension: dimensions.iconButtonMedium,
                      child: Center(
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          color: colors.textPrimary,
                          size: dimensions.iconSizeMedium,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_open)
            Container(
              width: dimensions.dropdownMenuWidth,
              margin: EdgeInsets.only(top: dimensions.space6),
              padding: EdgeInsets.symmetric(vertical: dimensions.space8),
              decoration: BoxDecoration(
                color: colors.surfacePage,
                border: Border.all(color: colors.borderDecorative),
                borderRadius: BorderRadius.circular(dimensions.radius3xl),
                boxShadow: [
                  BoxShadow(
                    color: colors.textPrimary.withAlpha(
                      dimensions.elevationAlpha,
                    ),
                    blurRadius: dimensions.elevationBlur,
                    offset: Offset(
                      dimensions.space0,
                      dimensions.elevationOffsetY,
                    ),
                    spreadRadius: dimensions.elevationSpread,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: dimensions.space8),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: dimensions.space12,
                        vertical: dimensions.space12,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surfacePage,
                        border: Border.all(
                          color: colors.borderDecorative,
                          width: dimensions.emphasizedBorderWidth,
                        ),
                        borderRadius: BorderRadius.circular(
                          dimensions.radius2xl,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search,
                            size: dimensions.iconSizeMedium,
                            color: colors.textSecondary,
                          ),
                          SizedBox(width: dimensions.space8),
                          Text(
                            widget.searchPlaceholder,
                            style: tokens.typography.body1.copyWith(
                              color: colors.inputPlaceholder,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: dimensions.space4),
                  for (final item in widget.items)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: dimensions.space8,
                      ),
                      child: GestureDetector(
                        onTap: enabled
                            ? () {
                                widget.onChanged?.call(item.value);
                                setState(() => _open = false);
                              }
                            : null,
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: dimensions.space12,
                            vertical: dimensions.space8,
                          ),
                          decoration: BoxDecoration(
                            color: item.value == widget.value
                                ? colors.surfaceHover
                                : colors.surfacePage,
                            borderRadius: BorderRadius.circular(
                              dimensions.radiusXl,
                            ),
                          ),
                          child: Text(
                            item.label,
                            locale: Localizations.maybeLocaleOf(context),
                            style: tokens.typography.body2.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          if (widget.helperText != null) ...[
            SizedBox(height: dimensions.space6),
            Text(
              widget.helperText!,
              locale: Localizations.maybeLocaleOf(context),
              style: tokens.typography.caption1.copyWith(
                color: colors.inputHelper,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String? _selectedLabel() {
    for (final item in widget.items) {
      if (item.value == widget.value) {
        return item.label;
      }
    }
    return null;
  }
}
