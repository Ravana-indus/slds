import 'dart:math' show cos, sin;

import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';
import 'slds_button.dart';
import 'slds_focus.dart';

/// Figma-backed icon-only action from component set `217:9203`.
class SldsIconButton extends StatefulWidget {
  /// Creates an Icon Button. [semanticLabel] is required because no text is visible.
  const SldsIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    this.onPressed,
    this.variant = SldsButtonVariant.primary,
    this.size = SldsButtonSize.medium,
    this.visualState,
  });

  /// Visible icon. Exclude its semantics when [semanticLabel] is sufficient.
  final Widget icon;

  /// Accessible action name.
  final String semanticLabel;

  /// Pointer, Enter, and Space activation callback.
  final VoidCallback? onPressed;

  /// Figma `type` property.
  final SldsButtonVariant variant;

  /// Figma `size` property.
  final SldsButtonSize size;

  /// Figma `state` property for catalog and visual testing.
  final SldsButtonState? visualState;

  @override
  State<SldsIconButton> createState() => _SldsIconButtonState();
}

class _SldsIconButtonState extends State<SldsIconButton> {
  var _hovered = false;
  var _focused = false;
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final requested = widget.visualState ?? _interactiveState;
    final enabled = widget.onPressed != null &&
        requested != SldsButtonState.disabled &&
        requested != SldsButtonState.loading;
    final state = requested == SldsButtonState.loading
        ? requested
        : enabled
            ? requested
            : SldsButtonState.disabled;
    final style = _style(tokens, widget.variant, state);
    final dimension = _dimension(tokens, widget.size);
    final iconSize = _iconSize(tokens, widget.size);
    final radius = widget.size == SldsButtonSize.extraLarge
        ? tokens.dimensions.radius2xl
        : tokens.dimensions.radiusXl;

