import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Alert Dialog (`430:4660`, 300x152) — a blocking choice with an
/// optional decline path.
///
/// Distinct from [SldsDialog] and `SldsConfirmationDialog` in the design
/// source; see [SldsDialog] for when to reach for each.
class SldsAlertDialog extends StatelessWidget {
  /// Creates an alert dialog.
  const SldsAlertDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmAction,
    this.declineAction,
    this.cancelAction,
  });

  /// Dialog title from Figma `430:4660`.
  final String title;

  /// Supporting message, constrained to the source's two-line region.
  final String message;

  /// Primary caller-owned confirmation action.
  final Widget confirmAction;

  /// Optional caller-owned declining action.
  final Widget? declineAction;

  /// Optional legacy cancellation action.
  final Widget? cancelAction;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: title,
      container: true,
      child: Align(
        alignment: Alignment.topLeft,
        child: LayoutBuilder(builder: (context, constraints) {
          // The Figma dialog is 300x152, but the parent is always the final
          // bound so the dialog never overflows a narrow phone, and its height
          // is a minimum so localized copy can grow it.
          const referenceWidth = 300.0;
          final width = constraints.hasBoundedWidth
              ? referenceWidth.clamp(0.0, constraints.maxWidth).toDouble()
              : referenceWidth;
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: width,
              minWidth: width,
              minHeight: MediaQuery.textScalerOf(context).scale(152),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: tokens.colors.surfaceCard,
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radius2xl),
                boxShadow: [
                  BoxShadow(
                    color: tokens.colors.shadowColor.withAlpha(
                      tokens.dimensions.elevationAlpha,
                    ),
                    blurRadius: tokens.dimensions.elevationBlur,
                    offset: Offset(0, tokens.dimensions.elevationOffsetY),
                    spreadRadius: tokens.dimensions.elevationSpread,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: tokens.typography.desktopTitle1.copyWith(
                      color: tokens.colors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    message,
                    style: tokens.typography.body2.copyWith(
                      color: tokens.colors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 36,
                    width: double.infinity,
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
                            if (declineAction != null) declineAction!,
                            if (declineAction != null) const SizedBox(width: 8),
                            confirmAction,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
