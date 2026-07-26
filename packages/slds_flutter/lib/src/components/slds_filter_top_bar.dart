import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// A controlled top-bar filter button from Figma `1164:7122`.
class SldsFilterTopBarItem {
  /// Creates a top-bar filter item.
  const SldsFilterTopBarItem({
    required this.label,
    required this.onPressed,
    this.selected = false,
    this.count,
    this.semanticLabel,
  });

  /// Localized filter name.
  final String label;

  /// Opens or focuses the associated filter.
  final VoidCallback onPressed;

  /// Figma's gold active treatment.
  final bool selected;

  /// Optional selected-option count.
  final int? count;

  /// Optional accessible name.
  final String? semanticLabel;
}

/// Responsive horizontal filter toolbar from Figma `1164:7122`.
///
/// It wraps on a narrow viewport rather than preserving Figma's wide desktop
/// strip width, keeping every action reachable on phones.
class SldsFilterTopBar extends StatelessWidget {
  /// Creates a filter top bar.
  const SldsFilterTopBar({
    super.key,
    required this.items,
    required this.allFiltersLabel,
    required this.resetLabel,
    required this.onAllFilters,
    required this.onReset,
  });

  /// Filter buttons in display order.
  final List<SldsFilterTopBarItem> items;

  /// Localized label for opening all filters.
  final String allFiltersLabel;

  /// Localized label for resetting all filters.
  final String resetLabel;

  /// Opens the full filters surface.
  final VoidCallback onAllFilters;

  /// Clears all application-controlled filters.
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      final availableWidth = constraints.hasBoundedWidth
          ? constraints.maxWidth - (tokens.dimensions.space12 * 2)
          : double.infinity;
      return Material(
        color: tokens.colors.surfaceCard,
        child: Padding(
          padding: EdgeInsets.all(tokens.dimensions.space12),
          child: Wrap(
            spacing: tokens.dimensions.space8,
            runSpacing: tokens.dimensions.space8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final item in items)
                _FilterChip(item: item, maxWidth: availableWidth),
              Container(
                height: 24,
                width: 1,
                color: tokens.colors.borderDefault,
                margin:
                    EdgeInsets.symmetric(horizontal: tokens.dimensions.space8),
              ),
              _PillButton(
                label: allFiltersLabel,
                onPressed: onAllFilters,
                semanticLabel: allFiltersLabel,
              ),
              TextButton(
                onPressed: onReset,
                style: TextButton.styleFrom(
                  foregroundColor: tokens.colors.textPrimary,
                  minimumSize: const Size(0, 32),
                  padding: EdgeInsets.symmetric(
                      horizontal: tokens.dimensions.space4),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(resetLabel, style: tokens.typography.body1),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.item, required this.maxWidth});
  final SldsFilterTopBarItem item;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      selected: item.selected,
      label: item.semanticLabel ?? item.label,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Material(
          color: item.selected
              ? tokens.colors.buttonPrimaryBackground
              : tokens.colors.surfaceCard,
          borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
          child: InkWell(
            onTap: item.onPressed,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
            child: Container(
              constraints: const BoxConstraints(minHeight: 32),
              padding: EdgeInsets.symmetric(
                horizontal: tokens.dimensions.space12,
                vertical: tokens.dimensions.space4,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: item.selected
                      ? tokens.colors.buttonPrimaryBackground
                      : tokens.colors.borderDefault,
                ),
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radius3xl),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Flexible(
                  child: Text(
                    item.label,
                    overflow: TextOverflow.ellipsis,
                    style: tokens.typography.body2,
                  ),
                ),
                if (item.count != null) ...[
                  SizedBox(width: tokens.dimensions.space4),
                  Container(
                    constraints:
                        const BoxConstraints(minWidth: 20, minHeight: 20),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      color: tokens.colors.surfaceCard,
                      shape: BoxShape.circle,
                    ),
                    child:
                        Text('${item.count}', style: tokens.typography.body2),
                  ),
                ],
                SizedBox(width: tokens.dimensions.space4),
                const Icon(Icons.keyboard_arrow_down, size: 16),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.onPressed,
    required this.semanticLabel,
  });
  final String label;
  final VoidCallback onPressed;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: tokens.colors.surfaceCard,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
          child: Container(
            constraints: const BoxConstraints(minHeight: 32),
            padding:
                EdgeInsets.symmetric(horizontal: tokens.dimensions.space12),
            decoration: BoxDecoration(
              border: Border.all(color: tokens.colors.borderDefault),
              borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
            ),
            alignment: Alignment.center,
            child: Text(label, style: tokens.typography.body2),
          ),
        ),
      ),
    );
  }
}
