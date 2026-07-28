import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma states for Breadcrumb Blocks `956:3723`.
enum SldsBreadcrumbState { defaultState, current, disabled }

/// One controlled breadcrumb source item.
class SldsBreadcrumbItem {
  /// Creates a breadcrumb item.
  const SldsBreadcrumbItem({
    required this.label,
    this.state = SldsBreadcrumbState.defaultState,
    this.leading,
    this.trailing,
    this.onPressed,
    this.semanticLabel,
  });

  /// Localized visible label.
  final String label;

  /// Figma state.
  final SldsBreadcrumbState state;

  /// Optional caller-owned leading icon.
  final Widget? leading;

  /// Optional caller-owned trailing icon.
  final Widget? trailing;

  /// Activates a non-current breadcrumb.
  final VoidCallback? onPressed;

  /// Optional accessible label.
  final String? semanticLabel;
}

/// Responsive Figma breadcrumb collection built from [SldsBreadcrumbItem]s.
class SldsBreadcrumbs extends StatelessWidget {
  /// Creates a breadcrumb collection.
  const SldsBreadcrumbs({super.key, required this.items});

  /// Ordered application navigation hierarchy.
  final List<SldsBreadcrumbItem> items;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      container: true,
      child: Wrap(
        spacing: tokens.dimensions.space8,
        runSpacing: tokens.dimensions.space4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (var index = 0; index < items.length; index++) ...[
            _BreadcrumbBlock(item: items[index]),
            if (index < items.length - 1)
              SizedBox(
                width: 28,
                height: 28,
                child: Center(
                  child: Icon(Icons.chevron_right,
                      size: 16, color: tokens.colors.textTertiary),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _BreadcrumbBlock extends StatelessWidget {
  const _BreadcrumbBlock({required this.item});
  final SldsBreadcrumbItem item;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final disabled = item.state == SldsBreadcrumbState.disabled;
    final current = item.state == SldsBreadcrumbState.current;
    final foreground = disabled
        ? tokens.colors.disabledForeground
        : current
            ? tokens.colors.textPrimary
            : tokens.colors.textTertiary;
    final content = Row(mainAxisSize: MainAxisSize.min, children: [
      if (item.leading != null)
        SizedBox(
          width: 28,
          height: 28,
          child: Center(
            child: IconTheme.merge(
              data: IconThemeData(color: foreground, size: 16),
              child: SizedBox.square(
                dimension: 16,
                child: FittedBox(fit: BoxFit.contain, child: item.leading!),
              ),
            ),
          ),
        ),
      Text(item.label,
          style: tokens.typography.body2.copyWith(color: foreground)),
      if (item.trailing != null) ...[
        SizedBox(width: tokens.dimensions.space8),
        SizedBox(
          width: 28,
          height: 28,
          child: Center(
            child: IconTheme.merge(
              data: IconThemeData(color: foreground, size: 16),
              child: SizedBox.square(
                dimension: 16,
                child: FittedBox(fit: BoxFit.contain, child: item.trailing!),
              ),
            ),
          ),
        ),
      ],
    ]);
    return Semantics(
      button: item.onPressed != null && !disabled && !current,
      selected: current,
      enabled: !disabled,
      label: item.semanticLabel ?? item.label,
      child: item.onPressed == null || disabled || current
          ? content
          : TextButton(
              onPressed: item.onPressed,
              style: TextButton.styleFrom(
                foregroundColor: foreground,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: content,
            ),
    );
  }
}
