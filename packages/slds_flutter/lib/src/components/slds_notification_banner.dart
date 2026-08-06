import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';

/// Figma Notification Banner feedback variants.
enum SldsNotificationBannerVariant { success, warning, error, info }

/// A dismissible, optional-action feedback banner from Figma `459:3243`.
class SldsNotificationBanner extends StatelessWidget {
  /// Creates a notification banner.
  const SldsNotificationBanner({
    super.key,
    required this.message,
    required this.variant,
    this.actionLabel,
    this.onAction,
    this.onDismiss,
    this.dismissTooltip,
    this.semanticLabel,
  });

  /// Localized feedback message.
  final String message;

  /// Figma `Property 1` variant.
  final SldsNotificationBannerVariant variant;

  /// Optional localized underlined action label.
  final String? actionLabel;

  /// Optional action callback.
  final VoidCallback? onAction;

  /// Optional dismissal callback. Omitting it hides the close control.
  final VoidCallback? onDismiss;

  /// Optional localized tooltip for the close control.
  final String? dismissTooltip;

  /// Optional accessible status name.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final style = _BannerStyle.of(tokens, variant);
    return Semantics(
      label: semanticLabel ?? message,
      liveRegion: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 452),
        child: Container(
          constraints: BoxConstraints(
              minHeight: MediaQuery.textScalerOf(context).scale(60)),
          padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
          decoration: BoxDecoration(
            color: style.background,
            border: Border.all(color: style.border),
            borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
            boxShadow: [
              BoxShadow(
                color: tokens.colors.shadowColor.withAlpha(31),
                blurRadius: 7.5,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(style.icon, size: 24, color: style.border),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: tokens.typography.body2.copyWith(color: style.text),
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(width: 8),
                TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: tokens.colors.textSecondary,
                    minimumSize: const Size(0, 24),
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    actionLabel!,
                    style: tokens.typography.compactLabel.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
              if (onDismiss != null) ...[
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.close),
                  iconSize: 16,
                  tooltip: dismissTooltip,
                  onPressed: onDismiss,
                  constraints:
                      const BoxConstraints.tightFor(width: 28, height: 28),
                  padding: EdgeInsets.zero,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BannerStyle {
  const _BannerStyle(this.background, this.border, this.text, this.icon);

  final Color background;
  final Color border;
  final Color text;
  final IconData icon;

  static _BannerStyle of(
          SldsTokenSet tokens, SldsNotificationBannerVariant variant) =>
      switch (variant) {
        SldsNotificationBannerVariant.success => _BannerStyle(
            tokens.colors.badgeSuccessBackground,
            tokens.colors.success,
            tokens.colors.textPrimary,
            Icons.check_circle,
          ),
        SldsNotificationBannerVariant.warning => _BannerStyle(
            tokens.colors.badgePendingBackground,
            tokens.colors.warning,
            tokens.colors.bannerWarningTitle,
            Icons.error,
          ),
        SldsNotificationBannerVariant.error => _BannerStyle(
            tokens.colors.badgeErrorBackground,
            tokens.colors.error,
            tokens.colors.textPrimary,
            Icons.cancel,
          ),
        SldsNotificationBannerVariant.info => _BannerStyle(
            tokens.colors.surfaceCard,
            tokens.colors.info,
            tokens.colors.textPrimary,
            Icons.info,
          ),
      };
}
