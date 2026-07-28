import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// SLDS radio size.
enum SldsRadioSize {
  /// 16px.
  defaultSize,

  /// 20px.
  large,
}

/// Figma-backed SLDS radio.
class SldsRadio<T> extends StatefulWidget {
  /// Creates an SLDS radio.
  const SldsRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
    this.size = SldsRadioSize.defaultSize,
    this.focused = false,
    @Deprecated('Use focused or a null onChanged callback instead.') this.state,
    this.semanticLabel,
  });

  /// This radio value.
  final T value;

  /// Current group value.
  final T? groupValue;

  /// Change callback.
  final ValueChanged<T?>? onChanged;

  /// Optional label.
  final String? label;

  /// Visual size.
  final SldsRadioSize size;

  /// Forces the Figma focus treatment for catalog and visual-test renders.
  ///
  /// Runtime keyboard focus is also reflected automatically.
  final bool focused;

  /// Legacy Alpha compatibility state. Do not use this in new code.
  @Deprecated('Use focused or a null onChanged callback instead.')
  final SldsComponentState? state;

  /// Screen reader label.
  final String? semanticLabel;

  @override
  State<SldsRadio<T>> createState() => _SldsRadioState<T>();
}

class _SldsRadioState<T> extends State<SldsRadio<T>> {
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    final colors = tokens.colors;
    final legacyDisabled = widget.state == SldsComponentState.disabled;
    final focused =
        widget.focused || _focused || widget.state == SldsComponentState.focus;
    final enabled = widget.onChanged != null && !legacyDisabled;
    final selected = widget.value == widget.groupValue;
    final size = widget.size == SldsRadioSize.large
        ? dimensions.radioLarge
        : dimensions.radioDefault;
    final dotSize = widget.size == SldsRadioSize.large ? 8.0 : 6.0;
    final fill = !enabled
        ? colors.disabledBackground
        : selected || focused
            ? colors.surfacePage
            : colors.surfaceHover;
    final Color border;
    if (!enabled) {
      border = colors.disabledForeground;
    } else if (selected) {
      border = colors.inputBorderFocused;
    } else {
      border = colors.inputBorderDefault;
    }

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
              widget.onChanged?.call(widget.value);
            }
            return null;
          },
        ),
      },
      child: GestureDetector(
        excludeFromSemantics: true,
        onTap: enabled ? () => widget.onChanged?.call(widget.value) : null,
        child: SizedBox.square(
          dimension: dimensions.tapTargetMin,
          child: Center(
            child: AnimatedContainer(
              duration: tokens.motion.fast,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: fill,
                shape: BoxShape.circle,
                border: Border.all(
                  color: border,
                  width: dimensions.controlBorderWidth,
                ),
                boxShadow: focused ? sldsFocusRing(tokens) : null,
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: dotSize,
                        height: dotSize,
                        decoration: BoxDecoration(
                          color: enabled
                              ? colors.inputBorderFocused
                              : colors.disabledForeground,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      enabled: enabled,
      label: widget.semanticLabel ?? widget.label,
      onTap: enabled ? () => widget.onChanged?.call(widget.value) : null,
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
