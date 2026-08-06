import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS text input.
///
/// The visual-state set deliberately mirrors Figma node `391:2787`; it does
/// not expose generic success, loading, or empty states as documented input
/// variants.
enum SldsInputState { defaultState, focused, error, disabled }

/// Figma Text Input `Size` property. [compact] is the 32px mobile-density
/// field (`radius-lg`, caption-scale label/value/help text); [standard] is
/// the 52px default field.
enum SldsInputSize { standard, compact }

class SldsInput extends StatefulWidget {
  /// Creates an SLDS input.
  const SldsInput({
    super.key,
    required this.label,
    this.controller,
    this.placeholder,
    this.helperText,
    this.errorText,
    this.required = false,
    this.size = SldsInputSize.standard,
    this.visualState,
    @Deprecated('Use visualState: SldsInputState instead.') this.state,
    this.leading,
    this.trailing,
    this.showInfoButton = false,
    this.onInfoPressed,
    this.infoButtonSemanticLabel,
    this.onChanged,
    this.keyboardType,
    this.semanticLabel,
    this.width,
    this.horizontalPadding,
    this.affordanceSlotDimension,
    this.intrinsicAffordanceSlots = false,
    this.focusNode,
    this.onSubmitted,
    this.readOnly = false,
    this.inputFormatters,
    this.validator,
    this.autovalidateMode,
    this.textInputAction,
    this.obscureText = false,
  });

  /// Field label.
  final String label;

  /// Text controller.
  final TextEditingController? controller;

  /// Placeholder text.
  final String? placeholder;

  /// Helper text.
  final String? helperText;

  /// Error text.
  final String? errorText;

  /// Whether the field is required.
  final bool required;

  /// Figma `Size` property: [SldsInputSize.standard] (52px) or
  /// [SldsInputSize.compact] (32px).
  final SldsInputSize size;

  /// Figma `State` property for visual documentation and golden tests.
  final SldsInputState? visualState;

  /// Legacy generic state retained during the Alpha migration.
  @Deprecated('Use visualState: SldsInputState instead.')
  final SldsComponentState? state;

  /// Leading icon.
  final Widget? leading;

  /// Trailing icon.
  final Widget? trailing;

  /// Figma `Show Info Button` property.
  final bool showInfoButton;

  /// Called when the optional information affordance is activated.
  final VoidCallback? onInfoPressed;

  /// Accessible name for the optional information affordance.
  final String? infoButtonSemanticLabel;

  /// Change callback.
  final ValueChanged<String>? onChanged;

  /// Keyboard type.
  final TextInputType? keyboardType;

  /// Screen reader label.
  final String? semanticLabel;

  /// Optional Figma layout width. Defaults to the standard input token width.
  final double? width;

  /// Horizontal content padding. The default uses the base Text Input token.
  /// Composite inputs can provide their Figma-specific inset without fixing
  /// the component width.
  final double? horizontalPadding;

  /// Square slot reserved for leading and trailing affordances. Defaults to
  /// the standard icon-button size; text-affix composites may use a tighter
  /// Figma-approved slot.
  final double? affordanceSlotDimension;

  /// Whether leading and trailing content should retain its intrinsic width.
  ///
  /// Icon affordances use the square [affordanceSlotDimension]. Text-affix
  /// fields instead need their source width (text plus its own inset), which
  /// grows with localized prefix and suffix values.
  final bool intrinsicAffordanceSlots;

  /// Controls keyboard focus for standard form workflows.
  final FocusNode? focusNode;

  /// Called when the platform submits this field.
  final ValueChanged<String>? onSubmitted;

  /// Makes the field selectable without allowing edits.
  final bool readOnly;

  /// Restricts or transforms user input before it is committed.
  final List<TextInputFormatter>? inputFormatters;

  /// Form validation callback used by an ancestor [Form].
  final FormFieldValidator<String>? validator;

  /// Controls when [validator] messages are evaluated.
  final AutovalidateMode? autovalidateMode;

  /// Configures the keyboard action button.
  final TextInputAction? textInputAction;

  /// Whether the editable value is visually obscured.
  final bool obscureText;

  @override
  State<SldsInput> createState() => _SldsInputState();
}

class _SldsInputState extends State<SldsInput> {
  late FocusNode _focusNode;
  late bool _ownsFocusNode;

  @override
  void initState() {
    super.initState();
    _attachFocusNode(widget.focusNode);
  }

