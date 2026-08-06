import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Confirmation Dialog (`1165:1272`, 462x192) — the wider confirmation
/// used on desktop surfaces.
///
/// Distinct from [SldsDialog] and `SldsAlertDialog` in the design source; see
/// [SldsDialog] for when to reach for each.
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
      child: Align(
        alignment: Alignment.topLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 462),
          child: SizedBox(
            height: 192,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              decoration: BoxDecoration(
                color: tokens.colors.surfaceCard,
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radius3xl),
                boxShadow: [
                  BoxShadow(
                    color: tokens.colors.shadowColor.withAlpha(31),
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
                    locale: Localizations.maybeLocaleOf(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tokens.typography.desktopTitle1.copyWith(
                      color: tokens.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    locale: Localizations.maybeLocaleOf(context),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: tokens.typography.body2.copyWith(
                      color: tokens.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 36,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (cancelAction != null) cancelAction!,
                            if (cancelAction != null) const SizedBox(width: 8),
                            confirmAction,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
