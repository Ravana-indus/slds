import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';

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
    return LayoutBuilder(builder: (context, constraints) {
      final referenceWidth = minimal ? 167.0 : 300.0;
      final resolvedWidth = constraints.hasBoundedWidth
          ? referenceWidth.clamp(0.0, constraints.maxWidth).toDouble()
          : referenceWidth;
      final titleStyle = (minimal
              ? tokens.typography.caption1.copyWith(
                  height: 18 / 12,
                  letterSpacing: 0.2,
                )
              : tokens.typography.body1.copyWith(
                  height: 26 / 16,
                ))
          .copyWith(
        color:
            minimal ? tokens.colors.textSecondary : tokens.colors.textPrimary,
      );
      final descriptionStyle = tokens.typography.caption1.copyWith(
        color: tokens.colors.textSecondary,
        height: 18 / 12,
        letterSpacing: 0.2,
      );
      return Semantics(
        label: semanticLabel ?? title,
        container: true,
        child: SizedBox(
          width: resolvedWidth,
          child: SizedBox(
            height: minimal
                ? 42
                : advance
                    ? 164
                    : 108,
            child: _content(
              tokens,
              titleStyle,
              descriptionStyle,
              minimal: minimal,
              advance: advance,
            ),
          ),
        ),
      );
    });
  }

  Widget _content(
    SldsTokenSet tokens,
    TextStyle titleStyle,
    TextStyle descriptionStyle, {
    required bool minimal,
    required bool advance,
  }) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: tokens.colors.surfaceCard,
          borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
          boxShadow: [
            BoxShadow(
              color: tokens.colors.textPrimary.withAlpha(31),
              blurRadius: tokens.dimensions.elevationBlur,
              offset: const Offset(0, 10),
              spreadRadius: tokens.dimensions.elevationSpread,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: titleStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (!minimal && description != null) ...[
              const SizedBox(height: 4),
              Text(
                description!,
                style: descriptionStyle,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (advance &&
                (secondaryAction != null || primaryAction != null)) ...[
              const SizedBox(height: 20),
              SizedBox(
                height: 36,
                child: Row(
                  children: [
                    if (secondaryAction != null)
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: secondaryAction!,
                        ),
                      ),
                    if (secondaryAction != null && primaryAction != null)
                      const SizedBox(width: 8),
                    if (primaryAction != null)
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: primaryAction!,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
}
