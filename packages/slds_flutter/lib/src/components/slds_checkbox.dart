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
    this.focused = false,
    @Deprecated('Use focused or a null onChanged callback instead.') this.state,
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
  State<SldsCheckbox> createState() => _SldsCheckboxState();
}

class _SldsCheckboxState extends State<SldsCheckbox> {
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
    } else if (selected) {
      border = focused ? colors.buttonPrimaryBackground : null;
    } else {
      border = colors.borderDefault;
    }
    final borderWidth = widget.size == SldsCheckboxSize.large
        ? dimensions.emphasizedBorderWidth
        : dimensions.controlBorderWidth;
    // Figma uses a light check/minus glyph on the gold selected surface.
    final markColor = enabled ? colors.surfaceCard : colors.disabledForeground;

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
                boxShadow: focused ? sldsFocusRing(tokens) : null,
              ),
              child: selected
                  ? Center(
                      child: _SldsCheckboxMark(
                        indeterminate: widget.indeterminate,
                        size: widget.size,
                        color: markColor,
                      ),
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

/// Source-shaped Figma check/minus asset for the Checkbox mark slot.
class _SldsCheckboxMark extends StatelessWidget {
  const _SldsCheckboxMark({
    required this.indeterminate,
    required this.size,
    required this.color,
  });

  final bool indeterminate;
  final SldsCheckboxSize size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final dimension = size == SldsCheckboxSize.large ? 18.0 : 12.0;
    return SizedBox.square(
      dimension: dimension,
      child: CustomPaint(
        painter: _SldsCheckboxMarkPainter(
          indeterminate: indeterminate,
          color: color,
        ),
      ),
    );
  }
}

class _SldsCheckboxMarkPainter extends CustomPainter {
  const _SldsCheckboxMarkPainter({
    required this.indeterminate,
    required this.color,
  });

  final bool indeterminate;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 18;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;
    if (indeterminate) {
      paint.strokeWidth = 3 * scale;
      canvas.drawLine(
        Offset(3 * scale, size.height / 2),
        Offset(size.width - 3 * scale, size.height / 2),
        paint,
      );
      return;
    }
    paint.strokeWidth = 2.5 * scale;
    final path = Path()
      ..moveTo(15 * scale, 4.875 * scale)
      ..lineTo(6.75 * scale, 13.125 * scale)
      ..lineTo(3 * scale, 9.375 * scale);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_SldsCheckboxMarkPainter oldDelegate) =>
      oldDelegate.indeterminate != indeterminate || oldDelegate.color != color;
}
