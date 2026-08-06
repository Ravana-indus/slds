import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// SLDS button variants from Figma component set `213:1969`.
enum SldsButtonVariant { primary, secondary, ghost, destructive }

/// SLDS button sizes from Figma component set `213:1969`.
enum SldsButtonSize { small, medium, large, extraLarge }

/// Visual states explicitly supported by the Figma Button component set.
///
/// This is intentionally separate from the generic component-state model: a
/// Button does not expose success, error, or empty visual variants.
enum SldsButtonState { defaultState, hover, focus, pressed, disabled, loading }

/// Direction of the caret used by the Figma Button icon slots.
enum SldsButtonCaretDirection { leading, trailing }

/// Figma-compatible 24px caret asset for Button leading/trailing slots.
///
/// The design source uses a filled vector rather than a Material icon glyph,
/// so catalog examples should use this widget when they need the source caret.
class SldsButtonCaretIcon extends StatelessWidget {
  /// Creates a Figma Button caret.
  const SldsButtonCaretIcon({super.key, required this.direction});

  /// Whether the caret points into or out of the label.
  final SldsButtonCaretDirection direction;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size.square(24),
        painter: _SldsButtonCaretPainter(
          color: IconTheme.of(context).color ?? Colors.black,
          direction: direction,
        ),
      );
}

class _SldsButtonCaretPainter extends CustomPainter {
  const _SldsButtonCaretPainter({required this.color, required this.direction});
  final Color color;
  final SldsButtonCaretDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    if (direction == SldsButtonCaretDirection.leading) {
      path
        ..moveTo(15, 3.75)
        ..lineTo(6.75, 12)
        ..lineTo(15, 20.25);
    } else {
      path
        ..moveTo(9, 3.75)
        ..lineTo(17.25, 12)
        ..lineTo(9, 20.25);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.square
        ..strokeJoin = StrokeJoin.miter,
    );
  }

  @override
  bool shouldRepaint(_SldsButtonCaretPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.direction != direction;
}

/// An accessible, Figma-backed SLDS Button.
///
/// Prefer [SldsButton.label] when the content is text. [child] remains
/// available while Alpha callers migrate to the direct [label] contract.
class SldsButton extends StatefulWidget {
  /// Creates a Button with either [label] or [child].
  const SldsButton({
    super.key,
    this.label,
    this.child,
    this.onPressed,
    this.variant = SldsButtonVariant.primary,
    this.size = SldsButtonSize.medium,
    this.visualState,
    @Deprecated('Use visualState: SldsButtonState instead.') this.state,
    this.leading,
    this.trailing,
    this.semanticLabel,
  }) : assert(label != null || child != null, 'Provide a label or child.');

  /// Creates a Button using the Figma `buttonLabel` property directly.
  const SldsButton.label({
    Key? key,
    required String label,
    VoidCallback? onPressed,
    SldsButtonVariant variant = SldsButtonVariant.primary,
    SldsButtonSize size = SldsButtonSize.medium,
    SldsButtonState? visualState,
    Widget? leading,
    Widget? trailing,
    String? semanticLabel,
  }) : this(
          key: key,
          label: label,
          onPressed: onPressed,
          variant: variant,
          size: size,
          visualState: visualState,
          leading: leading,
          trailing: trailing,
          semanticLabel: semanticLabel,
        );

  /// Figma `buttonLabel` content.
  final String? label;

  /// Legacy rich content escape hatch. New usage should use [label].
  final Widget? child;

  /// Called for pointer, Enter, and Space activation.
  final VoidCallback? onPressed;

  /// Figma `type` property.
  final SldsButtonVariant variant;

  /// Figma `size` property.
  final SldsButtonSize size;

  /// Figma `state` property for documentation and visual tests.
  final SldsButtonState? visualState;

  /// Legacy generic state accepted only for Alpha migration compatibility.
  final SldsComponentState? state;

  /// Figma `leadingIcon` property.
  final Widget? leading;

  /// Figma `trailingIcon` property.
  final Widget? trailing;

  /// Overrides the accessible name. Defaults to [label] or child semantics.
  final String? semanticLabel;

  @override
  State<SldsButton> createState() => _SldsButtonState();
}

