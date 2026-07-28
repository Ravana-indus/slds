import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/slds_theme.dart';

/// Figma OTP cell sizes.
enum SldsOtpFieldSize { small, medium, large }

/// Figma OTP cell visual states.
enum SldsOtpFieldState { defaultState, focused, filled, disabled, error, success }

/// A single accessible, keyboard-operable OTP cell from Figma `515:803`.
///
/// Compose multiple cells in an application-owned Row; this component does not
/// impose an OTP length or a fixed group width.
class SldsOtpField extends StatefulWidget {
  /// Creates an OTP field.
  const SldsOtpField({
    super.key,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.initialValue = '',
    this.size = SldsOtpFieldSize.small,
    this.visualState,
    this.enabled = true,
    this.semanticLabel,
  });

  /// Optional externally managed controller.
  final TextEditingController? controller;

  /// Optional externally managed focus node.
  final FocusNode? focusNode;

  /// Receives the single digit value.
  final ValueChanged<String>? onChanged;

  /// Initial digit for an internally managed controller and source-state demos.
  /// Ignored when [controller] is supplied.
  final String initialValue;

  /// Figma size property.
  final SldsOtpFieldSize size;

  /// Forced Figma state for catalog/testing.
  final SldsOtpFieldState? visualState;

  /// Enables real text input when true.
  final bool enabled;

  /// Accessible name for the cell.
  final String? semanticLabel;

  @override
  State<SldsOtpField> createState() => _SldsOtpFieldState();
}

class _SldsOtpFieldState extends State<SldsOtpField> {
  late final TextEditingController _ownedController;
  late final FocusNode _ownedFocusNode;

  TextEditingController get _controller =>
      widget.controller ?? _ownedController;
  FocusNode get _focusNode => widget.focusNode ?? _ownedFocusNode;

  @override
  void initState() {
    super.initState();
    _ownedController = TextEditingController(text: widget.initialValue);
    _ownedFocusNode = FocusNode()..addListener(_onFocusChanged);
  }

  void _onFocusChanged() => setState(() {});

  @override
  void dispose() {
    _ownedController.dispose();
    _ownedFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = switch (widget.size) {
      SldsOtpFieldSize.small => const Size(44, 60),
      SldsOtpFieldSize.medium => const Size(48, 68),
      SldsOtpFieldSize.large => const Size(56, 80),
    };
    final actualState = widget.visualState ??
        (!widget.enabled
            ? SldsOtpFieldState.disabled
            : _focusNode.hasFocus
                ? SldsOtpFieldState.focused
                : _controller.text.isNotEmpty
                    ? SldsOtpFieldState.filled
                    : SldsOtpFieldState.defaultState);
    final disabled =
        actualState == SldsOtpFieldState.disabled || !widget.enabled;
    final border = switch (actualState) {
      SldsOtpFieldState.focused => tokens.colors.inputBorderFocused,
      SldsOtpFieldState.disabled => tokens.colors.disabledBorder,
      SldsOtpFieldState.error => tokens.colors.inputBorderError,
      SldsOtpFieldState.success => tokens.colors.success,
      _ => tokens.colors.inputBorderDefault,
    };
    final emphasizedBorder = actualState == SldsOtpFieldState.focused ||
        actualState == SldsOtpFieldState.error ||
        actualState == SldsOtpFieldState.success;
    final foreground = disabled
        ? tokens.colors.disabledForeground
        : switch (actualState) {
            SldsOtpFieldState.error => tokens.colors.inputBorderError,
            SldsOtpFieldState.success => tokens.colors.success,
            _ => tokens.colors.inputLabel,
          };
    return Semantics(
      textField: true,
      enabled: !disabled,
      label: widget.semanticLabel,
      child: SizedBox(
        width: dimensions.width,
        height: dimensions.height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            border: Border.all(
              color: border,
              width: emphasizedBorder
                  ? tokens.dimensions.emphasizedBorderWidth
                  : tokens.dimensions.controlBorderWidth,
            ),
            borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            enabled: !disabled,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: (widget.size == SldsOtpFieldSize.small
                    ? tokens.typography.heading1
                    : tokens.typography.heading3)
                .copyWith(color: foreground),
            decoration: const InputDecoration(
                counterText: '', border: InputBorder.none),
            onChanged: (value) {
              setState(() {});
              widget.onChanged?.call(value);
            },
          ),
        ),
      ),
    );
  }
}
