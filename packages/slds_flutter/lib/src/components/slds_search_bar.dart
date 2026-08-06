import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';

/// Figma states for [SldsSearchBar], matching node `797:8840`.
enum SldsSearchBarState { defaultState, typing, suggestions, filled }

/// Figma layouts for the Search Bar component set.
enum SldsSearchBarDevice { web, mobile }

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
    this.initialValue = '',
    this.suggestions = const [],
    this.onChanged,
    this.onSubmitted,
    this.onSuggestionSelected,
    this.semanticLabel,
    this.clearSemanticLabel,
    this.visualState,
    this.device = SldsSearchBarDevice.web,
    this.width,
    this.focusNode,
    this.enabled = true,
  });

  /// Localized placeholder and accessible fallback name.
  final String placeholder;

  /// Search-value controller.
  final TextEditingController? controller;

  /// Initial query for an internally owned controller and source-state demos.
  /// Ignored when [controller] is supplied.
  final String initialValue;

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

  /// Figma Web or Mobile layout. Mobile uses its 345px field reference width.
  final SldsSearchBarDevice device;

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
    _controller =
        controller ?? TextEditingController(text: widget.initialValue);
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
    // Figma's Search Bar uses the emphasized 1.5px border even at rest.
    final borderWidth = dimensions.emphasizedBorderWidth;
    // Figma's mobile Search Bar (node 797:8768) is a fully rounded pill on
    // the white input background; Web is a 12px-radius field on the grey
    // page surface. These are genuinely distinct device layouts, not just
    // usage context.
    final isMobile = widget.device == SldsSearchBarDevice.mobile;
    final fieldFill = isMobile ? colors.surfaceCard : colors.surfacePage;
    final fieldRadius = isMobile
        ? BorderRadius.circular(dimensions.radiusFull)
        : BorderRadius.circular(dimensions.radius2xl);

    return LayoutBuilder(builder: (context, constraints) {
      final referenceWidth =
          widget.device == SldsSearchBarDevice.web ? 362.0 : 345.0;
      final desired = widget.width ?? referenceWidth;
      final width = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return SizedBox(
        width: width,
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: tokens.motion.fast,
                constraints: BoxConstraints(
                    minHeight: MediaQuery.textScalerOf(context)
                        .scale(dimensions.inputHeight)),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: fieldFill,
                  border: Border.all(color: borderColor, width: borderWidth),
                  borderRadius: fieldRadius,
                  boxShadow: focused ? sldsFocusRing(tokens) : null,
                ),
                child: Row(children: [
                  Icon(Icons.search, size: 20, color: colors.inputIcon),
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
                      child: SizedBox.square(
                        dimension: 28,
                        child: IconTheme.merge(
                          data: IconThemeData(color: colors.textSecondary),
                          child: InkWell(
                            onTap: widget.enabled ? _controller.clear : null,
                            child:
                                const Center(child: SldsSearchBarCloseIcon()),
                          ),
                        ),
                      ),
                    ),
                ]),
              ),
              if (_showSuggestions) ...[
                const SizedBox(height: 8),
                Material(
                  color: colors.surfaceCard,
                  borderRadius: BorderRadius.circular(dimensions.radius2xl),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 198),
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
                              height:
                                  MediaQuery.textScalerOf(context).scale(38),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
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

/// Source-shaped 16px X vector used by the Search Bar clear action.
class SldsSearchBarCloseIcon extends StatelessWidget {
  /// Creates the Figma close vector.
  const SldsSearchBarCloseIcon({super.key});

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size.square(16),
        painter: _SldsSearchBarClosePainter(
          IconTheme.of(context).color ?? Colors.black,
        ),
      );
}

class _SldsSearchBarClosePainter extends CustomPainter {
  const _SldsSearchBarClosePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 * size.shortestSide / 16
      ..strokeCap = StrokeCap.square;
    final inset = 3 * size.shortestSide / 16;
    canvas
      ..drawLine(Offset(inset, inset),
          Offset(size.width - inset, size.height - inset), paint)
      ..drawLine(Offset(size.width - inset, inset),
          Offset(inset, size.height - inset), paint);
  }

  @override
  bool shouldRepaint(_SldsSearchBarClosePainter oldDelegate) =>
      oldDelegate.color != color;
}
