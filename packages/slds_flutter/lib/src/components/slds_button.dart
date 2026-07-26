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
    final tapTargetHeight = height < tokens.dimensions.tapTargetMin
        ? tokens.dimensions.tapTargetMin
        : height;
    final radius = widget.size == SldsButtonSize.extraLarge
        ? tokens.dimensions.radius2xl
        : tokens.dimensions.radiusXl;
    final horizontalPadding = widget.size == SldsButtonSize.extraLarge
        ? tokens.dimensions.space16
        : tokens.dimensions.space8;
    final gap = widget.size == SldsButtonSize.extraLarge
        ? tokens.dimensions.space4
        : tokens.dimensions.space0;
    final textStyle = widget.size == SldsButtonSize.extraLarge
        ? tokens.typography.title1
        : tokens.typography.body1;

    final content = widget.child ?? Text(widget.label!);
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
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: tapTargetHeight),
            child: Center(
              widthFactor: tokens.dimensions.controlBorderWidth,
              heightFactor: tokens.dimensions.controlBorderWidth,
              child: AnimatedContainer(
                duration: tokens.motion.fast,
                height: height,
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                decoration: BoxDecoration(
                  color: style.background,
                  border: Border.all(
                    color: style.border,
                    width: style.borderWidth,
                  ),
                  borderRadius: BorderRadius.circular(radius),
                  boxShadow: renderedState == SldsButtonState.focus
                      ? sldsFocusRing(tokens)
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
                              strokeWidth:
                                  tokens.dimensions.progressStrokeWidth,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                style.foreground,
                              ),
                            ),
                          )
                        else if (widget.leading != null)
                          widget.leading!,
                        if (widget.leading != null ||
                            renderedState == SldsButtonState.loading)
                          SizedBox(width: gap),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: tokens.dimensions.space6,
                          ),
                          child: content,
                        ),
                        if (widget.trailing != null &&
                            renderedState != SldsButtonState.loading)
                          SizedBox(width: gap),
                        if (widget.trailing != null &&
                            renderedState != SldsButtonState.loading)
                          widget.trailing!,
                      ],
                    ),
                  ),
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
        border: colors.disabledBackground,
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
