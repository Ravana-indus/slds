import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// The two visual states provided by the SLDS Accordion Figma component set.
enum SldsAccordionVisualState { collapsed, expanded }

/// A Figma-backed SLDS accordion.
///
/// The Figma reference is 400dp wide, but this widget is responsive: the
/// parent constraint always wins and [width] is only an optional layout hint.
class SldsAccordion extends StatefulWidget {
  /// Creates an SLDS accordion.
  const SldsAccordion({
    super.key,
    required this.title,
    required this.child,
    this.expanded = false,
    this.onChanged,
    this.semanticLabel,
    this.visualState,
    this.focused = false,
    this.width,
    @Deprecated('Use visualState and onChanged instead.') this.state,
  });

  /// Header text. Supply localized content from the application.
  final String title;

  /// Content revealed in the expanded state.
  final Widget child;

  /// Whether this controlled accordion is expanded.
  final bool expanded;

  /// Called with the requested expanded value. Null disables interaction.
  final ValueChanged<bool>? onChanged;

  /// Accessible label. Defaults to [title].
  final String? semanticLabel;

  /// Figma visual reference state for catalog and golden tests.
  final SldsAccordionVisualState? visualState;

  /// Forces focus treatment for documentation and visual tests.
  final bool focused;

  /// Optional layout width; it is clamped by the parent constraints.
  final double? width;

  /// Legacy generic state retained only during the Alpha migration.
  final SldsComponentState? state;

  @override
  State<SldsAccordion> createState() => _SldsAccordionState();
}

class _SldsAccordionState extends State<SldsAccordion> {
  var _hovered = false;
  var _focused = false;

  bool get _disabled =>
      widget.onChanged == null || widget.state == SldsComponentState.disabled;

  bool get _expanded =>
      widget.visualState == SldsAccordionVisualState.expanded ||
      (widget.visualState == null && widget.expanded);

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    final colors = tokens.colors;
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : dimensions.accordionWidth;
        final resolvedWidth = (widget.width ?? dimensions.accordionWidth)
            .clamp(0.0, available)
            .toDouble();
        final focused = widget.focused || _focused;
        return Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: resolvedWidth,
            child: Semantics(
              button: true,
              enabled: !_disabled,
              expanded: _expanded,
              label: widget.semanticLabel ?? widget.title,
              child: FocusableActionDetector(
                enabled: !_disabled,
                mouseCursor: _disabled
                    ? SystemMouseCursors.basic
                    : SystemMouseCursors.click,
                onShowHoverHighlight: (value) =>
                    setState(() => _hovered = value),
                onShowFocusHighlight: (value) =>
                    setState(() => _focused = value),
                actions: {
                  ActivateIntent: CallbackAction<ActivateIntent>(
                    onInvoke: (_) {
                      if (!_disabled) widget.onChanged?.call(!_expanded);
                      return null;
                    },
                  ),
                },
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _disabled
                      ? null
                      : () => widget.onChanged?.call(!_expanded),
                  child: AnimatedContainer(
                    duration: tokens.motion.normal,
                    padding: EdgeInsets.only(
                      left: dimensions.space12,
                      right: dimensions.space12,
                      top: _expanded ? dimensions.space8 : dimensions.space4,
                      bottom:
                          _expanded ? dimensions.space12 : dimensions.space4,
                    ),
                    decoration: BoxDecoration(
                      color: _disabled
                          ? colors.disabledBackground
                          : _hovered
                              ? colors.surfaceHover
                              : colors.surfacePage,
                      borderRadius: BorderRadius.circular(dimensions.radius2xl),
                      boxShadow: focused ? sldsFocusRing(tokens) : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ConstrainedBox(
                          // The header must be at least as tall as its icon
                          // button, but the title has to be able to push it
                          // taller at large text sizes.
                          constraints: BoxConstraints(
                            minHeight: dimensions.iconButtonMedium,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.title,
                                  locale: Localizations.maybeLocaleOf(context),
                                  overflow: TextOverflow.ellipsis,
                                  style:
                                      tokens.typography.compactLabel.copyWith(
                                    color: _disabled
                                        ? colors.disabledForeground
                                        : colors.textPrimary,
                                  ),
                                ),
                              ),
                              SizedBox.square(
                                dimension: dimensions.iconButtonMedium,
                                child: Center(
                                  child: Icon(
                                    _expanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    size: dimensions.iconSizeMedium,
                                    color: _disabled
                                        ? colors.disabledForeground
                                        : colors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_expanded) ...[
                          SizedBox(height: dimensions.space8),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: colors.surfaceCard,
                              borderRadius:
                                  BorderRadius.circular(dimensions.radiusXl),
                            ),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(minHeight: 104),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: dimensions.space8,
                                  vertical: dimensions.space8,
                                ),
                                child: DefaultTextStyle.merge(
                                  style: tokens.typography.compactDescription
                                      .copyWith(
                                    color: _disabled
                                        ? colors.disabledForeground
                                        : colors.textSecondary,
                                  ),
                                  child: widget.child,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: dimensions.space12),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
