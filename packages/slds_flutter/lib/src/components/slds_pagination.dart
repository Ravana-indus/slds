import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// SLDS pagination control.
enum SldsPaginationType {
  /// Compact pagination with only previous, page, and next actions.
  withoutCounter,

  /// Full pagination with the optional item count and page-size controls.
  withCounter,

  /// Full pagination positioned near the first page.
  withCounterStart,

  /// Full pagination positioned in the middle of a long result set.
  withCounterMiddle,

  /// Full pagination positioned near the final page.
  withCounterEnd,
}

class SldsPagination extends StatelessWidget {
  /// Creates an SLDS pagination control.
  const SldsPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onPageChanged,
    this.state,
    this.semanticLabel,
    this.previousPageSemanticLabel,
    this.nextPageSemanticLabel,
    this.pageSemanticLabelBuilder,
    this.firstPageSemanticLabel,
    this.lastPageSemanticLabel,
    this.type = SldsPaginationType.withoutCounter,
    this.itemRangeLabel,
    this.itemsPerPageLabel,
    this.pageSize,
    this.pageSizeOptions = const [],
    this.onPageSizeChanged,
    this.width,
  });

  /// Current one-based page.
  final int currentPage;

  /// Total pages.
  final int totalPages;

  /// Page change callback.
  final ValueChanged<int>? onPageChanged;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Localized accessible name for the pagination landmark.
  final String? semanticLabel;

  /// Localized accessible name for the previous-page action.
  final String? previousPageSemanticLabel;

  /// Localized accessible name for the next-page action.
  final String? nextPageSemanticLabel;

  /// Builds a localized accessible name for a numbered page action.
  final String Function(int page)? pageSemanticLabelBuilder;

  /// Localized accessible name for the first-page action.
  final String? firstPageSemanticLabel;

  /// Localized accessible name for the last-page action.
  final String? lastPageSemanticLabel;

  /// Figma pagination layout to render.
  final SldsPaginationType type;

  /// Localized result range, for example supplied by the host application.
  final String? itemRangeLabel;

  /// Localized label shown beside the page-size selector.
  final String? itemsPerPageLabel;

  /// Currently selected page size.
  final int? pageSize;

  /// Available page-size choices. Leave empty to omit the selector.
  final List<int> pageSizeOptions;

  /// Invoked when the page-size selection changes.
  final ValueChanged<int>? onPageSizeChanged;

  /// Optional responsive width constraint. By default it uses its parent width.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final safeTotal = totalPages <= 0 ? 1 : totalPages;
    final safeCurrent = currentPage.clamp(1, safeTotal).toInt();
    final disabled = onPageChanged == null ||
        sldsStateIsDisabled(
          state ?? SldsComponentState.defaultState,
        );
    final pages = _pageItems(safeCurrent, safeTotal);
    final hasBoundaryControls = switch (type) {
      SldsPaginationType.withCounterStart ||
      SldsPaginationType.withCounterMiddle ||
      SldsPaginationType.withCounterEnd =>
        true,
      SldsPaginationType.withoutCounter ||
      SldsPaginationType.withCounter =>
        false,
    };
    final pager = Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: context.slds.dimensions.space12,
      runSpacing: context.slds.dimensions.space12,
      children: [
        if (hasBoundaryControls)
          _PageButton(
            icon: Icons.first_page,
            label: '',
            semanticLabel: firstPageSemanticLabel,
            selected: false,
            disabled: disabled || safeCurrent == 1,
            state: state,
            onTap: () => onPageChanged?.call(1),
          ),
        _PageButton(
          icon: Icons.chevron_left,
          label: '',
          semanticLabel: previousPageSemanticLabel,
          selected: false,
          disabled: disabled || safeCurrent == 1,
          state: state,
          onTap: () => onPageChanged?.call(safeCurrent - 1),
        ),
        for (final item in pages)
          item == null
              ? _Ellipsis(color: context.slds.colors.textPrimary)
              : _PageButton(
                  label: '$item',
                  semanticLabel: pageSemanticLabelBuilder?.call(item),
                  selected: item == safeCurrent,
                  disabled: disabled,
                  state: state,
                  onTap: () => onPageChanged?.call(item),
                ),
        if (hasBoundaryControls)
          _PageButton(
            icon: Icons.last_page,
            label: '',
            semanticLabel: lastPageSemanticLabel,
            selected: false,
            disabled: disabled || safeCurrent == safeTotal,
            state: state,
            onTap: () => onPageChanged?.call(safeTotal),
          ),
        _PageButton(
          icon: Icons.chevron_right,
          label: '',
          semanticLabel: nextPageSemanticLabel,
          selected: false,
          disabled: disabled || safeCurrent == safeTotal,
          state: state,
          onTap: () => onPageChanged?.call(safeCurrent + 1),
        ),
      ],
    );

    return Semantics(
      container: true,
      label: semanticLabel,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final resolvedWidth = width ?? constraints.maxWidth;
          final hasMeta = type == SldsPaginationType.withCounter &&
              (itemRangeLabel != null ||
                  (itemsPerPageLabel != null && pageSizeOptions.isNotEmpty));
          final metadata = _PaginationMetadata(
            itemRangeLabel: itemRangeLabel,
            itemsPerPageLabel: itemsPerPageLabel,
            pageSize: pageSize,
            pageSizeOptions: pageSizeOptions,
            onPageSizeChanged: onPageSizeChanged,
          );
          final content = hasMeta && resolvedWidth >= 720
              ? Row(
                  children: [
                    Expanded(
                        child: Align(
                            alignment: Alignment.centerLeft,
                            child: metadata.range)),
                    Expanded(child: pager),
                    Expanded(
                        child: Align(
                            alignment: Alignment.centerRight,
                            child: metadata.selector)),
                  ],
                )
              : hasMeta
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [metadata, pager],
                    )
                  : Align(alignment: Alignment.center, child: pager);
          return SizedBox(
            width: resolvedWidth.isFinite ? resolvedWidth : null,
            height: hasMeta ? null : 68,
            child: content,
          );
        },
      ),
    );
  }

  List<int?> _pageItems(int current, int total) {
    if (type == SldsPaginationType.withoutCounter || total <= 5) {
      return [for (var page = 1; page <= total && page <= 4; page++) page];
    }
    switch (type) {
      case SldsPaginationType.withCounterEnd:
        return [
          1,
          null,
          for (var page = total - 3; page <= total; page++) page
        ];
      case SldsPaginationType.withCounterMiddle:
        return [1, null, current - 1, current, current + 1, null, total];
      case SldsPaginationType.withCounter:
      case SldsPaginationType.withCounterStart:
        return [1, 2, 3, 4, null, total];
      case SldsPaginationType.withoutCounter:
        return const [];
    }
  }
}

