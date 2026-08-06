import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// The Figma Icon Card variants.
enum SldsIconCardVariant { defaultCard, quickAction, featuredServices }

/// Figma-backed Icon Card with responsive parent constraints.
class SldsIconCard extends StatelessWidget {
  const SldsIconCard(
      {super.key,
      required this.title,
      this.description,
      this.icon,
      this.variant = SldsIconCardVariant.defaultCard,
      this.isNew = false,
      this.newBadgeLabel,
      this.semanticLabel,
      this.onTap});
  final String title;
  final String? description;
  final Widget? icon;
  final SldsIconCardVariant variant;
  final bool isNew;

  /// Localized "new" flag copy. Required whenever [isNew] is set, so the badge
  /// is never a hardcoded English string.
  final String? newBadgeLabel;

  /// Accessible name for the tile; defaults to the title and description.
  final String? semanticLabel;

  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final t = context.slds;
    final quick = variant == SldsIconCardVariant.quickAction;
    final featured = variant == SldsIconCardVariant.featuredServices;
    final iconSize = quick
        ? 40.0
        : featured
            ? 48.0
            : 64.0;
    // InkWell contributes the button role and tap action; the Semantics
    // wrapper supplies a single accessible name in place of the inner Text
    // nodes, so the tile is announced once rather than field by field.
    return Semantics(
      label: semanticLabel ??
          (description == null ? title : '$title. $description'),
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(featured || quick ? 16 : 12),
        child: Container(
            constraints: BoxConstraints(
                maxWidth: featured
                    ? 240
                    : quick
                        ? 96
                        : 150,
                minHeight: quick ? 96 : 0),
            padding: quick || featured
                ? EdgeInsets.all(quick ? 20 : 16)
                : const EdgeInsets.fromLTRB(12, 12, 12, 8),
            decoration: BoxDecoration(
                color: t.colors.surfaceCard,
                border: Border.all(color: t.colors.cardBorder),
                borderRadius:
                    BorderRadius.circular(featured || quick ? 16 : 12)),
            child: Stack(children: [
              Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: quick
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    if (!quick) ...[
                      Text(title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: t.typography.body1
                              .copyWith(color: t.colors.textPrimary)),
                      if (description != null)
                        Text(description!,
                            maxLines: featured ? 2 : 1,
                            overflow: TextOverflow.ellipsis,
                            style: t.typography.caption1
                                .copyWith(color: t.colors.textSecondary)),
                      const SizedBox(height: 8)
                    ],
                    SizedBox.square(
                        dimension: iconSize,
                        child: icon ??
                            Icon(Icons.apps_outlined, size: iconSize * .55)),
                    if (quick)
                      Text(title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: t.typography.caption1),
                  ]),
              if (quick && isNew && newBadgeLabel != null)
                Positioned(top: -20, left: 18, child: Text(newBadgeLabel!))
            ])),
      ),
    );
  }
}
