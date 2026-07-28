import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';
import 'slds_state.dart';

/// The seven Avatar sizes supplied by SLDS Figma.
enum SldsAvatarSize { size16, size20, size24, size32, size40, size48, size56 }

/// The content types supplied by the SLDS Avatar Figma component set.
enum SldsAvatarVariant { image, text, icon }

/// A Figma-backed SLDS Avatar.
///
/// Image avatars use [image]. Text and icon avatars use the Figma yellow
/// avatar surface. Provide [semanticLabel] for meaningful user images.
class SldsAvatar extends StatelessWidget {
  /// Creates an SLDS avatar.
  const SldsAvatar({
    super.key,
    this.image,
    this.initials,
    this.icon = Icons.person_outline,
    this.size = SldsAvatarSize.size20,
    this.variant = SldsAvatarVariant.image,
    this.semanticLabel,
    @Deprecated('Avatar has no generic Figma state. Use variant instead.')
    this.state,
  });

  /// Optional image used by the image variant.
  final ImageProvider? image;

  /// Initials used by the text variant.
  final String? initials;

  /// Icon used by the icon variant.
  final IconData icon;

  /// Figma size property.
  final SldsAvatarSize size;

  /// Figma content type property.
  final SldsAvatarVariant variant;

  /// Accessible name for a meaningful avatar image.
  final String? semanticLabel;

  /// Legacy generic state retained only during the Alpha migration.
  final SldsComponentState? state;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimension = _dimension(tokens.dimensions);
    final imageVariant = variant == SldsAvatarVariant.image && image != null;
    final foreground = tokens.colors.textPrimary;
    final content = switch (variant) {
      SldsAvatarVariant.image when image != null => Image(
          image: image!,
          fit: BoxFit.cover,
          width: dimension,
          height: dimension),
      SldsAvatarVariant.icon =>
        Icon(icon, size: _iconDimension(tokens.dimensions), color: foreground),
      _ => Text(
          initials ?? '',
          locale: Localizations.maybeLocaleOf(context),
          maxLines: 1,
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          style: _textStyle(tokens.typography).copyWith(color: foreground),
        ),
    };
    return Semantics(
      image: imageVariant,
      label: semanticLabel,
      child: SizedBox.square(
        dimension: dimension,
        child: ClipOval(
          child: ColoredBox(
            color: imageVariant
                ? tokens.colors.surfaceCard
                : tokens.colors.buttonPrimaryBackground,
            child: Center(child: content),
          ),
        ),
      ),
    );
  }

  double _dimension(SldsDimensionTokens d) => switch (size) {
        SldsAvatarSize.size16 => d.avatarSize16,
        SldsAvatarSize.size20 => d.avatarSize20,
        SldsAvatarSize.size24 => d.avatarSize24,
        SldsAvatarSize.size32 => d.avatarSize32,
        SldsAvatarSize.size40 => d.avatarSize40,
        SldsAvatarSize.size48 => d.avatarSize48,
        SldsAvatarSize.size56 => d.avatarSize56,
      };

  double _iconDimension(SldsDimensionTokens d) => switch (size) {
        SldsAvatarSize.size16 => d.avatarIconExtraSmall,
        SldsAvatarSize.size20 => d.avatarIconSmall,
        SldsAvatarSize.size24 => d.avatarIconMedium,
        SldsAvatarSize.size32 => d.iconSizeMedium,
        SldsAvatarSize.size40 || SldsAvatarSize.size48 => d.avatarIconLarge,
        SldsAvatarSize.size56 => d.avatarIconExtraLarge,
      };

  TextStyle _textStyle(SldsTypographyTokens t) => switch (size) {
        SldsAvatarSize.size16 =>
          t.caption1.copyWith(fontSize: 9.6, height: 12.8 / 9.6),
        SldsAvatarSize.size20 || SldsAvatarSize.size24 => t.caption1,
        SldsAvatarSize.size32 =>
          t.body1.copyWith(fontSize: 16, height: 20 / 16),
        SldsAvatarSize.size40 =>
          t.title1.copyWith(fontSize: 18, height: 24 / 18),
        SldsAvatarSize.size48 =>
          t.heading2.copyWith(fontSize: 24, height: 32 / 24),
        SldsAvatarSize.size56 => t.heading3.copyWith(
            fontSize: 22, height: 36 / 22, fontWeight: FontWeight.w700),
      };
}
