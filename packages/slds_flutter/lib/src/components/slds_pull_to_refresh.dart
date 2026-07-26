import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma states for Pull to Refresh `342:825`.
enum SldsPullToRefreshState { collapsed, loading, close }

/// Figma-backed pull-to-refresh status strip.
///
/// Gesture detection and refresh orchestration remain application-owned; this
/// component renders the documented status surface only.
class SldsPullToRefresh extends StatelessWidget {
  /// Creates a pull-to-refresh status strip.
  const SldsPullToRefresh({
    super.key,
    required this.loadingLabel,
    this.state = SldsPullToRefreshState.collapsed,
    this.semanticLabel,
    this.width,
  });

  /// Localized visible loading copy.
  final String loadingLabel;

  /// Figma visual state for catalog/testing.
  final SldsPullToRefreshState state;

  /// Optional accessible status name.
  final String? semanticLabel;

  /// Optional Figma reference width, constrained by the parent.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      const referenceWidth = 393.0;
      final desired = width ?? referenceWidth;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      if (state != SldsPullToRefreshState.loading) {
        return SizedBox(width: resolved, height: 0);
      }
      return Semantics(
        liveRegion: true,
        label: semanticLabel ?? loadingLabel,
        child: Material(
          color: tokens.colors.surfaceCard,
          child: SizedBox(
            width: resolved,
            height: 56,
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(
                  strokeWidth: tokens.dimensions.progressStrokeWidth,
                  color: tokens.colors.textSecondary,
                ),
              ),
              SizedBox(width: tokens.dimensions.space4),
              Text(
                loadingLabel,
                locale: Localizations.maybeLocaleOf(context),
                style: tokens.typography.body1.copyWith(
                  color: tokens.colors.textSecondary,
                ),
              ),
            ]),
          ),
        ),
      );
    });
  }
}
