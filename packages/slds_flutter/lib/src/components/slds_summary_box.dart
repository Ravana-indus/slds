import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Summary Box variants.
enum SldsSummaryBoxVariant {
  /// Displays the title icon.
  withIcon,

  /// Displays the title without an icon.
  withoutIcon,
}

/// An informational summary box based on the SLDS Figma component.
class SldsSummaryBox extends StatelessWidget {
  /// Creates a summary box.
  const SldsSummaryBox({
    super.key,
    required this.title,
    required this.message,
    this.variant = SldsSummaryBoxVariant.withIcon,
    this.icon,
    this.semanticLabel,
  });

  /// Notice heading.
  final String title;

  /// Notice body.
  final String message;

  /// Figma `Property 1` variant.
  final SldsSummaryBoxVariant variant;

  /// Optional replacement for the Figma warning icon.
  final Widget? icon;

  /// Optional accessible name for the complete notice.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final titleIcon = icon ??
        Icon(
          Icons.warning_amber_outlined,
          color: tokens.colors.summaryBoxAccent,
          size: 24,
        );
    return Semantics(
      label: semanticLabel ?? '$title. $message',
      container: true,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 840),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
        decoration: BoxDecoration(
          color: tokens.colors.surfaceCard,
          border: Border.all(color: tokens.colors.summaryBoxAccent, width: 3),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (variant == SldsSummaryBoxVariant.withIcon) ...[
                  titleIcon,
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    title,
                    style: tokens.typography.heading4.copyWith(
                      color: tokens.colors.summaryBoxAccent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: tokens.typography.body2.copyWith(
                color: tokens.colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
