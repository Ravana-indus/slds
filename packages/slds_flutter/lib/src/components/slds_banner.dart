import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';

/// Figma Banner variants from source node `1025:34665`.
enum SldsBannerVariant { defaultState, warning, error, success, information }

/// Site-level SLDS Banner, distinct from an in-app notification banner.
class SldsBanner extends StatelessWidget {
  /// Creates a Figma-backed Banner.
  const SldsBanner({
    super.key,
    required this.message,
    required this.variant,
    this.leading,
    this.width,
    this.semanticLabel,
  });

  /// Localized one-line banner content.
  final String message;

  /// Figma source variant.
  final SldsBannerVariant variant;

  /// Optional caller-owned approved icon. Source non-default variants use 16px icons.
  final Widget? leading;

  /// Optional width; the source reference is 800px, constrained by its parent.
  final double? width;

  /// Optional localized live-region label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final style = _BannerStyle.resolve(tokens, variant);
    return LayoutBuilder(
      builder: (context, constraints) {
        final desired = width ?? 800.0;
        final resolved = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        return Semantics(
          container: true,
          liveRegion: true,
          label: semanticLabel ?? message,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: resolved,
              height: 52,
              child: Container(
                padding: EdgeInsets.all(tokens.dimensions.space12),
                decoration: BoxDecoration(
                  color: style.background,
                  border: style.border == null
                      ? null
                      : Border.all(color: style.border!),
                  borderRadius: BorderRadius.circular(
                      tokens.dimensions.radiusMd + tokens.dimensions.space2),
                ),
                child: Row(
                  mainAxisAlignment: variant == SldsBannerVariant.defaultState
                      ? MainAxisAlignment.center
                      : MainAxisAlignment.start,
                  children: [
                    if (variant != SldsBannerVariant.defaultState) ...[
                      SizedBox(
                          width: 28,
                          height: 28,
                          child: Center(
                              child: leading ??
                                  Icon(style.icon,
                                      size: 16, color: style.foreground))),
                      SizedBox(width: tokens.dimensions.space4),
                    ],
                    Expanded(
                      child: Text(
                        message,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: variant == SldsBannerVariant.defaultState
                            ? TextAlign.center
                            : TextAlign.start,
                        style: tokens.typography.body2
                            .copyWith(color: style.foreground),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BannerStyle {
  const _BannerStyle(this.background, this.foreground, this.border, this.icon);
  final Color background;
  final Color foreground;
  final Color? border;
  final IconData icon;

  static _BannerStyle resolve(SldsTokenSet tokens, SldsBannerVariant variant) {
    final c = tokens.colors;
    switch (variant) {
      case SldsBannerVariant.defaultState:
        return _BannerStyle(
            c.tooltipBackground, c.tooltipText, null, Icons.info_outline);
      case SldsBannerVariant.warning:
        return _BannerStyle(c.badgePendingBackground, c.badgePendingText,
            c.warning, Icons.warning_amber_outlined);
      case SldsBannerVariant.error:
        return _BannerStyle(c.badgeErrorBackground, c.textPrimary, c.error,
            Icons.warning_amber_outlined);
      case SldsBannerVariant.success:
        return _BannerStyle(c.badgeSuccessBackground, c.textPrimary, c.success,
            Icons.check_circle_outline);
      case SldsBannerVariant.information:
        return _BannerStyle(
            c.surfaceCard, c.textPrimary, c.success, Icons.info_outline);
    }
  }
}