    return Semantics(
      button: true,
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
          })
        },
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
          onTap: enabled ? widget.onPressed : null,
          child: AnimatedContainer(
            duration: tokens.motion.fast,
            width: dimension,
            height: dimension,
            decoration: BoxDecoration(
              color: style.background,
              border: Border.all(color: style.border, width: style.borderWidth),
              borderRadius: BorderRadius.circular(radius),
              boxShadow: state == SldsButtonState.focus
                  ? _focusRing(tokens, widget.variant)
                  : null,
            ),
            child: Center(
              child: state == SldsButtonState.loading
                  ? SizedBox.square(
                      dimension: iconSize,
                      child: _IconButtonSpinner(color: style.foreground),
                    )
                  : IconTheme.merge(
                      data: IconThemeData(
                        color: style.foreground,
                        size: iconSize,
                      ),
                      child: SizedBox.square(
                        dimension: iconSize,
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: widget.icon,
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  SldsButtonState get _interactiveState => _pressed
      ? SldsButtonState.pressed
      : _focused
          ? SldsButtonState.focus
          : _hovered
              ? SldsButtonState.hover
              : SldsButtonState.defaultState;
  double _dimension(SldsTokenSet tokens, SldsButtonSize size) => switch (size) {
        SldsButtonSize.small => tokens.dimensions.buttonHeightSmall,
        SldsButtonSize.medium => tokens.dimensions.buttonHeightMedium,
        SldsButtonSize.large => tokens.dimensions.buttonHeightLarge,
        SldsButtonSize.extraLarge => tokens.dimensions.buttonHeightExtraLarge
      };
  double _iconSize(SldsTokenSet tokens, SldsButtonSize size) => switch (size) {
        SldsButtonSize.small => tokens.dimensions.space16,
        SldsButtonSize.medium => tokens.dimensions.space20,
        SldsButtonSize.large ||
        SldsButtonSize.extraLarge =>
          tokens.dimensions.space24,
      };
}

/// The destructive Figma variant uses a red focus treatment; every other
/// variant uses the shared gold SLDS focus treatment.
List<BoxShadow> _focusRing(SldsTokenSet tokens, SldsButtonVariant variant) {
  if (variant != SldsButtonVariant.destructive) return sldsFocusRing(tokens);
  return [
    BoxShadow(
      color: tokens.colors.buttonDestructiveHover,
      spreadRadius: tokens.dimensions.focusRingSpread,
      blurRadius: tokens.dimensions.space0,
    ),
    BoxShadow(
      color: tokens.colors.buttonDestructiveHover.withAlpha(
        tokens.dimensions.transparentAlpha,
      ),
      blurRadius: tokens.dimensions.space6,
    ),
  ];
}

class _IconButtonStyle {
  const _IconButtonStyle(
      this.background, this.foreground, this.border, this.borderWidth);
  final Color background;
  final Color foreground;
  final Color border;
  final double borderWidth;
}

/// The Figma 24px outline Plus asset used by the default Icon Button variant.
class SldsIconButtonPlusIcon extends StatelessWidget {
  /// Creates the source-shaped Plus vector.
  const SldsIconButtonPlusIcon({super.key});

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size.square(24),
        painter: _SldsIconButtonPlusPainter(
          IconTheme.of(context).color ?? Colors.black,
        ),
      );
}

class _SldsIconButtonPlusPainter extends CustomPainter {
  const _SldsIconButtonPlusPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 24;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 * scale
      ..strokeCap = StrokeCap.round;
    final center = size.center(Offset.zero);
    final extent = 9 * scale;
    canvas
      ..drawLine(
        Offset(center.dx - extent, center.dy),
        Offset(center.dx + extent, center.dy),
        paint,
      )
      ..drawLine(
        Offset(center.dx, center.dy - extent),
        Offset(center.dx, center.dy + extent),
        paint,
      );
  }

  @override
  bool shouldRepaint(_SldsIconButtonPlusPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// The eight-tick loading glyph used by the Figma Icon Button component set.
class _IconButtonSpinner extends StatelessWidget {
  const _IconButtonSpinner({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: _IconButtonSpinnerPainter(color),
      );
}

class _IconButtonSpinnerPainter extends CustomPainter {
  const _IconButtonSpinnerPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * .34;
    final dotRadius = size.shortestSide * .07;
    for (var index = 0; index < 8; index++) {
      final angle = (index / 8) * 2 * 3.141592653589793;
      final opacity = .2 + ((index + 1) / 8) * .8;
      canvas.drawCircle(
        Offset(
          center.dx + radius * cos(angle),
          center.dy + radius * sin(angle),
        ),
        dotRadius,
        Paint()..color = color.withAlpha((opacity * 255).round()),
      );
    }
  }

  @override
  bool shouldRepaint(_IconButtonSpinnerPainter oldDelegate) =>
      oldDelegate.color != color;
}

_IconButtonStyle _style(
    SldsTokenSet tokens, SldsButtonVariant variant, SldsButtonState state) {
  final c = tokens.colors;
  final width = tokens.dimensions.controlBorderWidth;
  if (state == SldsButtonState.disabled) {
    return _IconButtonStyle(c.disabledBackground, c.disabledForeground,
        c.disabledBackground, width);
  }
  final hover = state == SldsButtonState.hover;
  final pressed = state == SldsButtonState.pressed;
  switch (variant) {
    case SldsButtonVariant.primary:
      return _IconButtonStyle(
          pressed
              ? c.buttonPrimaryPressed
              : hover
                  ? c.buttonPrimaryHover
                  : c.buttonPrimaryBackground,
          c.buttonPrimaryLabel,
          c.buttonPrimaryBackground,
          width);
    case SldsButtonVariant.secondary:
      return _IconButtonStyle(
          pressed
              ? c.buttonSecondaryPressed
              : hover
                  ? c.buttonSecondaryHover
                  : c.buttonSecondaryBackground,
          c.buttonSecondaryLabel,
          c.buttonSecondaryBorder,
          width);
    case SldsButtonVariant.ghost:
      return _IconButtonStyle(
          pressed
              ? c.buttonGhostPressed
              : hover
                  ? c.buttonGhostHover
                  : c.surfacePage.withAlpha(tokens.dimensions.transparentAlpha),
          c.buttonGhostLabel,
          c.surfacePage.withAlpha(tokens.dimensions.transparentAlpha),
          width);
    case SldsButtonVariant.destructive:
      return _IconButtonStyle(
          pressed
              ? c.buttonDestructivePressed
              : hover
                  ? c.buttonDestructiveHover
                  : c.buttonDestructiveBackground,
          c.buttonDestructiveLabel,
          c.buttonDestructiveBackground,
          width);
  }
}
