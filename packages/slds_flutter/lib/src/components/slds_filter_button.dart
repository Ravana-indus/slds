import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Controlled filter-chip button from Figma `1163:6045`.
class SldsFilterButton extends StatelessWidget {
  /// Creates a filter button.
  const SldsFilterButton({
    super.key,
    required this.label,
    required this.selected,
    this.count,
    this.showIcon = true,
    this.onPressed,
    this.semanticLabel,
  });

  /// Localized filter label.
  final String label;

  /// Selected state.
  final bool selected;

  /// Optional selected-item count.
  final int? count;

  /// Whether to render Figma's caret.
  final bool showIcon;

  /// Invoked on activation.
  final VoidCallback? onPressed;

  /// Optional accessible label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: onPressed != null,
      selected: selected,
      label: semanticLabel ?? label,
      child: Material(
        color: selected
            ? tokens.colors.buttonPrimaryBackground
            : tokens.colors.surfaceCard,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
          child: Container(
            constraints: const BoxConstraints(minHeight: 32),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(
                color: selected
                    ? tokens.colors.buttonPrimaryBackground
                    : tokens.colors.borderDefault,
              ),
              borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(label,
                  style: tokens.typography.body2
                      .copyWith(color: tokens.colors.textPrimary)),
              if (selected && count != null) ...[
                const SizedBox(width: 4),
                Container(
                  constraints:
                      const BoxConstraints(minWidth: 20, minHeight: 20),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                      color: tokens.colors.surfaceCard, shape: BoxShape.circle),
                  child: Text('$count',
                      style: tokens.typography.body2
                          .copyWith(color: tokens.colors.textPrimary)),
                ),
              ],
              if (showIcon) ...[
                const SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_down,
                    size: 16, color: tokens.colors.textPrimary),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}
