import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';

/// Figma states for [SldsSearchBar], matching node `797:8840`.
enum SldsSearchBarState { defaultState, typing, suggestions, filled }

/// A responsive search field with optional application-provided suggestions.
///
/// The consumer owns search, filtering, history, and navigation; this widget
/// reports field changes and selected suggestions without embedding data rules.
class SldsSearchBar extends StatefulWidget {
  /// Creates an SLDS search bar.
  const SldsSearchBar({
    super.key,
    required this.placeholder,
    this.controller,
    this.suggestions = const [],
    this.onChanged,
    this.onSubmitted,
    this.onSuggestionSelected,
    this.semanticLabel,
    this.clearSemanticLabel,
    this.visualState,
    this.width,
    this.focusNode,
    this.enabled = true,
  });

  /// Localized placeholder and accessible fallback name.
  final String placeholder;

  /// Search-value controller.
  final TextEditingController? controller;

  /// Application-owned suggestion labels.
  final List<String> suggestions;

  /// Called when the query changes.
  final ValueChanged<String>? onChanged;

  /// Called when the platform submits the search query.
  final ValueChanged<String>? onSubmitted;

  /// Called when a suggestion is activated.
  final ValueChanged<String>? onSuggestionSelected;

  /// Accessible name for the editable search field.
  final String? semanticLabel;

  /// Accessible label for the clear control.
  final String? clearSemanticLabel;

  /// Figma documentation state. Normal focus and text still work without it.
  final SldsSearchBarState? visualState;

  /// Preferred width, clamped to the available parent width.
  final double? width;

  /// Focus node for standard keyboard navigation.
  final FocusNode? focusNode;

  /// Enables the editable field.
  final bool enabled;

  @override
  State<SldsSearchBar> createState() => _SldsSearchBarState();
}

class _SldsSearchBarState extends State<SldsSearchBar> {
  late TextEditingController _controller;
  late bool _ownsController;
  late FocusNode _focusNode;
  late bool _ownsFocusNode;

  @override
  void initState() {
    super.initState();
    _attachController(widget.controller);
    _attachFocusNode(widget.focusNode);
  }

  @override
  void didUpdateWidget(covariant SldsSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _controller.removeListener(_onInputChanged);
      if (_ownsController) _controller.dispose();
      _attachController(widget.controller);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_onFocusChanged);
      if (_ownsFocusNode) _focusNode.dispose();
      _attachFocusNode(widget.focusNode);
    }
  }

  void _attachController(TextEditingController? controller) {
    _ownsController = controller == null;
    _controller = controller ?? TextEditingController();
    _controller.addListener(_onInputChanged);
  }

  void _attachFocusNode(FocusNode? focusNode) {
    _ownsFocusNode = focusNode == null;
    _focusNode = focusNode ?? FocusNode(debugLabel: 'SldsSearchBar');
    _focusNode.addListener(_onFocusChanged);
  }

  void _onInputChanged() {
    if (mounted) setState(() {});
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onInputChanged);
    _focusNode.removeListener(_onFocusChanged);
    if (_ownsController) _controller.dispose();
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  bool get _showSuggestions =>
      widget.visualState == SldsSearchBarState.suggestions ||
      (widget.visualState == null &&
          _focusNode.hasFocus &&
          _controller.text.isNotEmpty &&
          widget.suggestions.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    final colors = tokens.colors;
    final focused = widget.visualState == SldsSearchBarState.typing ||
        widget.visualState == SldsSearchBarState.suggestions ||
        (widget.visualState == null && _focusNode.hasFocus);
    final hasText = _controller.text.isNotEmpty ||
        widget.visualState == SldsSearchBarState.filled;
    final borderColor =
        focused ? colors.inputBorderFocused : colors.inputBorderDefault;
    final borderWidth = focused
        ? dimensions.emphasizedBorderWidth
        : dimensions.controlBorderWidth;

    return LayoutBuilder(builder: (context, constraints) {
      const referenceWidth = 362.0;
      final desired = widget.width ??
          (constraints.hasBoundedWidth ? constraints.maxWidth : referenceWidth);
      final width = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return SizedBox(
        width: width,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AnimatedContainer(
            duration: tokens.motion.fast,
            height: dimensions.inputHeight,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: colors.surfacePage,
              border: Border.all(color: borderColor, width: borderWidth),
              borderRadius: BorderRadius.circular(dimensions.radius2xl),
              boxShadow: focused ? sldsFocusRing(tokens) : null,
            ),
            child: Row(children: [
              Icon(Icons.search, size: 20, color: colors.textSecondary),
              const SizedBox(width: 8),
              Expanded(
                child: Semantics(
                  textField: true,
                  label: widget.semanticLabel ?? widget.placeholder,
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    enabled: widget.enabled,
                    onChanged: widget.onChanged,
                    onSubmitted: widget.onSubmitted,
                    textInputAction: TextInputAction.search,
                    style: tokens.typography.body1
                        .copyWith(color: colors.textPrimary),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: widget.placeholder,
                      hintStyle: tokens.typography.body1
                          .copyWith(color: colors.inputPlaceholder),
                    ),
                  ),
                ),
              ),
              if (hasText)
                Semantics(
                  container: true,
                  excludeSemantics: true,
                  button: true,
                  label: widget.clearSemanticLabel,
                  child: IconButton(
                    onPressed: widget.enabled ? _controller.clear : null,
                    icon: const Icon(Icons.close),
                    iconSize: 20,
                    constraints:
                        const BoxConstraints.tightFor(width: 36, height: 36),
                    padding: EdgeInsets.zero,
                  ),
                ),
            ]),
          ),
          if (_showSuggestions) ...[
            const SizedBox(height: 4),
            Material(
              color: colors.surfaceCard,
              borderRadius: BorderRadius.circular(dimensions.radius2xl),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 206),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.suggestions.length,
                  itemBuilder: (context, index) {
                    final suggestion = widget.suggestions[index];
                    return Semantics(
                      button: true,
                      label: suggestion,
                      child: InkWell(
                        onTap: () =>
                            widget.onSuggestionSelected?.call(suggestion),
                        child: SizedBox(
                          height: 38,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Row(children: [
                              Icon(Icons.history,
                                  size: 16, color: colors.textSecondary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(suggestion,
                                    style: tokens.typography.body2),
                              ),
                            ]),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ]),
      );
    });
  }
}
