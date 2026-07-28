import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// SLDS badge/status types from Figma.
enum SldsBadgeType {
  /// Success.
  success,

  /// Pending.
  pending,

  /// Error.
  error,

  /// Info.
  info,

  /// Neutral.
  neutral,

  /// Draft.
  draft,

  /// Submitted.
  submitted,

  /// In review.
  inReview,

  /// Approved.
  approved,

  /// Rejected.
  rejected,

  /// Escalated.
  escalated,

  /// On hold.
  onHold,

  /// Archived.
  archived,
}

/// Figma-backed SLDS badge.
class SldsBadge extends StatelessWidget {
  /// Creates an SLDS badge.
  const SldsBadge({
    super.key,
    required this.label,
    this.type = SldsBadgeType.neutral,
    @Deprecated('Badge has no Figma visual state. Choose type instead.')
    this.state,
  });

  /// Badge label.
  final String label;

  /// Badge type.
  final SldsBadgeType type;

  /// Legacy Alpha compatibility state. Do not use this in new code.
  @Deprecated('Badge has no Figma visual state. Choose type instead.')
  final SldsComponentState? state;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final resolvedType = _typeForState(type, state);
    final colors = _colors(context, resolvedType);
    final disabled = state == SldsComponentState.disabled ||
        state == SldsComponentState.loading;
    final foreground =
        disabled ? tokens.colors.disabledForeground : colors.foreground;
    final background =
        disabled ? tokens.colors.disabledBackground : colors.background;
    final border = _borderColor(context, state);
    return Semantics(
      label: label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
          border: border == null ? null : Border.all(color: border),
          boxShadow:
              state == SldsComponentState.focus ? sldsFocusRing(tokens) : null,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: tokens.dimensions.space12,
            vertical: tokens.dimensions.space4,
          ),
          child: Text(
            label,
            locale: Localizations.maybeLocaleOf(context),
            style: tokens.typography.body1.copyWith(color: foreground),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  _BadgeColors _colors(BuildContext context, SldsBadgeType type) {
    final c = context.slds.colors;
    switch (type) {
      case SldsBadgeType.success:
        return _BadgeColors(c.badgeSuccessText, c.badgeSuccessBackground);
      case SldsBadgeType.pending:
        return _BadgeColors(c.badgePendingText, c.badgePendingBackground);
      case SldsBadgeType.error:
        return _BadgeColors(c.badgeErrorText, c.badgeErrorBackground);
      case SldsBadgeType.info:
        return _BadgeColors(c.badgeInfoText, c.badgeInfoBackground);
      case SldsBadgeType.neutral:
      case SldsBadgeType.draft:
        return _BadgeColors(c.badgeNeutralText, c.badgeNeutralBackground);
      case SldsBadgeType.archived:
        return _BadgeColors(c.badgeArchivedText, c.badgeNeutralBackground);
      case SldsBadgeType.submitted:
        return _BadgeColors(c.badgeSubmittedText, c.badgeSubmittedBackground);
      case SldsBadgeType.inReview:
        return _BadgeColors(c.badgeInReviewText, c.badgeInReviewBackground);
      case SldsBadgeType.approved:
        return _BadgeColors(c.badgeApprovedText, c.badgeApprovedBackground);
      case SldsBadgeType.rejected:
        return _BadgeColors(c.badgeErrorText, c.badgeErrorBackground);
      case SldsBadgeType.escalated:
        return _BadgeColors(c.badgeEscalatedText, c.badgeEscalatedBackground);
      case SldsBadgeType.onHold:
        return _BadgeColors(c.badgeOnHoldText, c.badgeOnHoldBackground);
    }
  }

  SldsBadgeType _typeForState(
    SldsBadgeType fallback,
    SldsComponentState? state,
  ) {
    switch (state) {
      case SldsComponentState.error:
        return SldsBadgeType.error;
      case SldsComponentState.success:
        return SldsBadgeType.success;
      case SldsComponentState.empty:
        return SldsBadgeType.neutral;
      case SldsComponentState.loading:
        return SldsBadgeType.pending;
      case _:
        return fallback;
    }
  }

  Color? _borderColor(BuildContext context, SldsComponentState? state) {
    final colors = context.slds.colors;
    switch (state) {
      case SldsComponentState.error:
        return colors.error;
      case SldsComponentState.success:
        return colors.success;
      case SldsComponentState.focus:
        return colors.focusRing;
      case SldsComponentState.active:
        return colors.inputBorderFocused;
      case SldsComponentState.hover:
      case SldsComponentState.empty:
      case SldsComponentState.disabled:
      case SldsComponentState.loading:
        return colors.borderDecorative;
      case _:
        return null;
    }
  }
}

class _BadgeColors {
  const _BadgeColors(this.foreground, this.background);

  final Color foreground;
  final Color background;
}
