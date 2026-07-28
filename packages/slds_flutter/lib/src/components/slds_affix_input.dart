import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/slds_theme.dart';
import 'slds_input.dart';

/// Figma states for [SldsAffixInput], matching node `544:2445`.
enum SldsAffixInputState { defaultState, focused, error, disabled }

/// Text input with non-editable prefix and suffix labels.
///
/// This is the SLDS currency/unit pattern (for example `LKR` and `KG`), not a
/// substitute for a form label or a phone-country selector. It is responsive:
/// the 361dp Figma frame is a reference maximum, never a minimum viewport.
class SldsAffixInput extends StatelessWidget {
  /// Creates an SLDS input with [prefix] and [suffix] text.
  const SldsAffixInput({
    super.key,
    required this.label,
    required this.prefix,
    required this.suffix,
    this.controller,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.required = true,
    this.visualState,
    this.onChanged,
    this.keyboardType,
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

  /// Non-editable label before the editable value.
  final String prefix;

  /// Non-editable label after the editable value.
  final String suffix;

  /// Value controller.
  final TextEditingController? controller;

  /// Hint for the editable value.
  final String? placeholder;

  /// Supporting guidance.
  final String? helperText;

  /// Validation guidance shown in [SldsAffixInputState.error].
  final String? errorText;

  /// Whether the label includes the required marker.
  final bool required;

  /// Figma state for catalog documentation and visual tests.
  final SldsAffixInputState? visualState;

  /// Called as the editable value changes.
  final ValueChanged<String>? onChanged;

  /// Keyboard configuration for the editable value.
  final TextInputType? keyboardType;

  /// Accessible editable-field name.
  final String? semanticLabel;

  /// Preferred width, clamped to the parent width.
  final double? width;

  /// Focus node for standard form workflows.
  final FocusNode? focusNode;

  /// Submission callback.
  final ValueChanged<String>? onSubmitted;

  /// Whether the editable value is selectable only.
  final bool readOnly;

  /// Input formatters for the editable value.
  final List<TextInputFormatter>? inputFormatters;

  /// Form validation callback.
  final FormFieldValidator<String>? validator;

  /// Form-validation timing.
  final AutovalidateMode? autovalidateMode;

  /// Keyboard action configuration.
  final TextInputAction? textInputAction;

  SldsInputState? get _inputState => switch (visualState) {
        null => null,
        SldsAffixInputState.defaultState => SldsInputState.defaultState,
        SldsAffixInputState.focused => SldsInputState.focused,
        SldsAffixInputState.error => SldsInputState.error,
        SldsAffixInputState.disabled => SldsInputState.disabled,
      };

  @override
  Widget build(BuildContext context) => SldsInput(
        label: label,
        controller: controller,
        placeholder: placeholder,
        helperText: helperText,
        errorText: errorText,
        required: required,
        visualState: _inputState,
        leading: _Affix(text: prefix),
        trailing: _Affix(text: suffix),
        onChanged: onChanged,
        keyboardType: keyboardType,
        semanticLabel: semanticLabel,
        width: width,
        horizontalPadding: 8,
        affordanceSlotDimension: 28,
        intrinsicAffordanceSlots: true,
        focusNode: focusNode,
        onSubmitted: onSubmitted,
        readOnly: readOnly,
        inputFormatters: inputFormatters,
        validator: validator,
        autovalidateMode: autovalidateMode,
        textInputAction: textInputAction,
      );
}

class _Affix extends StatelessWidget {
  const _Affix({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(text, style: context.slds.typography.body1),
      );
}
