import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// SLDS checkbox size.
enum SldsCheckboxSize {
  /// 16px.
  defaultSize,

  /// 24px.
  large,
}

/// Figma-backed SLDS checkbox.
class SldsCheckbox extends StatefulWidget {
  /// Creates an SLDS checkbox.
  const SldsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.indeterminate = false,
    this.size = SldsCheckboxSize.large,
    this.state,
    this.semanticLabel,
  });

  /// Checked value.
  final bool value;

  /// Change callback.
  final ValueChanged<bool>? onChanged;

  /// Optional label.
  final String? label;

  /// Indeterminate visual state.
  final bool indeterminate;

  /// Visual size.
  final SldsCheckboxSize size;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Screen reader label.
  final String? semanticLabel;

  @override
  State<SldsCheckbox> createState() => _SldsCheckboxState();
}

class _SldsCheckboxState extends State<SldsCheckbox> {
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    final colors = tokens.colors;
    final state = widget.state ??
        (_focused ? SldsComponentState.focus : SldsComponentState.defaultState);
    final enabled = widget.onChanged != null && !sldsStateIsDisabled(state);
    final size = widget.size == SldsCheckboxSize.large
        ? dimensions.checkboxLarge
        : dimensions.checkboxDefault;
    final radius = widget.size == SldsCheckboxSize.large
        ? dimensions.radiusMd + dimensions.space4 / 2
        : dimensions.radiusMd;
    final selected = widget.value || widget.indeterminate;
    final fill = !enabled
        ? colors.disabledBackground
        : selected
            ? colors.buttonPrimaryBackground
            : colors.surfacePrimary;
    final Color? border;
    if (!enabled) {
      border = colors.disabledForeground;
    } else if (state == SldsComponentState.error) {
      border = colors.error;
    } else if (state == SldsComponentState.success) {
      border = colors.success;
    } else if (selected) {
      border = state == SldsComponentState.focus
          ? colors.buttonPrimaryBackground
          : null;
    } else {
      border = colors.borderDefault;
    }
    final borderWidth = widget.size == SldsCheckboxSize.large
        ? dimensions.emphasizedBorderWidth
        : dimensions.controlBorderWidth;
    final markColor =
        enabled ? colors.buttonPrimaryLabel : colors.disabledForeground;

    final control = FocusableActionDetector(
      enabled: enabled,
      includeFocusSemantics: false,
      mouseCursor:
          enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onShowFocusHighlight: (value) => setState(() => _focused = value),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            if (enabled) {
              widget.onChanged?.call(!widget.value);
            }
            return null;
          },
        ),
      },
      child: GestureDetector(
        excludeFromSemantics: true,
        onTap: enabled ? () => widget.onChanged?.call(!widget.value) : null,
        child: SizedBox.square(
          dimension: dimensions.tapTargetMin,
          child: Center(
            child: AnimatedContainer(
              duration: tokens.motion.fast,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: fill,
                border: border == null
                    ? null
                    : Border.all(color: border, width: borderWidth),
                borderRadius: BorderRadius.circular(radius),
                boxShadow: state == SldsComponentState.focus
                    ? sldsFocusRing(tokens)
                    : null,
              ),
              child: selected
                  ? Icon(
                      widget.indeterminate ? Icons.remove : Icons.check,
                      size: size - dimensions.space8,
                      color: markColor,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );

    return Semantics(
      checked: widget.value,
      enabled: enabled,
      label: widget.semanticLabel ?? widget.label,
      onTap: enabled ? () => widget.onChanged?.call(!widget.value) : null,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: dimensions.tapTargetMin),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            control,
            if (widget.label != null) ...[
              Flexible(
                child: ExcludeSemantics(
                  child: Text(
                    widget.label!,
                    locale: Localizations.maybeLocaleOf(context),
                    style: tokens.typography.body1.copyWith(
                      color: enabled
                          ? colors.textPrimary
                          : colors.disabledForeground,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
