import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';

/// Figma states for [SldsMaskedInput], matching node `877:3553`.
enum SldsMaskedInputState { defaultState, focused, error, disabled }

/// A segmented input with optional, non-editable leading and trailing masks.
///
/// A common example is a URL input with `http://` and `.com` masks. The Figma
/// source frame is 361dp, but the editable segment always yields to the
/// available parent width.
class SldsMaskedInput extends StatefulWidget {
  /// Creates an SLDS masked input.
  const SldsMaskedInput({
    super.key,
    required this.label,
    this.leadingMask,
    this.trailingMask,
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

  /// Optional non-editable segment before the value.
  final String? leadingMask;

  /// Optional non-editable segment after the value.
  final String? trailingMask;

  /// Editable-value controller.
  final TextEditingController? controller;

  /// Hint for the editable segment.
  final String? placeholder;

  /// Supporting guidance shown below the input.
  final String? helperText;

  /// Validation guidance shown for [SldsMaskedInputState.error].
  final String? errorText;

  /// Whether the label has a required marker.
  final bool required;

  /// Forced Figma state for catalog documentation and visual tests.
  final SldsMaskedInputState? visualState;

  /// Called when the editable value changes.
  final ValueChanged<String>? onChanged;

  /// Keyboard configuration for the editable segment.
  final TextInputType? keyboardType;

  /// Accessible name for the editable segment.
  final String? semanticLabel;

  /// Preferred width, clamped to the available parent width.
  final double? width;

  /// Focus node for ordinary Flutter form workflows.
  final FocusNode? focusNode;

  /// Submission callback.
  final ValueChanged<String>? onSubmitted;

  /// Makes the value selectable without allowing edits.
  final bool readOnly;

  /// Value formatters.
  final List<TextInputFormatter>? inputFormatters;

  /// Form validator.
  final FormFieldValidator<String>? validator;

  /// Validation timing.
  final AutovalidateMode? autovalidateMode;

  /// Keyboard action configuration.
  final TextInputAction? textInputAction;

  @override
  State<SldsMaskedInput> createState() => _SldsMaskedInputState();
}

class _SldsMaskedInputState extends State<SldsMaskedInput> {
  late FocusNode _focusNode;
  late bool _ownsFocusNode;

  @override
  void initState() {
    super.initState();
    _attachFocusNode(widget.focusNode);
  }

  @override
  void didUpdateWidget(covariant SldsMaskedInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_onFocusChanged);
      if (_ownsFocusNode) _focusNode.dispose();
      _attachFocusNode(widget.focusNode);
    }
  }

  void _attachFocusNode(FocusNode? focusNode) {
    _ownsFocusNode = focusNode == null;
    _focusNode =
        focusNode ?? FocusNode(debugLabel: 'SldsMaskedInput:${widget.label}');
    _focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  SldsMaskedInputState get _state =>
      widget.visualState ??
      (_focusNode.hasFocus
          ? SldsMaskedInputState.focused
          : SldsMaskedInputState.defaultState);

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    final colors = tokens.colors;
    final state = _state;
    final disabled = state == SldsMaskedInputState.disabled;
    final error = state == SldsMaskedInputState.error;
    final focused = state == SldsMaskedInputState.focused;
    final borderColor = disabled
        ? colors.inputBorderDisabled
        : error
            ? colors.inputBorderError
            : focused
                ? colors.inputBorderFocused
                : colors.inputBorderDefault;
    final borderWidth = disabled
        ? dimensions.inputDisabledBorderWidth
        : error || focused
            ? dimensions.emphasizedBorderWidth
            : dimensions.controlBorderWidth;
    final muted = disabled ? colors.disabledForeground : colors.textPrimary;
    final supportText = error ? widget.errorText : widget.helperText;
    final supportColor = disabled
        ? colors.disabledForeground
        : error
            ? colors.error
            : colors.inputHelper;

    return LayoutBuilder(
      builder: (context, constraints) {
        const referenceWidth = 361.0;
        final desired = widget.width ?? referenceWidth;
        final width = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        return SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisSize: MainAxisSize.min, children: [
                Flexible(
                  child: Text(widget.label,
                      style:
                          tokens.typography.fieldLabel.copyWith(color: muted)),
                ),
                if (widget.required)
                  Text('*',
                      style: tokens.typography.fieldLabel.copyWith(
                          color: disabled
                              ? colors.disabledForeground
                              : colors.inputBorderError)),
              ]),
              SizedBox(height: dimensions.space4),
              AnimatedContainer(
                duration: tokens.motion.fast,
                height: dimensions.inputHeight,
                decoration: BoxDecoration(
                  color:
                      disabled ? colors.disabledBackground : colors.surfaceCard,
                  border: Border.all(color: borderColor, width: borderWidth),
                  borderRadius: BorderRadius.circular(dimensions.radius2xl),
                  boxShadow: focused ? sldsFocusRing(tokens) : null,
                ),
                clipBehavior: Clip.antiAlias,
                child: Row(children: [
                  if (widget.leadingMask != null)
                    _MaskSegment(
                      value: widget.leadingMask!,
                      color: muted,
                      borderColor: borderColor,
                      trailingDivider: true,
                    ),
                  Expanded(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: dimensions.space16),
                      child: Semantics(
                        textField: true,
                        label: widget.semanticLabel ?? widget.label,
                        child: TextFormField(
                          controller: widget.controller,
                          focusNode: _focusNode,
                          enabled: !disabled,
                          keyboardType: widget.keyboardType,
                          onChanged: widget.onChanged,
                          onFieldSubmitted: widget.onSubmitted,
                          readOnly: widget.readOnly,
                          inputFormatters: widget.inputFormatters,
                          validator: widget.validator,
                          autovalidateMode: widget.autovalidateMode,
                          textInputAction: widget.textInputAction,
                          style: tokens.typography.body1.copyWith(color: muted),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            hintText: widget.placeholder,
                            hintStyle: tokens.typography.body1
                                .copyWith(color: colors.inputPlaceholder),
                            counterText: '',
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (widget.trailingMask != null)
                    _MaskSegment(
                      value: widget.trailingMask!,
                      color: muted,
                      borderColor: borderColor,
                      leadingDivider: true,
                    ),
                ]),
              ),
              if (supportText != null) ...[
                SizedBox(height: dimensions.space6),
                Text(supportText,
                    style: tokens.typography.caption1
                        .copyWith(color: supportColor)),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _MaskSegment extends StatelessWidget {
  const _MaskSegment({
    required this.value,
    required this.color,
    required this.borderColor,
    this.leadingDivider = false,
    this.trailingDivider = false,
  });

  final String value;
  final Color color;
  final Color borderColor;
  final bool leadingDivider;
  final bool trailingDivider;

  @override
  Widget build(BuildContext context) => Container(
        height: double.infinity,
        // Figma measures a 12px visual inset. Flutter lays the segment inside
        // the field's 1px border, so 11px padding preserves that source edge.
        padding: const EdgeInsets.symmetric(horizontal: 11),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border(
            left: leadingDivider
                ? BorderSide(color: borderColor)
                : BorderSide.none,
            right: trailingDivider
                ? BorderSide(color: borderColor)
                : BorderSide.none,
          ),
        ),
        child: Text(value,
            style: context.slds.typography.body1.copyWith(color: color)),
      );
}
