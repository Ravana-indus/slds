import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS text input.
class SldsInput extends StatelessWidget {
  /// Creates an SLDS input.
  const SldsInput({
    super.key,
    required this.label,
    this.controller,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.required = false,
    this.state = SldsComponentState.defaultState,
    this.leading,
    this.trailing,
    this.onChanged,
    this.keyboardType,
    this.semanticLabel,
  });

  /// Field label.
  final String label;

  /// Text controller.
  final TextEditingController? controller;

  /// Placeholder text.
  final String? placeholder;

  /// Helper text.
  final String? helperText;

  /// Error text.
  final String? errorText;

  /// Whether the field is required.
  final bool required;

  /// Forced visual state.
  final SldsComponentState state;

  /// Leading icon.
  final Widget? leading;

  /// Trailing icon.
  final Widget? trailing;

  /// Change callback.
  final ValueChanged<String>? onChanged;

  /// Keyboard type.
  final TextInputType? keyboardType;

  /// Screen reader label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;
    final disabled = sldsStateIsDisabled(state);
    final error = state == SldsComponentState.error;
    final success = state == SldsComponentState.success;
    final focused = state == SldsComponentState.focus;
    final active = state == SldsComponentState.active;
    final hover = state == SldsComponentState.hover;

    final borderColor = disabled
        ? colors.inputBorderDisabled
        : error
            ? colors.inputBorderError
            : success
                ? colors.success
                : focused || active
                    ? colors.inputBorderFocused
                    : colors.inputBorderDefault;
    final borderWidth = disabled
        ? dimensions.inputDisabledBorderWidth
        : error || focused || active
            ? dimensions.emphasizedBorderWidth
            : dimensions.controlBorderWidth;
    final horizontalPadding = state == SldsComponentState.defaultState ||
            state == SldsComponentState.hover ||
            state == SldsComponentState.empty
        ? dimensions.space8
        : dimensions.space12;
    final labelColor = disabled ? colors.disabledForeground : colors.inputLabel;
    final supportText = error ? errorText : helperText;
    final supportColor = disabled
        ? colors.disabledForeground
        : error
            ? colors.error
            : success
                ? colors.success
                : colors.inputHelper;

    return Semantics(
      textField: true,
      enabled: !disabled,
      label: semanticLabel ?? label,
      child: SizedBox(
        width: dimensions.inputWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SldsFieldLabel(
              label: label,
              required: required,
              color: labelColor,
              requiredColor: disabled
                  ? colors.disabledForeground
                  : colors.inputBorderError,
            ),
            SizedBox(height: dimensions.space4),
            AnimatedContainer(
              duration: tokens.motion.fast,
              height: dimensions.inputHeight,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              decoration: BoxDecoration(
                color: hover ? colors.surfaceHover : colors.surfaceCard,
                border: Border.all(color: borderColor, width: borderWidth),
                borderRadius: BorderRadius.circular(dimensions.radius2xl),
                boxShadow: focused ? sldsFocusRing(tokens) : null,
              ),
              child: Row(
                children: [
                  if (leading != null) ...[
                    SizedBox.square(
                      dimension: dimensions.iconButtonMedium,
                      child: Center(
                        child: IconTheme.merge(
                          data: IconThemeData(
                            color: colors.textSecondary,
                            size: dimensions.iconSizeMedium,
                          ),
                          child: leading!,
                        ),
                      ),
                    ),
                  ],
                  Expanded(
                    child: TextField(
                      controller: controller,
                      enabled: !disabled,
                      keyboardType: keyboardType,
                      onChanged: onChanged,
                      style: tokens.typography.body1.copyWith(
                        color: disabled
                            ? colors.disabledForeground
                            : colors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        constraints: BoxConstraints(
                          minHeight: dimensions.tapTargetMin,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: dimensions.space8,
                        ),
                        hintText: placeholder,
                        hintStyle: tokens.typography.body1.copyWith(
                          color: colors.inputPlaceholder,
                        ),
                      ),
                    ),
                  ),
                  if (trailing != null) ...[
                    SizedBox.square(
                      dimension: dimensions.iconButtonMedium,
                      child: Center(
                        child: IconTheme.merge(
                          data: IconThemeData(
                            color: colors.textSecondary,
                            size: dimensions.iconSizeMedium,
                          ),
                          child: trailing!,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (supportText != null) ...[
              SizedBox(height: dimensions.space6),
              Text(
                supportText,
                locale: Localizations.maybeLocaleOf(context),
                style: tokens.typography.caption1.copyWith(color: supportColor),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SldsFieldLabel extends StatelessWidget {
  const _SldsFieldLabel({
    required this.label,
    required this.required,
    required this.color,
    required this.requiredColor,
  });

  final String label;
  final bool required;
  final Color color;
  final Color requiredColor;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            label,
            locale: Localizations.maybeLocaleOf(context),
            style: tokens.typography.body1.copyWith(color: color),
          ),
        ),
        if (required)
          Text(
            '*',
            style: tokens.typography.body1.copyWith(color: requiredColor),
          ),
      ],
    );
  }
}
