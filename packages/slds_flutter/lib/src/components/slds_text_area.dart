import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS text area.
class SldsTextArea extends StatelessWidget {
  /// Creates an SLDS text area.
  const SldsTextArea({
    super.key,
    required this.label,
    this.controller,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.required = false,
    this.maxLength,
    this.state = SldsComponentState.defaultState,
    this.onChanged,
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

  /// Max character count.
  final int? maxLength;

  /// Forced visual state.
  final SldsComponentState state;

  /// Change callback.
  final ValueChanged<String>? onChanged;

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
    final borderWidth = disabled || error || focused || active
        ? dimensions.emphasizedBorderWidth
        : dimensions.controlBorderWidth;
    final supportText = error ? errorText : helperText;
    final characterCount = controller?.text.characters.length ?? 0;
    final supportColor = disabled
        ? colors.disabledForeground
        : error
            ? colors.error
            : success
                ? colors.success
                : colors.inputHelper;

    return SizedBox(
      width: dimensions.inputWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  label,
                  locale: Localizations.maybeLocaleOf(context),
                  style: tokens.typography.body1.copyWith(
                    color: disabled
                        ? colors.disabledForeground
                        : colors.inputLabel,
                  ),
                ),
              ),
              if (required)
                Text(
                  '*',
                  style: tokens.typography.body1.copyWith(
                    color: disabled
                        ? colors.disabledForeground
                        : colors.inputBorderError,
                  ),
                ),
            ],
          ),
          SizedBox(height: dimensions.space4),
          AnimatedContainer(
            duration: tokens.motion.fast,
            height: dimensions.textAreaHeight,
            padding: EdgeInsets.all(dimensions.space8),
            decoration: BoxDecoration(
              color: hover ? colors.surfaceHover : colors.surfaceCard,
              border: Border.all(color: borderColor, width: borderWidth),
              borderRadius: BorderRadius.circular(dimensions.radius2xl),
              boxShadow: focused ? sldsFocusRing(tokens) : null,
            ),
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: dimensions.space4,
                    ),
                    child: TextField(
                      controller: controller,
                      enabled: !disabled,
                      onChanged: onChanged,
                      maxLines: null,
                      expands: true,
                      style: tokens.typography.body1.copyWith(
                        color: disabled
                            ? colors.disabledForeground
                            : colors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        isCollapsed: true,
                        hintText: placeholder,
                        hintStyle: tokens.typography.body1.copyWith(
                          color: colors.inputPlaceholder,
                        ),
                      ),
                    ),
                  ),
                ),
                if (maxLength != null)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      '$characterCount/$maxLength',
                      style: tokens.typography.caption1.copyWith(
                        color: disabled
                            ? colors.disabledForeground
                            : colors.inputHelper,
                      ),
                    ),
                  ),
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
    );
  }
}