class _SldsButtonState extends State<SldsButton> {
  var _hovered = false;
  var _focused = false;
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final visualState = widget.visualState ?? _legacyState ?? _interactiveState;
    final enabled = widget.onPressed != null &&
        visualState != SldsButtonState.disabled &&
        visualState != SldsButtonState.loading;
    final renderedState = visualState == SldsButtonState.loading
        ? SldsButtonState.loading
        : enabled
            ? visualState
            : SldsButtonState.disabled;
    final style = _SldsButtonVisualStyle.resolve(
      tokens: tokens,
      variant: widget.variant,
      state: renderedState,
    );
    final height = _height(tokens, widget.size);
    final radius = widget.size == SldsButtonSize.extraLarge
        ? tokens.dimensions.radius2xl
        : tokens.dimensions.radiusXl;
    final horizontalPadding = widget.size == SldsButtonSize.large ||
            widget.size == SldsButtonSize.extraLarge
        ? tokens.dimensions.space16
        : tokens.dimensions.space8;
    final gap = widget.size == SldsButtonSize.extraLarge
        ? tokens.dimensions.space4
        : tokens.dimensions.space0;
    final textStyle = _textStyle(tokens, widget.size);

    final content = widget.child ??
        Text(
          widget.label!,
          style: textStyle.copyWith(color: style.foreground),
          // A button label is a single line that may be ellipsised; wrapping
          // it would reflow the surrounding layout rather than the button.
          // Height still grows with the text scale via the container's
          // minimum, so larger accessibility sizes are not clipped.
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
        );
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.semanticLabel ?? widget.label,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor:
            enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (value) => setState(() => _hovered = value),
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              if (enabled) widget.onPressed?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
          onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
          onTap: enabled ? widget.onPressed : null,
          child: AnimatedContainer(
            duration: tokens.motion.fast,
            // The Figma height is a minimum, not a cap: at accessibility text
            // sizes the label must be able to push the button taller instead
            // of being clipped by it.
            constraints: BoxConstraints(minHeight: height),
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            decoration: BoxDecoration(
              color: style.background,
              border: Border.all(
                color: style.border,
                width: style.borderWidth,
              ),
              borderRadius: BorderRadius.circular(radius),
              boxShadow: renderedState == SldsButtonState.focus
                  ? (widget.variant == SldsButtonVariant.destructive
                      ? sldsDestructiveFocusRing(tokens)
                      : sldsFocusRing(tokens))
                  : null,
            ),
            child: DefaultTextStyle.merge(
              style: textStyle.copyWith(color: style.foreground),
              child: IconTheme.merge(
                data: IconThemeData(color: style.foreground),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (renderedState == SldsButtonState.loading)
                      SizedBox.square(
                        dimension: _iconSize(tokens, widget.size),
                        child: CircularProgressIndicator(
                          strokeWidth: tokens.dimensions.progressStrokeWidth,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            style.foreground,
                          ),
                        ),
                      )
                    else if (widget.leading != null)
                      _iconSlot(
                          widget.leading!, _iconSize(tokens, widget.size)),
                    if (widget.leading != null ||
                        renderedState == SldsButtonState.loading)
                      SizedBox(width: gap),
                    Flexible(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: tokens.dimensions.space6,
                        ),
                        // Deliberately not a scale-down FittedBox: shrinking
                        // the label to fit would silently undo the larger text
                        // size the user asked for. The button grows instead.
                        child: content,
                      ),
                    ),
                    if (widget.trailing != null &&
                        renderedState != SldsButtonState.loading)
                      SizedBox(width: gap),
                    if (widget.trailing != null &&
                        renderedState != SldsButtonState.loading)
                      _iconSlot(
                          widget.trailing!, _iconSize(tokens, widget.size)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  SldsButtonState? get _legacyState {
    switch (widget.state) {
      case null:
        return null;
      case SldsComponentState.defaultState:
        return SldsButtonState.defaultState;
      case SldsComponentState.hover:
        return SldsButtonState.hover;
      case SldsComponentState.focus:
        return SldsButtonState.focus;
      case SldsComponentState.active:
        return SldsButtonState.pressed;
      case SldsComponentState.disabled:
        return SldsButtonState.disabled;
      case SldsComponentState.loading:
        return SldsButtonState.loading;
      case SldsComponentState.error:
      case SldsComponentState.success:
      case SldsComponentState.empty:
        return SldsButtonState.defaultState;
    }
  }

  SldsButtonState get _interactiveState {
    if (_pressed) return SldsButtonState.pressed;
    if (_focused) return SldsButtonState.focus;
    if (_hovered) return SldsButtonState.hover;
    return SldsButtonState.defaultState;
  }

  double _height(SldsTokenSet tokens, SldsButtonSize size) => switch (size) {
        SldsButtonSize.small => tokens.dimensions.buttonHeightSmall,
        SldsButtonSize.medium => tokens.dimensions.buttonHeightMedium,
        SldsButtonSize.large => tokens.dimensions.buttonHeightLarge,
        SldsButtonSize.extraLarge => tokens.dimensions.buttonHeightExtraLarge,
      };

  double _iconSize(SldsTokenSet tokens, SldsButtonSize size) => switch (size) {
        SldsButtonSize.small => tokens.dimensions.space16,
        SldsButtonSize.medium ||
        SldsButtonSize.large =>
          tokens.dimensions.space20,
        SldsButtonSize.extraLarge => tokens.dimensions.space24,
      };

  TextStyle _textStyle(SldsTokenSet tokens, SldsButtonSize size) {
    final (fontSize, lineHeight) = switch (size) {
      SldsButtonSize.small => (14.0, 24.0),
      SldsButtonSize.medium => (16.0, 20.0),
      SldsButtonSize.large || SldsButtonSize.extraLarge => (18.0, 24.0),
    };
    return tokens.typography.body1.copyWith(
      fontSize: fontSize,
      height: lineHeight / fontSize,
      fontWeight:
          size == SldsButtonSize.large || size == SldsButtonSize.extraLarge
              ? FontWeight.w500
              : FontWeight.w400,
    );
  }

  Widget _iconSlot(Widget icon, double dimension) => SizedBox.square(
        dimension: dimension,
        child: FittedBox(fit: BoxFit.contain, child: icon),
      );
}

class _SldsButtonVisualStyle {
  const _SldsButtonVisualStyle({
    required this.background,
    required this.foreground,
    required this.border,
    required this.borderWidth,
  });
  final Color background;
  final Color foreground;
  final Color border;
  final double borderWidth;

