import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'slds_input.dart';

/// Figma states for [SldsPasswordInput], matching node `510:2758`.
enum SldsPasswordInputState { defaultState, focused, error, disabled }

/// Password input with an accessible show/hide control.
class SldsPasswordInput extends StatefulWidget {
  /// Creates an SLDS password input.
  const SldsPasswordInput({
    super.key,
    required this.label,
    required this.visibilitySemanticLabel,
    this.controller,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.required = true,
    this.visualState,
    this.showPassword,
    this.initiallyVisible = false,
    this.onVisibilityChanged,
    this.onChanged,
    this.semanticLabel,
    this.width,
    this.focusNode,
    this.onSubmitted,
    this.readOnly = false,
    this.inputFormatters,
    this.validator,
    this.autovalidateMode,
    this.textInputAction,
  });

  /// Visible field label.
  final String label;

  /// Accessible name of the show/hide password control.
  final String visibilitySemanticLabel;

  /// Password-value controller.
  final TextEditingController? controller;

  /// Hint text.
  final String? placeholder;

  /// Supporting guidance.
  final String? helperText;

  /// Validation guidance for the error state.
  final String? errorText;

  /// Whether the label has a required marker.
  final bool required;

  /// Figma state used for visual documentation and tests.
  final SldsPasswordInputState? visualState;

  /// Controlled visibility value. Omit it to use [initiallyVisible].
  final bool? showPassword;

  /// Initial local visibility state for an uncontrolled input.
  final bool initiallyVisible;

  /// Called when the visibility control is activated.
  final ValueChanged<bool>? onVisibilityChanged;

  /// Value-change callback.
  final ValueChanged<String>? onChanged;

  /// Accessible editable-field name.
  final String? semanticLabel;

  /// Preferred width, clamped to parent constraints.
  final double? width;

  /// Focus node for normal form workflows.
  final FocusNode? focusNode;

  /// Submission callback.
  final ValueChanged<String>? onSubmitted;

  /// Makes the value selectable without edits.
  final bool readOnly;

  /// Input formatters.
  final List<TextInputFormatter>? inputFormatters;

  /// Form validator.
  final FormFieldValidator<String>? validator;

  /// Validation timing.
  final AutovalidateMode? autovalidateMode;

  /// Keyboard action.
  final TextInputAction? textInputAction;

  @override
  State<SldsPasswordInput> createState() => _SldsPasswordInputState();
}

class _SldsPasswordInputState extends State<SldsPasswordInput> {
  late bool _visible = widget.initiallyVisible;

  bool get _isVisible => widget.showPassword ?? _visible;

  SldsInputState? get _inputState => switch (widget.visualState) {
        null => null,
        SldsPasswordInputState.defaultState => SldsInputState.defaultState,
        SldsPasswordInputState.focused => SldsInputState.focused,
        SldsPasswordInputState.error => SldsInputState.error,
        SldsPasswordInputState.disabled => SldsInputState.disabled,
      };

  void _toggleVisibility() {
    final next = !_isVisible;
    if (widget.showPassword == null) setState(() => _visible = next);
    widget.onVisibilityChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final disabled = widget.visualState == SldsPasswordInputState.disabled;
    return SldsInput(
      label: widget.label,
      controller: widget.controller,
      placeholder: widget.placeholder,
      helperText: widget.helperText,
      errorText: widget.errorText,
      required: widget.required,
      visualState: _inputState,
      semanticLabel: widget.semanticLabel,
      width: widget.width,
      focusNode: widget.focusNode,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      readOnly: widget.readOnly,
      inputFormatters: widget.inputFormatters,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      textInputAction: widget.textInputAction,
      obscureText: !_isVisible,
      trailing: Semantics(
        button: !disabled,
        enabled: !disabled,
        label: widget.visibilitySemanticLabel,
        child: GestureDetector(
          onTap: disabled ? null : _toggleVisibility,
          child: Icon(_isVisible
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined),
        ),
      ),
    );
  }
}
