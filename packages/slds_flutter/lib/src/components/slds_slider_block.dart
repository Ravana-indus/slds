import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Slider Blocks states from node `1110:1264`.
enum SldsSliderBlockState { defaultState, hover, pressed, focused, disabled }

/// A 16dp slider thumb primitive with Figma hover, press, focus, and disabled states.
class SldsSliderBlock extends StatefulWidget {
  /// Creates an SLDS Slider Block.
  const SldsSliderBlock({
    super.key,
    this.onPressed,
    this.visualState,
    this.semanticLabel,
  });

  /// Invoked for pointer, Enter, or Space activation when enabled.
  final VoidCallback? onPressed;

  /// Forced Figma state for catalog and visual regression use.
  final SldsSliderBlockState? visualState;

  /// Optional accessible name.
  final String? semanticLabel;

  @override
  State<SldsSliderBlock> createState() => _SldsSliderBlockState();
}

class _SldsSliderBlockState extends State<SldsSliderBlock> {
  var _hovered = false;
  var _focused = false;
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final enabled = widget.onPressed != null &&
        widget.visualState != SldsSliderBlockState.disabled;
    final state = widget.visualState ??
        (!enabled
            ? SldsSliderBlockState.disabled
            : _pressed
                ? SldsSliderBlockState.pressed
                : _focused
                    ? SldsSliderBlockState.focused
                    : _hovered
                        ? SldsSliderBlockState.hover
                        : SldsSliderBlockState.defaultState);
    final color = switch (state) {
      SldsSliderBlockState.disabled => tokens.colors.disabledForeground,
      SldsSliderBlockState.hover => tokens.colors.buttonPrimaryHover,
      SldsSliderBlockState.pressed => tokens.colors.buttonPrimaryPressed,
      _ => tokens.colors.buttonPrimaryBackground,
    };
    return Semantics(
      button: enabled,
      enabled: enabled,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: enabled,
        onShowHoverHighlight: (value) => setState(() => _hovered = value),
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) {
            widget.onPressed?.call();
            return null;
          }),
        },
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
          onTap: enabled ? widget.onPressed : null,
          child: SizedBox.square(
            dimension: 16,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                if (state == SldsSliderBlockState.focused)
                  Positioned(
                    left: -2,
                    top: -2,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: tokens.colors.buttonPrimaryBackground,
                          width: tokens.dimensions.emphasizedBorderWidth,
                        ),
                      ),
                    ),
                  ),
                Container(
                  width: 16,
                  height: 16,
                  decoration:
                      BoxDecoration(color: color, shape: BoxShape.circle),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
