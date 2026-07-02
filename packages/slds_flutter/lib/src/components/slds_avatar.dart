import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Avatar sizes from the Figma Display & Data page.
enum SldsAvatarSize {
  /// 20px.
  size20,

  /// 24px.
  size24,

  /// 32px.
  size32,

  /// 40px.
  size40,

  /// 48px.
  size48,

  /// 56px.
  size56,
}

/// Avatar content variants.
enum SldsAvatarVariant {
  /// Image avatar.
  image,

  /// Initials avatar.
  text,

  /// Icon avatar.
  icon,
}

/// Figma-backed SLDS avatar.
class SldsAvatar extends StatelessWidget {
  /// Creates an SLDS avatar.
  const SldsAvatar({
    super.key,
    this.image,
    this.initials = 'LK',
    this.icon = Icons.person_outline,
    this.size = SldsAvatarSize.size40,
    this.variant = SldsAvatarVariant.text,
    this.state,
    this.semanticLabel,
  });

  /// Optional image provider.
  final ImageProvider? image;

  /// Initials for text avatars.
  final String initials;

  /// Icon for icon avatars.
  final IconData icon;

  /// Avatar size.
  final SldsAvatarSize size;

  /// Avatar content variant.
  final SldsAvatarVariant variant;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Screen reader label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimension = _dimension(context);
    final colors = _AvatarColors.resolve(context, state);
    final effectiveVariant =
        state == SldsComponentState.empty ? SldsAvatarVariant.icon : variant;

    Widget child;
    if (state == SldsComponentState.loading) {
      child = SizedBox.square(
        dimension: _iconDimension(context),
        child: CircularProgressIndicator(
          strokeWidth: tokens.dimensions.progressStrokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(colors.foreground),
        ),
      );
    } else if (effectiveVariant == SldsAvatarVariant.image && image != null) {
      child = Image(image: image!, fit: BoxFit.cover);
    } else if (effectiveVariant == SldsAvatarVariant.icon) {
      child =
          Icon(icon, size: _iconDimension(context), color: colors.foreground);
    } else {
      child = Text(
        initials,
        locale: Localizations.maybeLocaleOf(context),
        style: _textStyle(context).copyWith(color: colors.foreground),
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Semantics(
      image: effectiveVariant == SldsAvatarVariant.image,
      label: semanticLabel,
      child: Container(
        width: dimension,
        height: dimension,
        decoration: BoxDecoration(
          color: effectiveVariant == SldsAvatarVariant.image && image != null
              ? tokens.colors.surfaceCard.withAlpha(
                  tokens.dimensions.transparentAlpha,
                )
              : colors.background,
          shape: BoxShape.circle,
          border: Border.all(color: colors.border),
          boxShadow:
              state == SldsComponentState.focus ? sldsFocusRing(tokens) : null,
        ),
        clipBehavior: Clip.antiAlias,
        child: Center(child: child),
      ),
    );
  }

  double _dimension(BuildContext context) {
    final d = context.slds.dimensions;
    switch (size) {
      case SldsAvatarSize.size20:
        return d.avatarSize20;
      case SldsAvatarSize.size24:
        return d.avatarSize24;
      case SldsAvatarSize.size32:
        return d.avatarSize32;
      case SldsAvatarSize.size40:
        return d.avatarSize40;
      case SldsAvatarSize.size48:
        return d.avatarSize48;
      case SldsAvatarSize.size56:
        return d.avatarSize56;
    }
  }

  double _iconDimension(BuildContext context) {
    final d = context.slds.dimensions;
    switch (size) {
      case SldsAvatarSize.size20:
        return d.avatarIconSmall;
      case SldsAvatarSize.size24:
        return d.avatarIconMedium;
      case SldsAvatarSize.size32:
        return d.iconSizeMedium;
      case SldsAvatarSize.size40:
      case SldsAvatarSize.size48:
        return d.avatarIconLarge;
      case SldsAvatarSize.size56:
        return d.avatarIconExtraLarge;
    }
  }

  TextStyle _textStyle(BuildContext context) {
    final t = context.slds.typography;
    switch (size) {
      case SldsAvatarSize.size20:
      case SldsAvatarSize.size24:
        return t.caption1;
      case SldsAvatarSize.size32:
        return t.body1;
      case SldsAvatarSize.size40:
        return t.title1;
      case SldsAvatarSize.size48:
        return t.heading2;
      case SldsAvatarSize.size56:
        return t.heading3;
    }
  }
}

class _AvatarColors {
  const _AvatarColors({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;

  static _AvatarColors resolve(
      BuildContext context, SldsComponentState? state) {
    final c = context.slds.colors;
    final transparent = c.surfaceCard.withAlpha(
      context.slds.dimensions.transparentAlpha,
    );
    switch (state) {
      case SldsComponentState.disabled:
        return _AvatarColors(
          background: c.disabledBackground,
          foreground: c.disabledForeground,
          border: c.disabledBackground,
        );
      case SldsComponentState.error:
        return _AvatarColors(
          background: c.badgeErrorBackground,
          foreground: c.error,
          border: c.error,
        );
      case SldsComponentState.success:
        return _AvatarColors(
          background: c.badgeSuccessBackground,
          foreground: c.success,
          border: c.success,
        );
      case SldsComponentState.hover:
      case SldsComponentState.empty:
        return _AvatarColors(
          background: c.surfaceHover,
          foreground: c.textPrimary,
          border: c.borderDecorative,
        );
      case SldsComponentState.focus:
        return _AvatarColors(
          background: c.buttonPrimaryBackground,
          foreground: c.buttonPrimaryLabel,
          border: c.focusRing,
        );
      case SldsComponentState.active:
        return _AvatarColors(
          background: c.buttonPrimaryHover,
          foreground: c.buttonPrimaryLabel,
          border: c.buttonPrimaryHover,
        );
      case SldsComponentState.loading:
        return _AvatarColors(
          background: c.surfaceHover,
          foreground: c.textSecondary,
          border: c.borderDecorative,
        );
      case SldsComponentState.defaultState:
      case null:
        return _AvatarColors(
          background: c.buttonPrimaryBackground,
          foreground: c.buttonPrimaryLabel,
          border: transparent,
        );
    }
  }
}
