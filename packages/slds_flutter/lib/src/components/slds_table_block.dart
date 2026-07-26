import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// The two Figma Table Block treatments.
enum SldsTableBlockType {
  /// A compact sortable column header.
  header,

  /// A secondary-label table cell.
  cell,
}

/// A responsive table header or cell building block from SLDS Figma.
///
/// It intentionally does not impose the 200dp design-artboard width. Place it
/// in a Flex, Table, or horizontally-scrollable data grid according to the
/// available application layout.
class SldsTableBlock extends StatelessWidget {
  /// Creates a table block.
  const SldsTableBlock({
    super.key,
    required this.label,
    required this.type,
    this.showIconContainer = true,
    this.onPressed,
    this.semanticLabel,
  });

  /// Header or cell label.
  final String label;

  /// Figma `Type` property.
  final SldsTableBlockType type;

  /// Figma `showIconContainer` property for headers.
  final bool showIconContainer;

  /// Optional sort/filter action for a header.
  final VoidCallback? onPressed;

  /// Optional accessible name.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final isHeader = type == SldsTableBlockType.header;
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: isHeader
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: tokens.typography.caption1.copyWith(
                    color: tokens.colors.textPrimary,
                  ),
                ),
                if (showIconContainer) ...[
                  const SizedBox(width: 8),
                  Icon(
                    Icons.filter_alt_outlined,
                    size: 14,
                    color: tokens.colors.textPrimary,
                  ),
                ],
              ],
            )
          : Text(
              label,
              style: tokens.typography.caption2.copyWith(
                color: tokens.colors.textSecondary,
              ),
            ),
    );
    return Semantics(
      button: isHeader && onPressed != null,
      label: semanticLabel ?? label,
      child: InkWell(
        onTap: isHeader ? onPressed : null,
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 42),
          alignment: isHeader ? Alignment.centerLeft : Alignment.topLeft,
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            border: Border(
              bottom: BorderSide(color: tokens.colors.disabledBackground),
            ),
          ),
          child: content,
        ),
      ),
    );
  }
}