  @override
  void didUpdateWidget(covariant SldsInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_onFocusChange);
      if (_ownsFocusNode) _focusNode.dispose();
      _attachFocusNode(widget.focusNode);
    }
  }

  void _attachFocusNode(FocusNode? provided) {
    _ownsFocusNode = provided == null;
    _focusNode = provided ?? FocusNode(debugLabel: 'SldsInput:${widget.label}');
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

  SldsInputState? get _legacyState => switch (widget.state) {
        null => null,
        SldsComponentState.focus ||
        SldsComponentState.active =>
          SldsInputState.focused,
        SldsComponentState.error => SldsInputState.error,
        SldsComponentState.disabled ||
        SldsComponentState.loading =>
          SldsInputState.disabled,
        SldsComponentState.defaultState ||
        SldsComponentState.hover ||
        SldsComponentState.empty ||
        SldsComponentState.success =>
          SldsInputState.defaultState,
      };

  SldsInputState get _resolvedState =>
      widget.visualState ??
      _legacyState ??
      (_focusNode.hasFocus
          ? SldsInputState.focused
          : SldsInputState.defaultState);

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;
    final state = _resolvedState;
    final disabled = state == SldsInputState.disabled;
    final error = state == SldsInputState.error;
    final focused = state == SldsInputState.focused;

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
    final horizontalPadding = widget.horizontalPadding ?? dimensions.space8;
    final compact = widget.size == SldsInputSize.compact;
    final fieldHeight =
        compact ? dimensions.inputHeightCompact : dimensions.inputHeight;
    final fieldRadius = compact ? dimensions.radiusLg : dimensions.radius2xl;
    final valueStyle =
        compact ? tokens.typography.caption1 : tokens.typography.body1;
    final labelColor = disabled ? colors.disabledForeground : colors.inputLabel;
    final supportText = error ? widget.errorText : widget.helperText;
    final supportColor = disabled
        ? colors.disabledForeground
        : error
            ? colors.error
            : colors.inputHelper;

    return LayoutBuilder(
      builder: (context, constraints) {
        final requestedWidth = widget.width ??
            (constraints.hasBoundedWidth
                ? constraints.maxWidth
                : dimensions.inputWidth);
        final resolvedWidth = constraints.hasBoundedWidth
            ? requestedWidth.clamp(0.0, constraints.maxWidth).toDouble()
            : requestedWidth;
        return SizedBox(
          width: resolvedWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SldsFieldLabel(
                label: widget.label,
                required: widget.required,
                color: labelColor,
                requiredColor: disabled
                    ? colors.disabledForeground
                    : colors.inputBorderError,
                compact: compact,
              ),
              SizedBox(height: dimensions.space4),
              AnimatedContainer(
                duration: tokens.motion.fast,
                height: MediaQuery.textScalerOf(context).scale(fieldHeight),
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                decoration: BoxDecoration(
                  color:
                      disabled ? colors.disabledBackground : colors.surfaceCard,
                  border: Border.all(color: borderColor, width: borderWidth),
                  borderRadius: BorderRadius.circular(fieldRadius),
                  boxShadow: focused ? sldsFocusRing(tokens) : null,
                ),
                child: Row(
                  children: [
                    if (widget.leading != null) ...[
                      _SldsInputIconSlot(
                        child: widget.leading!,
                        color: disabled
                            ? colors.disabledForeground
                            : colors.inputIcon,
                        dimension: widget.affordanceSlotDimension,
                        intrinsic: widget.intrinsicAffordanceSlots,
                      ),
                      SizedBox(width: dimensions.space4),
                    ],
                    Expanded(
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
                          obscureText: widget.obscureText,
                          style: valueStyle.copyWith(
                            color: disabled
                                ? colors.disabledForeground
                                : colors.textPrimary,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            constraints: BoxConstraints(
                              minHeight:
                                  compact ? 0 : dimensions.tapTargetMin,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: dimensions.space8,
                            ),
                            hintText: widget.placeholder,
                            hintStyle: valueStyle.copyWith(
                              color: colors.inputPlaceholder,
                            ),
                            counterText: '',
                          ),
                        ),
                      ),
                    ),
                    if (widget.trailing != null) ...[
                      SizedBox(width: dimensions.space4),
                      _SldsInputIconSlot(
                        child: widget.trailing!,
                        color: disabled
                            ? colors.disabledForeground
                            : colors.inputIcon,
                        dimension: widget.affordanceSlotDimension,
                        intrinsic: widget.intrinsicAffordanceSlots,
                      ),
                    ],
                    if (widget.showInfoButton) ...[
                      SizedBox(width: dimensions.space4),
                      Semantics(
                        button: widget.onInfoPressed != null && !disabled,
                        enabled: widget.onInfoPressed != null && !disabled,
                        label: widget.infoButtonSemanticLabel,
                        child: GestureDetector(
                          onTap: disabled ? null : widget.onInfoPressed,
                          child: SizedBox.square(
                            dimension: dimensions.iconButtonMedium,
                            child: Center(
                              child: Icon(
                                Icons.info,
                                color: disabled
                                    ? colors.disabledForeground
                                    : colors.textPrimary,
                                size: dimensions.iconSizeMedium,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (supportText != null) ...[
                SizedBox(height: dimensions.space6),
                Text(
                  supportText,
                  locale: Localizations.maybeLocaleOf(context),
                  style:
                      tokens.typography.caption1.copyWith(color: supportColor),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _SldsInputIconSlot extends StatelessWidget {
  const _SldsInputIconSlot({
    required this.child,
    required this.color,
    this.dimension,
    this.intrinsic = false,
  });

  final Widget child;
  final Color color;
  final double? dimension;
  final bool intrinsic;

  @override
  Widget build(BuildContext context) {
    final dimensions = context.slds.dimensions;
    // Figma Text Input leading/trailing slots are 28px (Icon Button Small),
    // distinct from the 36px info-button affordance rendered separately.
    final themedChild = IconTheme.merge(
      data: IconThemeData(color: color, size: dimensions.space16),
      child: child,
    );
    if (intrinsic) return themedChild;
    return SizedBox.square(
      dimension: dimension ?? dimensions.buttonHeightSmall,
      child: Center(child: themedChild),
    );
  }
}

class _SldsFieldLabel extends StatelessWidget {
  const _SldsFieldLabel({
    required this.label,
    required this.required,
    required this.color,
    required this.requiredColor,
    this.compact = false,
  });

  final String label;
  final bool required;
  final Color color;
  final Color requiredColor;

  /// Figma's compact Text Input keeps a caption-scale label but a body-scale
  /// required marker — an intentional size mismatch in the source, not an
  /// authoring slip, so it is reproduced here.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final labelStyle =
        compact ? tokens.typography.caption1 : tokens.typography.fieldLabel;
    final requiredStyle = tokens.typography.fieldLabel;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            label,
            locale: Localizations.maybeLocaleOf(context),
            style: labelStyle.copyWith(color: color),
          ),
        ),
        if (required)
          Text(
            '*',
            style: requiredStyle.copyWith(color: requiredColor),
          ),
      ],
    );
  }
}
