import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Confirmation Dialog composition with caller-owned actions.
class SldsConfirmationDialog extends StatelessWidget {
  /// Creates a confirmation dialog.
  const SldsConfirmationDialog({
    super.key,
    required this.title,
    required this.description,
    required this.confirmAction,
    this.cancelAction,
    this.semanticLabel,
  });

  /// Localized question or confirmation heading.
  final String title;

  /// Localized supporting explanation.
  final String description;

  /// Primary caller-owned confirmation control.
  final Widget confirmAction;

  /// Optional caller-owned cancellation control.
  final Widget? cancelAction;

  /// Optional accessible dialog name.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? title,
      container: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 462),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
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
                style: tokens.typography.desktopTitle1.copyWith(
                  color: tokens.colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: tokens.typography.body2.copyWith(
                  color: tokens.colors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              Align(
                alignment: Alignment.centerRight,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.end,
                  children: [
                    if (cancelAction != null) cancelAction!,
                    confirmAction,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
