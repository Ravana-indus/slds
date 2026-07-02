import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS accordion.
class SldsAccordion extends StatefulWidget {
  /// Creates an SLDS accordion.
  const SldsAccordion({
    super.key,
    required this.title,
    required this.child,
    this.expanded = false,
    this.onChanged,
    this.state,
  });

  /// Header title.
  final String title;

  /// Expanded content.
  final Widget child;

  /// Whether the accordion is expanded.
  final bool expanded;

  /// Toggle callback.
  final ValueChanged<bool>? onChanged;

  /// Optional forced visual state.
  final SldsComponentState? state;

  @override
  State<SldsAccordion> createState() => _SldsAccordionState();
}

class _SldsAccordionState extends State<SldsAccordion> {
  var _hovered = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final state = widget.state ?? _interactiveState;
    final disabled = widget.onChanged == null || sldsStateIsDisabled(state);
    final style = _AccordionStyle.resolve(
      context,
      disabled ? SldsComponentState.disabled : state,
    );
    final expanded = widget.expanded || state == SldsComponentState.success;

    return Semantics(
      button: true,
      enabled: !disabled,
      expanded: expanded,
      label: widget.title,
      child: FocusableActionDetector(
        enabled: !disabled,
        mouseCursor:
            !disabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (value) => setState(() => _hovered = value),
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              if (!disabled) {
                widget.onChanged?.call(!expanded);
              }
              return null;
            },
          ),
        },
        child: GestureDetector(
          onTap: !disabled ? () => widget.onChanged?.call(!expanded) : null,
          child: AnimatedContainer(
            duration: tokens.motion.normal,
            width: tokens.dimensions.accordionWidth,
            padding: EdgeInsets.only(
              left: tokens.dimensions.space12,
              right: tokens.dimensions.space12,
              top: expanded
                  ? tokens.dimensions.space8
                  : tokens.dimensions.space4,
              bottom: expanded
                  ? tokens.dimensions.space12
                  : tokens.dimensions.space4,
            ),
            decoration: BoxDecoration(
              color: style.background,
              borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
              border: Border.all(color: style.border),
              boxShadow: state == SldsComponentState.focus
                  ? sldsFocusRing(tokens)
                  : null,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        locale: Localizations.maybeLocaleOf(context),
                        style: tokens.typography.body1.copyWith(
                          color: style.foreground,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox.square(
                      dimension: tokens.dimensions.iconButtonMedium,
                      child: Icon(
                        expanded ? Icons.expand_less : Icons.expand_more,
                        size: tokens.dimensions.iconSizeMedium,
                        color: style.foreground,
                      ),
                    ),
                  ],
                ),
                if (expanded) ...[
                  SizedBox(height: tokens.dimensions.space8),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(tokens.dimensions.space8),
                    decoration: BoxDecoration(
                      color: style.contentBackground,
                      borderRadius: BorderRadius.circular(
                        tokens.dimensions.radiusXl,
                      ),
                    ),
                    child: DefaultTextStyle.merge(
                      style: tokens.typography.body2.copyWith(
                        color: style.secondary,
                      ),
                      child: widget.child,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  SldsComponentState get _interactiveState {
    if (_focused) {
      return SldsComponentState.focus;
    }
    if (_hovered) {
      return SldsComponentState.hover;
    }
    return SldsComponentState.defaultState;
  }
}

class _AccordionStyle {
  const _AccordionStyle({
    required this.background,
    required this.contentBackground,
    required this.foreground,
    required this.secondary,
    required this.border,
  });

  final Color background;
  final Color contentBackground;
  final Color foreground;
  final Color secondary;
  final Color border;

  static _AccordionStyle resolve(
      BuildContext context, SldsComponentState state) {
    final tokens = context.slds;
    final c = tokens.colors;
    final transparent =
        c.surfacePage.withAlpha(tokens.dimensions.transparentAlpha);
    switch (state) {
      case SldsComponentState.disabled:
        return _AccordionStyle(
          background: c.disabledBackground,
          contentBackground: c.disabledBackground,
          foreground: c.disabledForeground,
          secondary: c.disabledForeground,
          border: c.disabledBackground,
        );
      case SldsComponentState.error:
        return _AccordionStyle(
          background: c.badgeErrorBackground,
          contentBackground: c.surfaceHover,
          foreground: c.error,
          secondary: c.error,
          border: c.error,
        );
      case SldsComponentState.success:
        return _AccordionStyle(
          background: c.badgeSuccessBackground,
          contentBackground: c.surfaceHover,
          foreground: c.success,
          secondary: c.textSecondary,
          border: c.success,
        );
      case SldsComponentState.focus:
        return _AccordionStyle(
          background: c.surfacePage,
          contentBackground: c.surfaceHover,
          foreground: c.textPrimary,
          secondary: c.textSecondary,
          border: c.focusRing,
        );
      case SldsComponentState.hover:
      case SldsComponentState.empty:
        return _AccordionStyle(
          background: c.surfaceHover,
          contentBackground: c.surfaceCard,
          foreground: c.textPrimary,
          secondary: c.textSecondary,
          border: c.borderDecorative,
        );
      case SldsComponentState.active:
        return _AccordionStyle(
          background: c.buttonPrimaryBackground,
          contentBackground: c.surfaceHover,
          foreground: c.buttonPrimaryLabel,
          secondary: c.textSecondary,
          border: c.buttonPrimaryBackground,
        );
      case SldsComponentState.loading:
        return _AccordionStyle(
          background: c.badgePendingBackground,
          contentBackground: c.surfaceHover,
          foreground: c.badgePendingText,
          secondary: c.badgePendingText,
          border: c.badgePendingText,
        );
      case SldsComponentState.defaultState:
        return _AccordionStyle(
          background: c.surfacePage,
          contentBackground: c.surfaceHover,
          foreground: c.textPrimary,
          secondary: c.textSecondary,
          border: transparent,
        );
    }
  }
}
