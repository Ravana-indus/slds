import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Popover variants.
enum SldsPopoverVariant { basic, minimal, advance }

/// Compact Figma Popover content. Position it with an app-owned overlay.
class SldsPopover extends StatelessWidget {
  /// Creates a popover.
  const SldsPopover({
    super.key,
    required this.title,
    this.description,
    this.variant = SldsPopoverVariant.basic,
    this.secondaryAction,
    this.primaryAction,
    this.semanticLabel,
  });

  /// Localized primary copy.
  final String title;

  /// Optional supporting copy for Basic and Advance variants.
  final String? description;

  /// Figma `Property 1` treatment.
  final SldsPopoverVariant variant;

  /// Optional caller-owned secondary action for Advance.
  final Widget? secondaryAction;

  /// Optional caller-owned primary action for Advance.
  final Widget? primaryAction;

  /// Optional accessible popover name.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final minimal = variant == SldsPopoverVariant.minimal;
    final advance = variant == SldsPopoverVariant.advance;
    return Semantics(
      label: semanticLabel ?? title,
      container: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
            boxShadow: [
              BoxShadow(
                color: tokens.colors.textPrimary.withAlpha(31),
                blurRadius: 7.5,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: (minimal
                        ? tokens.typography.caption1
                        : tokens.typography.body1)
                    .copyWith(
                  color: minimal
                      ? tokens.colors.textSecondary
                      : tokens.colors.textPrimary,
                ),
              ),
              if (!minimal && description != null) ...[
                const SizedBox(height: 4),
                Text(
                  description!,
                  style: tokens.typography.caption1.copyWith(
                    color: tokens.colors.textSecondary,
                  ),
                ),
              ],
              if (advance &&
                  (secondaryAction != null || primaryAction != null)) ...[
                const SizedBox(height: 20),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.end,
                  children: [
                    if (secondaryAction != null) secondaryAction!,
                    if (primaryAction != null) primaryAction!,
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
