import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS toggle switch.
class SldsToggle extends StatefulWidget {
  /// Creates an SLDS toggle.
  const SldsToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.focused = false,
    @Deprecated('Use focused or a null onChanged callback instead.') this.state,
    this.semanticLabel,
  });

  /// Toggle value.
  final bool value;

  /// Change callback.
  final ValueChanged<bool>? onChanged;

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
  State<SldsToggle> createState() => _SldsToggleState();
}

class _SldsToggleState extends State<SldsToggle> {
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
    final Color trackColor;
    if (!enabled) {
      trackColor = colors.disabledBackground;
    } else if (widget.value) {
      trackColor = colors.buttonPrimaryBackground;
    } else {
      trackColor = colors.disabledBackground;
    }
    final thumbColor =
        enabled ? colors.surfacePage : colors.disabledForeground;

    return Semantics(
      toggled: widget.value,
      enabled: enabled,
      label: widget.semanticLabel,
      onTap: enabled ? () => widget.onChanged?.call(!widget.value) : null,
      child: FocusableActionDetector(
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
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: dimensions.tapTargetMin,
              minHeight: dimensions.tapTargetMin,
            ),
            child: Center(
              widthFactor: dimensions.controlBorderWidth,
              heightFactor: dimensions.controlBorderWidth,
              child: AnimatedContainer(
                duration: tokens.motion.fast,
                width: dimensions.toggleWidth,
                height: dimensions.toggleHeight,
                padding: EdgeInsets.symmetric(horizontal: dimensions.space4),
                decoration: BoxDecoration(
                  color: trackColor,
                  borderRadius: BorderRadius.circular(dimensions.radiusFull),
                  boxShadow: focused ? sldsFocusRing(tokens) : null,
                ),
                alignment:
                    widget.value ? Alignment.centerRight : Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: tokens.motion.fast,
                  width: dimensions.toggleThumb,
                  height: dimensions.toggleThumb,
                  decoration: BoxDecoration(
                    color: thumbColor,
                    shape: BoxShape.circle,
                    // Figma's disabled thumb has no elevation shadow.
                    boxShadow: enabled
                        ? [
                            BoxShadow(
                              color: colors.shadowColor.withAlpha(
                                dimensions.elevationAlpha,
                              ),
                              blurRadius: dimensions.elevationBlur,
                              offset: Offset(
                                dimensions.space0,
                                dimensions.elevationOffsetY,
                              ),
                              spreadRadius: dimensions.elevationSpread,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
