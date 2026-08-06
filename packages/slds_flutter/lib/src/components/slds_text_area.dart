import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma `State` values from Text Area component set `515:991`.
enum SldsTextAreaState { defaultState, focused, error, disabled }

/// Figma-backed, accessible SLDS multi-line text input.
class SldsTextArea extends StatefulWidget {
  const SldsTextArea({
    super.key,
    required this.label,
    this.controller,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.required = false,
    this.maxLength = 300,
    this.showCharacterCount = true,
    this.visualState,
    @Deprecated('Use visualState: SldsTextAreaState instead.') this.state,
    this.onChanged,
    this.width,
    this.focusNode,
    this.onSubmitted,
    this.readOnly = false,
    this.inputFormatters,
    this.validator,
    this.autovalidateMode,
    this.semanticLabel,
  });

  final String label;
  final TextEditingController? controller;
  final String? placeholder;
  final String? helperText;
  final String? errorText;
  final bool required;
  final int? maxLength;
  final bool showCharacterCount;
  final SldsTextAreaState? visualState;
  @Deprecated('Use visualState: SldsTextAreaState instead.')
  final SldsComponentState? state;
  final ValueChanged<String>? onChanged;
  final double? width;
  final FocusNode? focusNode;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final String? semanticLabel;

  @override
  State<SldsTextArea> createState() => _SldsTextAreaState();
}

class _SldsTextAreaState extends State<SldsTextArea> {
  late FocusNode _focusNode;
  late bool _ownsFocusNode;
  var _characterCount = 0;

  @override
  void initState() {
    super.initState();
    _characterCount = widget.controller?.text.characters.length ?? 0;
    _attachFocusNode(widget.focusNode);
  }

  @override
  void didUpdateWidget(covariant SldsTextArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_onFocusChange);
      if (_ownsFocusNode) _focusNode.dispose();
      _attachFocusNode(widget.focusNode);
    }
  }

  void _attachFocusNode(FocusNode? node) {
    _ownsFocusNode = node == null;
    _focusNode = node ?? FocusNode(debugLabel: 'SldsTextArea:${widget.label}');
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  SldsTextAreaState? get _legacyState => switch (widget.state) {
        null => null,
        SldsComponentState.focus ||
        SldsComponentState.active =>
          SldsTextAreaState.focused,
        SldsComponentState.error => SldsTextAreaState.error,
        SldsComponentState.disabled ||
        SldsComponentState.loading =>
          SldsTextAreaState.disabled,
        _ => SldsTextAreaState.defaultState,
      };

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;
    final state = widget.visualState ??
        _legacyState ??
        (_focusNode.hasFocus
            ? SldsTextAreaState.focused
            : SldsTextAreaState.defaultState);
    final disabled = state == SldsTextAreaState.disabled;
    final error = state == SldsTextAreaState.error;
    final focused = state == SldsTextAreaState.focused;
    final borderColor = disabled
        ? colors.inputBorderDisabled
        : error
            ? colors.inputBorderError
            : focused
                ? colors.inputBorderFocused
                : colors.inputBorderDefault;
    final supportText = error ? widget.errorText : widget.helperText;

    return LayoutBuilder(builder: (context, constraints) {
      final requestedWidth = widget.width ??
          (constraints.hasBoundedWidth
              ? constraints.maxWidth
              : dimensions.inputWidth);
      final resolvedWidth = constraints.hasBoundedWidth
          ? requestedWidth.clamp(0.0, constraints.maxWidth).toDouble()
          : requestedWidth;
      return SizedBox(
        width: resolvedWidth,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _SldsTextAreaLabel(
              label: widget.label,
              required: widget.required,
              disabled: disabled),
          SizedBox(height: dimensions.space4),
          AnimatedContainer(
            duration: tokens.motion.fast,
            // The text area is a deliberately sized multi-line box, and its
            // inner Expanded needs a bounded height, so the Figma height is
            // scaled with the user's text size rather than replaced by a
            // minimum. Without this the box keeps its 128px at 2x and shows
            // half as many lines.
            height: MediaQuery.textScalerOf(context)
                .scale(dimensions.textAreaHeight),
            padding: EdgeInsets.all(dimensions.space8),
            decoration: BoxDecoration(
              color: disabled ? colors.disabledBackground : colors.surfaceCard,
              border: Border.all(
                  color: borderColor,
                  width: error || focused
                      ? dimensions.emphasizedBorderWidth
                      : dimensions.controlBorderWidth),
              borderRadius: BorderRadius.circular(dimensions.radius2xl),
              boxShadow: focused ? sldsFocusRing(tokens) : null,
            ),
            child: Column(children: [
              Expanded(
                  child: Semantics(
                textField: true,
                label: widget.semanticLabel ?? widget.label,
                child: TextFormField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  enabled: !disabled,
                  expands: true,
                  maxLines: null,
                  maxLength: widget.maxLength,
                  onChanged: (value) {
                    setState(() => _characterCount = value.characters.length);
                    widget.onChanged?.call(value);
                  },
                  onFieldSubmitted: widget.onSubmitted,
                  readOnly: widget.readOnly,
                  inputFormatters: widget.inputFormatters,
                  validator: widget.validator,
                  autovalidateMode: widget.autovalidateMode,
                  style: tokens.typography.body1.copyWith(
                      color: disabled
                          ? colors.disabledForeground
                          : colors.textPrimary),
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      isCollapsed: true,
                      hintText: widget.placeholder,
                      hintStyle: tokens.typography.body1
                          .copyWith(color: colors.inputPlaceholder),
                      counterText: ''),
                ),
              )),
              if (widget.showCharacterCount && widget.maxLength != null)
                Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text('$_characterCount/${widget.maxLength}',
                        style: tokens.typography.caption1.copyWith(
                            color: disabled
                                ? colors.disabledForeground
                                : error
                                    ? colors.error
                                    : colors.inputHelper))),
            ]),
          ),
          if (supportText != null) ...[
            SizedBox(height: dimensions.space6),
            Text(supportText,
                locale: Localizations.maybeLocaleOf(context),
                style: tokens.typography.caption1.copyWith(
                    color: disabled
                        ? colors.disabledForeground
                        : error
                            ? colors.error
                            : colors.inputHelper)),
          ],
        ]),
      );
    });
  }
}

class _SldsTextAreaLabel extends StatelessWidget {
  const _SldsTextAreaLabel(
      {required this.label, required this.required, required this.disabled});
  final String label;
  final bool required;
  final bool disabled;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Flexible(
          child: Text(label,
              locale: Localizations.maybeLocaleOf(context),
              style: tokens.typography.fieldLabel.copyWith(
                  color: disabled
                      ? tokens.colors.disabledForeground
                      : tokens.colors.inputLabel))),
      if (required)
        Text('*',
            style: tokens.typography.fieldLabel.copyWith(
                color: disabled
                    ? tokens.colors.disabledForeground
                    : tokens.colors.inputBorderError)),
    ]);
  }
}
