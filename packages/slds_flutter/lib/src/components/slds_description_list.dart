import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// A label/value pair rendered by [SldsDescriptionList].
class SldsDescriptionListItem {
  /// Creates a description-list item.
  const SldsDescriptionListItem({
    required this.term,
    required this.detail,
    this.detailColor,
  });

  /// The descriptive term shown in the left column.
  final String term;

  /// The associated value shown in the right column.
  final String detail;

  /// An optional semantic colour for the value, for example a success status.
  final Color? detailColor;
}

/// Figma-backed, responsive description list for concise record metadata.
///
/// Use it for short, related label/value facts. It keeps the Figma 1:2 column
/// relationship at every available width rather than fixing the 498dp source
/// frame width in application layouts.
class SldsDescriptionList extends StatelessWidget {
  /// Creates a description list.
  const SldsDescriptionList({
    super.key,
    required this.title,
    required this.items,
    this.semanticLabel,
  });

  /// Heading shown above the descriptions.
  final String title;

  /// Ordered list of terms and details.
  final List<SldsDescriptionListItem> items;

  /// Optional accessible name for the complete list.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel,
      container: semanticLabel != null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 498),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: tokens.typography.title1.copyWith(
                  color: tokens.colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              for (var index = 0; index < items.length; index++)
                _DescriptionRow(
                  item: items[index],
                  hasDivider: index < items.length - 1,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DescriptionRow extends StatelessWidget {
  const _DescriptionRow({required this.item, required this.hasDivider});

  final SldsDescriptionListItem item;
  final bool hasDivider;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final textStyle = tokens.typography.body1;
    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: hasDivider
          ? BoxDecoration(
              border: Border(
                bottom: BorderSide(color: tokens.colors.borderDefault),
              ),
            )
          : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              item.term,
              style: textStyle.copyWith(color: tokens.colors.textSecondary),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.only(left: 40),
              child: Text(
                item.detail,
                textAlign: TextAlign.end,
                style: textStyle.copyWith(
                  color: item.detailColor ?? tokens.colors.textPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
