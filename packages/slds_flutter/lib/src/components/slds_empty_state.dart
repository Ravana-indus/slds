import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Empty State layout with caller-supplied localized content and art.
class SldsEmptyState extends StatelessWidget {
  /// Creates an empty state.
  const SldsEmptyState({
    super.key,
    required this.illustration,
    required this.title,
    required this.description,
    this.action,
    this.semanticLabel,
  });

  /// The 180dp-tall empty-state illustration slot.
  final Widget illustration;

  /// Localized state title.
  final String title;

  /// Localized supporting copy.
  final String description;

  /// Optional caller-owned action, typically an [SldsButton].
  final Widget? action;

  /// Optional accessible name for the state.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? '$title. $description',
      container: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 361),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 216,
              height: 180,
              child: Center(
                child: FittedBox(fit: BoxFit.contain, child: illustration),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: tokens.typography.title1.copyWith(
                      color: tokens.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: tokens.typography.mobileCaption2.copyWith(
                      color: tokens.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (action != null) ...[
              const SizedBox(height: 24),
              Center(child: action),
            ],
          ],
        ),
      ),
    );
  }
}
