import 'package:flutter/material.dart';

import '../tokens/slds_tokens.dart';

/// Carries an [SldsTokenSet] inside a Material [ThemeData].
///
/// Wrapping the app in [SldsTheme] stays supported, but registering the tokens
/// as a theme extension lets host applications configure SLDS the same way they
/// configure the rest of their Material theme:
///
/// ```dart
/// MaterialApp(
///   theme: SldsThemeExtension.materialTheme(SldsTokenSet.light()),
///   darkTheme: SldsThemeExtension.materialTheme(SldsTokenSet.dark()),
/// )
/// ```
///
/// Because the tokens then travel with `Theme.of(context)`, the Material
/// widgets SLDS builds on (text fields, ink effects, icons) resolve their
/// ambient defaults from the same source as the SLDS components themselves.
@immutable
class SldsThemeExtension extends ThemeExtension<SldsThemeExtension> {
  /// Creates a theme extension carrying [tokens].
  const SldsThemeExtension(this.tokens);

  /// Active token set.
  final SldsTokenSet tokens;

  @override
  SldsThemeExtension copyWith({SldsTokenSet? tokens}) =>
      SldsThemeExtension(tokens ?? this.tokens);

  /// Token sets hold no independently interpolatable values, so this snaps at
  /// the midpoint rather than blending two palettes into an unspecified state.
  @override
  SldsThemeExtension lerp(covariant SldsThemeExtension? other, double t) {
    if (other == null) return this;
    return t < 0.5 ? this : other;
  }

  /// Builds a Material [ThemeData] that carries [tokens] and derives the
  /// Material-level defaults SLDS components inherit.
  static ThemeData materialTheme(
    SldsTokenSet tokens, {
    Brightness brightness = Brightness.light,
  }) {
    final colors = tokens.colors;
    final base = ThemeData(brightness: brightness, useMaterial3: true);
    return base.copyWith(
      extensions: <ThemeExtension<dynamic>>[SldsThemeExtension(tokens)],
      scaffoldBackgroundColor: colors.surfacePage,
      canvasColor: colors.surfacePage,
      colorScheme: base.colorScheme.copyWith(
        primary: colors.buttonPrimaryBackground,
        onPrimary: colors.buttonPrimaryLabel,
        surface: colors.surfaceCard,
        onSurface: colors.textPrimary,
        error: colors.error,
      ),
      textTheme: base.textTheme.apply(
        fontFamily: tokens.typography.fontFamily,
        bodyColor: colors.textPrimary,
        displayColor: colors.textPrimary,
      ),
      iconTheme: IconThemeData(color: colors.textPrimary),
      dividerColor: colors.borderDecorative,
      // Ambient text-field defaults, so a bare Material TextField inside an
      // SLDS surface does not fall back to stock Material colors.
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colors.textPrimary,
        selectionColor: colors.focusHalo,
        selectionHandleColor: colors.buttonPrimaryBackground,
      ),
    );
  }
}

/// Reads SLDS tokens from a Material theme, when registered.
extension SldsThemeDataX on ThemeData {
  /// The token set carried by this theme, or null when SLDS was not registered.
  SldsTokenSet? get sldsTokens => extension<SldsThemeExtension>()?.tokens;
}