  static _SldsButtonVisualStyle resolve({
    required SldsTokenSet tokens,
    required SldsButtonVariant variant,
    required SldsButtonState state,
  }) {
    final colors = tokens.colors;
    final borderWidth = tokens.dimensions.controlBorderWidth;
    if (state == SldsButtonState.disabled) {
      return _SldsButtonVisualStyle(
        background: colors.disabledBackground,
        foreground: colors.disabledForeground,
        border: colors.disabledBorder,
        borderWidth: borderWidth,
      );
    }
    final isPressed = state == SldsButtonState.pressed;
    final isHover = state == SldsButtonState.hover;
    switch (variant) {
      case SldsButtonVariant.primary:
        return _SldsButtonVisualStyle(
          background: isPressed
              ? colors.buttonPrimaryPressed
              : isHover
                  ? colors.buttonPrimaryHover
                  : colors.buttonPrimaryBackground,
          foreground: colors.buttonPrimaryLabel,
          border: colors.buttonPrimaryBackground,
          borderWidth: borderWidth,
        );
      case SldsButtonVariant.secondary:
        return _SldsButtonVisualStyle(
          background: isPressed
              ? colors.buttonSecondaryPressed
              : isHover
                  ? colors.buttonSecondaryHover
                  : colors.buttonSecondaryBackground,
          foreground: colors.buttonSecondaryLabel,
          border: colors.buttonSecondaryBorder,
          borderWidth: borderWidth,
        );
      case SldsButtonVariant.ghost:
        return _SldsButtonVisualStyle(
          background: isPressed
              ? colors.buttonGhostPressed
              : isHover
                  ? colors.buttonGhostHover
                  : colors.surfacePage.withAlpha(
                      tokens.dimensions.transparentAlpha,
                    ),
          foreground: colors.buttonGhostLabel,
          border: colors.surfacePage.withAlpha(
            tokens.dimensions.transparentAlpha,
          ),
          borderWidth: borderWidth,
        );
      case SldsButtonVariant.destructive:
        return _SldsButtonVisualStyle(
          background: isPressed
              ? colors.buttonDestructivePressed
              : isHover
                  ? colors.buttonDestructiveHover
                  : colors.buttonDestructiveBackground,
          foreground: colors.buttonDestructiveLabel,
          border: colors.buttonDestructiveBackground,
          borderWidth: borderWidth,
        );
    }
  }
}
