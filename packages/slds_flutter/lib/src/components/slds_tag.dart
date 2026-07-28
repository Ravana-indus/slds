import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_badge.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma Tag variants from component set `1417:6926`.
enum SldsTagVariant { information, approved, critical, notice }

/// A compact, non-removable Figma tag.
class SldsTag extends StatelessWidget {
  /// Creates an SLDS tag.
  const SldsTag({
    super.key,
    required this.label,
    this.variant,
    @Deprecated('Use variant: SldsTagVariant instead.')
    this.type = SldsBadgeType.neutral,
    this.state,
  });

  /// Tag label.
  final String label;

  /// Figma's four semantic tag variants.
  final SldsTagVariant? variant;

  /// Legacy badge-derived type. New code should use [variant].
  @Deprecated('Use variant: SldsTagVariant instead.')
  final SldsBadgeType type;

  /// Optional forced visual state.
  final SldsComponentState? state;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = _TagColors.resolve(context, _resolvedVariant, state);
    return Semantics(
      label: label,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(tokens.dimensions.radiusMd),
          border: colors.border.opacity == 0
              ? null
              : Border.all(color: colors.border),
          boxShadow:
              state == SldsComponentState.focus ? sldsFocusRing(tokens) : null,
        ),
        child: Text(
          label,
          locale: Localizations.maybeLocaleOf(context),
          style: tokens.typography.caption1.copyWith(color: colors.foreground),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  SldsTagVariant get _resolvedVariant =>
      variant ??
      switch (type) {
        SldsBadgeType.approved ||
        SldsBadgeType.success =>
          SldsTagVariant.approved,
        SldsBadgeType.info ||
        SldsBadgeType.submitted =>
          SldsTagVariant.information,
        SldsBadgeType.error ||
        SldsBadgeType.rejected =>
          SldsTagVariant.critical,
        _ => SldsTagVariant.notice,
      };
}

class _TagColors {
  const _TagColors(this.foreground, this.background, this.border);

  final Color foreground;
  final Color background;
  final Color border;

  static _TagColors resolve(
    BuildContext context,
    SldsTagVariant variant,
    SldsComponentState? state,
  ) {
    final tokens = context.slds;
    final c = tokens.colors;
    final transparent =
        c.surfaceCard.withAlpha(tokens.dimensions.transparentAlpha);
    switch (state) {
      case SldsComponentState.disabled:
        return _TagColors(
            c.disabledForeground, c.disabledBackground, c.disabledBackground);
      case SldsComponentState.error:
        return _TagColors(c.error, c.badgeErrorBackground, c.error);
      case SldsComponentState.success:
        return _TagColors(c.success, c.badgeSuccessBackground, c.success);
      case SldsComponentState.focus:
        return _TagColors(c.textPrimary, c.badgeNeutralBackground, c.focusRing);
      case SldsComponentState.active:
        return _TagColors(c.badgeInReviewText, c.badgeInReviewBackground,
            c.badgeInReviewText);
      case SldsComponentState.hover:
      case SldsComponentState.empty:
        return _TagColors(c.textPrimary, c.surfaceHover, c.borderDecorative);
      case SldsComponentState.loading:
        return _TagColors(
            c.badgePendingText, c.badgePendingBackground, c.badgePendingText);
      case SldsComponentState.defaultState:
      case null:
        return switch (variant) {
          SldsTagVariant.approved =>
            _TagColors(c.surfaceCard, c.tagApproved, transparent),
          SldsTagVariant.notice =>
            _TagColors(c.surfaceCard, c.tagNotice, transparent),
          SldsTagVariant.information =>
            _TagColors(c.surfaceCard, c.badgeSubmittedText, transparent),
          SldsTagVariant.critical => _TagColors(
              c.surfaceCard, c.buttonDestructiveBackground, transparent),
        };
    }
  }
}