class _PaginationMetadata extends StatelessWidget {
  const _PaginationMetadata({
    required this.itemRangeLabel,
    required this.itemsPerPageLabel,
    required this.pageSize,
    required this.pageSizeOptions,
    required this.onPageSizeChanged,
  });

  final String? itemRangeLabel;
  final String? itemsPerPageLabel;
  final int? pageSize;
  final List<int> pageSizeOptions;
  final ValueChanged<int>? onPageSizeChanged;

  Widget get range =>
      itemRangeLabel == null ? const SizedBox() : Text(itemRangeLabel!);

  Widget get selector => itemsPerPageLabel == null || pageSizeOptions.isEmpty
      ? const SizedBox()
      : _PageSizeSelector(
          label: itemsPerPageLabel!,
          value: pageSize ?? pageSizeOptions.first,
          options: pageSizeOptions,
          onChanged: onPageSizeChanged,
        );

  @override
  Widget build(BuildContext context) => Wrap(
        alignment: WrapAlignment.center,
        spacing: context.slds.dimensions.space4,
        runSpacing: context.slds.dimensions.space4,
        children: [range, selector],
      );
}

class _PageSizeSelector extends StatelessWidget {
  const _PageSizeSelector(
      {required this.label,
      required this.value,
      required this.options,
      this.onChanged});

  final String label;
  final int value;
  final List<int> options;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: context.slds.dimensions.space2,
        children: [
          DropdownButton<int>(
            value: options.contains(value) ? value : options.first,
            items: [
              for (final option in options)
                DropdownMenuItem(value: option, child: Text('$option'))
            ],
            onChanged: onChanged == null
                ? null
                : (value) {
                    if (value != null) onChanged!(value);
                  },
          ),
          Text(label),
        ],
      );
}

class _Ellipsis extends StatelessWidget {
  const _Ellipsis({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: context.slds.dimensions.paginationItemSize,
        height: context.slds.dimensions.paginationItemSize,
        child: Center(
            child: Text('…',
                style: context.slds.typography.body1.copyWith(color: color))),
      );
}

class _PageButton extends StatelessWidget {
  const _PageButton({
    required this.label,
    required this.selected,
    required this.disabled,
    required this.state,
    required this.onTap,
    this.icon,
    this.semanticLabel,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final bool disabled;
  final SldsComponentState? state;
  final VoidCallback onTap;
  final String? semanticLabel;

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
      label: semanticLabel ?? label,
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
            border: c.buttonSecondaryBorder);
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
          border: selected ? c.buttonPrimaryBackground : c.buttonSecondaryBorder,
        );
    }
  }
}
