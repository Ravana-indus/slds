import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// SLDS pagination control.
class SldsPagination extends StatelessWidget {
  /// Creates an SLDS pagination control.
  const SldsPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onPageChanged,
    this.state,
  });

  /// Current one-based page.
  final int currentPage;

  /// Total pages.
  final int totalPages;

  /// Page change callback.
  final ValueChanged<int>? onPageChanged;

  /// Optional forced visual state.
  final SldsComponentState? state;

  @override
  Widget build(BuildContext context) {
    final safeTotal = totalPages <= 0 ? 1 : totalPages;
    final safeCurrent = currentPage.clamp(1, safeTotal).toInt();
    final disabled = onPageChanged == null ||
        sldsStateIsDisabled(
          state ?? SldsComponentState.defaultState,
        );
    final pages = _visiblePages(safeCurrent, safeTotal);

    return Semantics(
      container: true,
      label: 'Pagination',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PageButton(
            icon: Icons.chevron_left,
            label: 'Previous page',
            selected: false,
            disabled: disabled || safeCurrent == 1,
            state: state,
            onTap: () => onPageChanged?.call(safeCurrent - 1),
          ),
          for (final page in pages) ...[
            SizedBox(width: context.slds.dimensions.space4),
            _PageButton(
              label: '$page',
              selected: page == safeCurrent,
              disabled: disabled,
              state: state,
              onTap: () => onPageChanged?.call(page),
            ),
          ],
          SizedBox(width: context.slds.dimensions.space4),
          _PageButton(
            icon: Icons.chevron_right,
            label: 'Next page',
            selected: false,
            disabled: disabled || safeCurrent == safeTotal,
            state: state,
            onTap: () => onPageChanged?.call(safeCurrent + 1),
          ),
        ],
      ),
    );
  }

  List<int> _visiblePages(int current, int total) {
    if (total <= 5) {
      return [for (var page = 1; page <= total; page++) page];
    }
    final start =
        current <= 3 ? 1 : (current >= total - 2 ? total - 4 : current - 2);
    return [for (var page = start; page < start + 5; page++) page];
  }
}

class _PageButton extends StatelessWidget {
  const _PageButton({
    required this.label,
    required this.selected,
    required this.disabled,
    required this.state,
    required this.onTap,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final bool disabled;
  final SldsComponentState? state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final style = _PageStyle.resolve(
      context,
      selected,
      disabled ? SldsComponentState.disabled : state,
    );
    return Semantics(
      button: true,
      selected: selected,
      enabled: !disabled,
      label: label,
      child: GestureDetector(
        onTap: disabled ? null : onTap,
        child: Container(
          width: tokens.dimensions.paginationItemSize,
          height: tokens.dimensions.paginationItemSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
            border: Border.all(color: style.border),
            boxShadow: state == SldsComponentState.focus
                ? sldsFocusRing(tokens)
                : null,
          ),
          child: icon == null
              ? Text(
                  label,
                  style: tokens.typography.body1.copyWith(
                    color: style.foreground,
                  ),
                )
              : Icon(icon,
                  size: tokens.dimensions.iconSizeMedium,
                  color: style.foreground),
        ),
      ),
    );
  }
}

class _PageStyle {
  const _PageStyle({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;

  static _PageStyle resolve(
    BuildContext context,
    bool selected,
    SldsComponentState? state,
  ) {
    final c = context.slds.colors;
    switch (state) {
      case SldsComponentState.disabled:
        return _PageStyle(
          background: c.disabledBackground,
          foreground: c.disabledForeground,
          border: c.disabledBackground,
        );
      case SldsComponentState.error:
        return _PageStyle(
            background: c.badgeErrorBackground,
            foreground: c.error,
            border: c.error);
      case SldsComponentState.success:
        return _PageStyle(
            background: c.badgeSuccessBackground,
            foreground: c.success,
            border: c.success);
      case SldsComponentState.loading:
        return _PageStyle(
            background: c.badgePendingBackground,
            foreground: c.badgePendingText,
            border: c.badgePendingText);
      case SldsComponentState.focus:
        return _PageStyle(
            background: c.surfaceCard,
            foreground: c.textPrimary,
            border: c.focusRing);
      case SldsComponentState.hover:
      case SldsComponentState.empty:
        return _PageStyle(
            background: c.surfaceHover,
            foreground: c.textPrimary,
            border: c.borderDecorative);
      case SldsComponentState.active:
        return _PageStyle(
            background: c.buttonPrimaryBackground,
            foreground: c.buttonPrimaryLabel,
            border: c.buttonPrimaryBackground);
      case SldsComponentState.defaultState:
      case null:
        return _PageStyle(
          background: selected ? c.buttonPrimaryBackground : c.surfaceCard,
          foreground: selected ? c.buttonPrimaryLabel : c.textPrimary,
          border: selected ? c.buttonPrimaryBackground : c.borderDecorative,
        );
    }
  }
}
