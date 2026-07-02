import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_avatar.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS chip.
class SldsChip extends StatelessWidget {
  /// Creates an SLDS chip.
  const SldsChip({
    super.key,
    required this.label,
    this.leading,
    this.avatar,
    this.onDeleted,
    this.state,
    this.semanticLabel,
  });

  /// Chip label.
  final String label;

  /// Optional leading icon or custom widget.
  final Widget? leading;

  /// Optional avatar.
  final SldsAvatar? avatar;

  /// Remove callback.
  final VoidCallback? onDeleted;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Screen reader label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final style = _ChipStyle.resolve(context, state);
    final hasVisualLead = avatar != null || leading != null;
    final disabled = state == SldsComponentState.disabled ||
        state == SldsComponentState.loading;
    final canDelete = onDeleted != null && !disabled;

    final children = <Widget>[
      if (avatar != null) avatar!,
      if (leading != null)
        IconTheme.merge(
          data: IconThemeData(
            color: style.foreground,
            size: tokens.dimensions.iconSizeMedium,
          ),
          child: leading!,
        ),
      Flexible(
        child: Text(
          label,
          locale: Localizations.maybeLocaleOf(context),
          style: tokens.typography.body1.copyWith(color: style.foreground),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      if (state == SldsComponentState.loading)
        SizedBox.square(
          dimension: tokens.dimensions.avatarIconMedium,
          child: CircularProgressIndicator(
            strokeWidth: tokens.dimensions.progressStrokeWidth,
            valueColor: AlwaysStoppedAnimation<Color>(style.foreground),
          ),
        )
      else if (onDeleted != null)
        GestureDetector(
          onTap: canDelete ? onDeleted : null,
          child: Semantics(
            button: true,
            enabled: canDelete,
            label: semanticLabel,
            child: Icon(
              Icons.close,
              size: tokens.dimensions.avatarIconMedium,
              color: style.foreground,
            ),
          ),
        ),
    ];

    return Semantics(
      label: semanticLabel ?? label,
      enabled: !disabled,
      child: AnimatedContainer(
        duration: tokens.motion.fast,
        padding: EdgeInsets.only(
          left: hasVisualLead
              ? tokens.dimensions.space4
              : tokens.dimensions.space8,
          right: tokens.dimensions.space8,
          top: tokens.dimensions.space4,
          bottom: tokens.dimensions.space4,
        ),
        decoration: BoxDecoration(
          color: style.background,
          borderRadius: BorderRadius.circular(tokens.dimensions.radiusFull),
          border: Border.all(color: style.border),
          boxShadow:
              state == SldsComponentState.focus ? sldsFocusRing(tokens) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0)
                SizedBox(
                  width: hasVisualLead && i == 1
                      ? tokens.dimensions.space8
                      : tokens.dimensions.space4,
                ),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

class _ChipStyle {
  const _ChipStyle({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;

  static _ChipStyle resolve(BuildContext context, SldsComponentState? state) {
    final tokens = context.slds;
    final c = tokens.colors;
    final transparent =
        c.surfaceCard.withAlpha(tokens.dimensions.transparentAlpha);
    switch (state) {
      case SldsComponentState.disabled:
        return _ChipStyle(
          background: c.disabledBackground,
          foreground: c.disabledForeground,
          border: c.disabledBackground,
        );
      case SldsComponentState.error:
        return _ChipStyle(
          background: c.badgeErrorBackground,
          foreground: c.error,
          border: c.error,
        );
      case SldsComponentState.success:
        return _ChipStyle(
          background: c.badgeSuccessBackground,
          foreground: c.success,
          border: c.success,
        );
      case SldsComponentState.hover:
      case SldsComponentState.empty:
        return _ChipStyle(
          background: c.surfaceHover,
          foreground: c.textPrimary,
          border: c.borderDecorative,
        );
      case SldsComponentState.focus:
        return _ChipStyle(
          background: c.badgeNeutralBackground,
          foreground: c.textPrimary,
          border: c.focusRing,
        );
      case SldsComponentState.active:
        return _ChipStyle(
          background: c.badgeInReviewBackground,
          foreground: c.badgeInReviewText,
          border: c.badgeInReviewText,
        );
      case SldsComponentState.loading:
        return _ChipStyle(
          background: c.badgePendingBackground,
          foreground: c.badgePendingText,
          border: c.badgePendingText,
        );
      case SldsComponentState.defaultState:
      case null:
        return _ChipStyle(
          background: c.badgeNeutralBackground,
          foreground: c.textPrimary,
          border: transparent,
        );
    }
  }
}
