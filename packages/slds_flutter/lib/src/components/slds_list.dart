import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_badge.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// The visual states supplied by the Figma List Item component set.
enum SldsListItemVisualState { defaultState, hover, selected, active }

/// Figma-backed SLDS list item.
class SldsListItem extends StatefulWidget {
  /// Creates an SLDS list item.
  const SldsListItem({
    super.key,
    required this.title,
    this.description,
    this.leading,
    this.showSlot = true,
    this.badge,
    this.showBadge = true,
    this.trailing,
    this.onTap,
    this.visualState,
    @Deprecated('Use visualState; generic state is migration-only.') this.state,
    this.semanticLabel,
  });

  /// Primary label.
  final String title;

  /// Secondary label.
  final String? description;

  /// Leading slot.
  final Widget? leading;

  /// Whether the leading slot is rendered.
  final bool showSlot;

  /// Optional status badge.
  final SldsBadge? badge;

  /// Whether the badge slot is rendered when [badge] is supplied.
  final bool showBadge;

  /// Optional trailing widget.
  final Widget? trailing;

  /// Tap callback.
  final VoidCallback? onTap;

  /// Optional Figma state used by documentation and visual review.
  final SldsListItemVisualState? visualState;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Screen reader label.
  final String? semanticLabel;

  @override
  State<SldsListItem> createState() => _SldsListItemState();
}

class _SldsListItemState extends State<SldsListItem> {
  var _hovered = false;
  var _focused = false;
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final state =
        widget.state ?? _figmaState(widget.visualState) ?? _interactiveState;
    final disabled = widget.onTap == null || sldsStateIsDisabled(state);
    final style = _ListItemStyle.resolve(
        context, disabled ? SldsComponentState.disabled : state);
    final description = widget.description;

    return Semantics(
      button: widget.onTap != null,
      enabled: !disabled,
      label: widget.semanticLabel ?? widget.title,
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
                widget.onTap?.call();
              }
              return null;
            },
          ),
        },
        child: GestureDetector(
          onTapDown: !disabled ? (_) => setState(() => _pressed = true) : null,
          onTapCancel:
              !disabled ? () => setState(() => _pressed = false) : null,
          onTapUp: !disabled ? (_) => setState(() => _pressed = false) : null,
          onTap: !disabled ? widget.onTap : null,
          child: AnimatedContainer(
            duration: tokens.motion.fast,
            padding: EdgeInsets.only(
              left: tokens.dimensions.space16,
              right: tokens.dimensions.space8,
              top: tokens.dimensions.space8,
              bottom: tokens.dimensions.space8,
            ),
            constraints: const BoxConstraints(minHeight: 58),
            decoration: BoxDecoration(
              color: style.background,
              border: Border.all(color: style.border),
              boxShadow: state == SldsComponentState.focus
                  ? sldsFocusRing(tokens)
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    children: [
                      if (widget.showSlot && widget.leading != null)
                        SizedBox.square(
                          dimension: tokens.dimensions.listSlotSize,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: tokens.colors.surfaceCard,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: IconTheme.merge(
                                data: IconThemeData(
                                  color: style.foreground,
                                  size: tokens.dimensions.avatarIconExtraLarge,
                                ),
                                child: widget.leading!,
                              ),
                            ),
                          ),
                        ),
                      if (widget.showSlot && widget.leading != null)
                        SizedBox(width: tokens.dimensions.space12),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.title,
                              locale: Localizations.maybeLocaleOf(context),
                              style: tokens.typography.compactLabel.copyWith(
                                color: style.foreground,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (description != null)
                              Text(
                                description,
                                locale: Localizations.maybeLocaleOf(context),
                                style: tokens.typography.body2.copyWith(
                                  color: style.secondary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: tokens.dimensions.space8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (state == SldsComponentState.loading)
                      SizedBox.square(
                        dimension: tokens.dimensions.iconSizeMedium,
                        child: CircularProgressIndicator(
                          strokeWidth: tokens.dimensions.progressStrokeWidth,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            style.foreground,
                          ),
                        ),
                      )
                    else if (widget.showBadge && widget.badge != null)
                      widget.badge!,
                    if (widget.trailing != null) ...[
                      SizedBox(width: tokens.dimensions.space8),
                      IconTheme.merge(
                        data: IconThemeData(
                          color: style.foreground,
                          size: tokens.dimensions.iconSizeMedium,
                        ),
                        child: widget.trailing!,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  SldsComponentState get _interactiveState {
    if (_pressed) {
      return SldsComponentState.active;
    }
    if (_focused) {
      return SldsComponentState.focus;
    }
    if (_hovered) {
      return SldsComponentState.hover;
    }
    return SldsComponentState.defaultState;
  }

  SldsComponentState? _figmaState(SldsListItemVisualState? state) =>
      switch (state) {
        SldsListItemVisualState.defaultState => SldsComponentState.defaultState,
        SldsListItemVisualState.hover => SldsComponentState.hover,
        SldsListItemVisualState.selected => SldsComponentState.focus,
        SldsListItemVisualState.active => SldsComponentState.active,
        null => null,
      };
}

class _ListItemStyle {
  const _ListItemStyle({
    required this.background,
    required this.foreground,
    required this.secondary,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color secondary;
  final Color border;

  static _ListItemStyle resolve(
      BuildContext context, SldsComponentState state) {
    final tokens = context.slds;
    final c = tokens.colors;
    final transparent =
        c.surfacePage.withAlpha(tokens.dimensions.transparentAlpha);
    switch (state) {
      case SldsComponentState.hover:
        return _ListItemStyle(
          background: c.listBackgroundHover,
          foreground: c.textPrimary,
          secondary: c.textSecondary,
          border: transparent,
        );
      case SldsComponentState.focus:
        // Figma's "Selected" fill, with the focus ring retained for real
        // keyboard-focus visibility (not shown in the static design).
        return _ListItemStyle(
          background: c.disabledBackground,
          foreground: c.textPrimary,
          secondary: c.textSecondary,
          border: c.focusRing,
        );
      case SldsComponentState.active:
        return _ListItemStyle(
          background: c.disabledBackground,
          foreground: c.textPrimary,
          secondary: c.textSecondary,
          border: transparent,
        );
      case SldsComponentState.disabled:
        return _ListItemStyle(
          background: c.disabledBackground,
          foreground: c.disabledForeground,
          secondary: c.disabledForeground,
          border: c.disabledBackground,
        );
      case SldsComponentState.loading:
        return _ListItemStyle(
          background: c.badgePendingBackground,
          foreground: c.badgePendingText,
          secondary: c.badgePendingText,
          border: c.badgePendingText,
        );
      case SldsComponentState.error:
        return _ListItemStyle(
          background: c.badgeErrorBackground,
          foreground: c.error,
          secondary: c.error,
          border: c.error,
        );
      case SldsComponentState.empty:
        return _ListItemStyle(
          background: c.surfaceHover,
          foreground: c.textPrimary,
          secondary: c.textTertiary,
          border: c.borderDecorative,
        );
      case SldsComponentState.success:
        return _ListItemStyle(
          background: c.badgeSuccessBackground,
          foreground: c.success,
          secondary: c.success,
          border: c.success,
        );
      case SldsComponentState.defaultState:
        return _ListItemStyle(
          background: c.surfacePage,
          foreground: c.textPrimary,
          secondary: c.textSecondary,
          border: transparent,
        );
    }
  }
}
