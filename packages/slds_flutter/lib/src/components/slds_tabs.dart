import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Tab item data for [SldsTabBar].
class SldsTabItem {
  /// Creates a tab item.
  const SldsTabItem({
    required this.label,
    this.leading,
    this.trailing,
    this.badgeCount,
    this.semanticLabel,
  });

  /// Tab label.
  final String label;

  /// Optional leading widget.
  final Widget? leading;

  /// Optional trailing widget.
  final Widget? trailing;

  /// Optional count badge.
  final int? badgeCount;

  /// Screen reader label.
  final String? semanticLabel;
}

/// Figma-backed SLDS tab strip.
class SldsTabBar extends StatelessWidget {
  /// Creates an SLDS tab bar.
  const SldsTabBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    this.onChanged,
    this.state,
    this.width,
  });

  /// Tab items.
  final List<SldsTabItem> items;

  /// Selected item index.
  final int selectedIndex;

  /// Selection callback.
  final ValueChanged<int>? onChanged;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Optional desktop layout width. The parent remains the final bound.
  ///
  /// When omitted, the Figma strip width is used only in an unbounded parent;
  /// phone-sized parents receive their offered width and tabs wrap safely.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      final desired = width ?? tokens.dimensions.tabStripWidth;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return Semantics(
        container: true,
        child: Container(
          width: resolved,
          padding: EdgeInsets.all(tokens.dimensions.space4),
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
            boxShadow: state == SldsComponentState.focus
                ? sldsFocusRing(tokens)
                : null,
          ),
          child: resolved >= desired
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var index = 0; index < items.length; index++) ...[
                      if (index > 0) SizedBox(width: tokens.dimensions.space8),
                      Flexible(
                        child: _SldsTabButton(
                          item: items[index],
                          selected: selectedIndex == index,
                          state: state,
                          onTap: onChanged == null
                              ? null
                              : () => onChanged!(index),
                        ),
                      ),
                    ],
                  ],
                )
              : Wrap(
                  spacing: tokens.dimensions.space8,
                  runSpacing: tokens.dimensions.space4,
                  children: [
                    for (var index = 0; index < items.length; index++)
                      _SldsTabButton(
                        item: items[index],
                        selected: selectedIndex == index,
                        state: state,
                        onTap:
                            onChanged == null ? null : () => onChanged!(index),
                      ),
                  ],
                ),
        ),
      );
    });
  }
}

class _SldsTabButton extends StatefulWidget {
  const _SldsTabButton({
    required this.item,
    required this.selected,
    required this.state,
    required this.onTap,
  });

  final SldsTabItem item;
  final bool selected;
  final SldsComponentState? state;
  final VoidCallback? onTap;

  @override
  State<_SldsTabButton> createState() => _SldsTabButtonState();
}

class _SldsTabButtonState extends State<_SldsTabButton> {
  var _hovered = false;
  var _focused = false;
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final state = widget.state ?? _interactiveState;
    final disabled = widget.onTap == null || sldsStateIsDisabled(state);
    final style = _TabStyle.resolve(
      context,
      widget.selected,
      disabled ? SldsComponentState.disabled : state,
    );

    return Semantics(
      button: true,
      selected: widget.selected,
      enabled: !disabled,
      label: widget.item.semanticLabel ?? widget.item.label,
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
            padding: EdgeInsets.symmetric(
              horizontal: tokens.dimensions.space12,
              vertical: tokens.dimensions.space4,
            ),
            decoration: BoxDecoration(
              color: style.background,
              borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
              border: Border.all(color: style.border),
              boxShadow:
                  widget.selected || state == SldsComponentState.active
                      ? _tabShadow(tokens)
                      : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.item.leading != null)
                  IconTheme.merge(
                    data: IconThemeData(
                      color: style.foreground,
                      size: tokens.dimensions.iconSizeMedium,
                    ),
                    child: widget.item.leading!,
                  ),
                if (widget.item.leading != null)
                  SizedBox(width: tokens.dimensions.space4),
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.all(tokens.dimensions.space4),
                    child: Text(
                      widget.item.label,
                      locale: Localizations.maybeLocaleOf(context),
                      style: tokens.typography.body2.copyWith(
                        color: style.foreground,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                if (widget.item.badgeCount != null) ...[
                  SizedBox(width: tokens.dimensions.space4),
                  Container(
                    constraints: BoxConstraints(
                      minWidth: tokens.dimensions.tabBadgeMinWidth,
                    ),
                    width: tokens.dimensions.tabBadgeWidth,
                    padding: EdgeInsets.symmetric(
                      horizontal: tokens.dimensions.space8,
                    ),
                    decoration: BoxDecoration(
                      color: context.slds.colors.badgeInReviewBackground,
                      borderRadius: BorderRadius.circular(
                        tokens.dimensions.radiusFull,
                      ),
                    ),
                    child: Text(
                      '${widget.item.badgeCount}',
                      style: tokens.typography.caption2.copyWith(
                        color: context.slds.colors.badgeInReviewText,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
                if (widget.item.trailing != null)
                  SizedBox(width: tokens.dimensions.space4),
                if (widget.item.trailing != null)
                  IconTheme.merge(
                    data: IconThemeData(
                      color: style.foreground,
                      size: tokens.dimensions.iconSizeMedium,
                    ),
                    child: widget.item.trailing!,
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

  List<BoxShadow> _tabShadow(SldsTokenSet tokens) {
    return [
      BoxShadow(
        color:
            tokens.colors.shadowColor.withAlpha(tokens.dimensions.raisedAlpha),
        blurRadius: tokens.dimensions.space2,
        offset: Offset(tokens.dimensions.space0, tokens.dimensions.space1),
      ),
    ];
  }
}

class _TabStyle {
  const _TabStyle({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;

  static _TabStyle resolve(
    BuildContext context,
    bool selected,
    SldsComponentState state,
  ) {
    final tokens = context.slds;
    final c = tokens.colors;
    final transparent =
        c.surfacePage.withAlpha(tokens.dimensions.transparentAlpha);
    switch (state) {
      case SldsComponentState.disabled:
        return _TabStyle(
          background: c.disabledBackground,
          foreground: c.disabledForeground,
          border: c.disabledBackground,
        );
      case SldsComponentState.error:
        return _TabStyle(
            background: c.badgeErrorBackground,
            foreground: c.error,
            border: c.error);
      case SldsComponentState.success:
        return _TabStyle(
            background: c.surfacePage,
            foreground: c.success,
            border: c.success);
      case SldsComponentState.focus:
        return _TabStyle(
            background: c.surfacePage,
            foreground: c.textPrimary,
            border: c.focusRing);
      case SldsComponentState.hover:
        return _TabStyle(
            background: c.surfaceCard,
            foreground: c.textPrimary,
            border: c.borderDecorative);
      case SldsComponentState.active:
        // Figma's active tab is the light surface pill with a dark label and a
        // subtle raised shadow — not a solid gold fill.
        return _TabStyle(
            background: c.surfacePage,
            foreground: c.textPrimary,
            border: transparent);
      case SldsComponentState.loading:
        return _TabStyle(
            background: c.badgePendingBackground,
            foreground: c.badgePendingText,
            border: c.badgePendingText);
      case SldsComponentState.empty:
        return _TabStyle(
            background: c.surfaceHover,
            foreground: c.textTertiary,
            border: c.borderDecorative);
      case SldsComponentState.defaultState:
        // Figma's tab label color is constant across selected/unselected —
        // only the pill fill and shadow change.
        return _TabStyle(
          background: selected ? c.surfacePage : transparent,
          foreground: c.textPrimary,
          border: transparent,
        );
    }
  }
}
