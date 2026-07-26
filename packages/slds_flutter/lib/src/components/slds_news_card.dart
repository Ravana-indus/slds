import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma News Card variants.
enum SldsNewsCardVariant {
  /// Includes the supporting description copy.
  withDescription,

  /// Shows only image and headline.
  withoutDescription,
}

/// A responsive news/article preview matching the SLDS News Card component.
class SldsNewsCard extends StatelessWidget {
  /// Creates a news card.
  const SldsNewsCard({
    super.key,
    required this.title,
    this.description,
    this.image,
    this.variant = SldsNewsCardVariant.withDescription,
    this.semanticLabel,
  });

  /// Article headline.
  final String title;

  /// Supporting copy. Required by the `withDescription` visual contract.
  final String? description;

  /// Article image. A neutral token placeholder is shown when omitted.
  final Widget? image;

  /// Figma `Property 1` variant.
  final SldsNewsCardVariant variant;

  /// Optional accessible name for the article preview.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? title,
      container: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 384),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 384 / 260,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
                child: image ??
                    ColoredBox(color: tokens.colors.disabledForeground),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: tokens.typography.desktopTitle1.copyWith(
                color: tokens.colors.textPrimary,
              ),
            ),
            if (variant == SldsNewsCardVariant.withDescription &&
                description != null) ...[
              const SizedBox(height: 8),
              Text(
                description!,
                style: tokens.typography.body1.copyWith(
                  color: tokens.colors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
