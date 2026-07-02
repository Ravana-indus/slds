import 'package:flutter/widgets.dart';

/// Figma-backed SLDS color tokens.
///
/// Generated from `tokens/slds_alpha.tokens.json`.
class SldsColorTokens {
  /// Creates color tokens.
  const SldsColorTokens({
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.surfacePage,
    required this.surfaceCard,
    required this.surfaceHover,
    required this.surfacePrimary,
    required this.borderDefault,
    required this.borderDecorative,
    required this.focusRing,
    required this.focusHalo,
    required this.buttonPrimaryBackground,
    required this.buttonPrimaryLabel,
    required this.buttonPrimaryHover,
    required this.buttonPrimaryPressed,
    required this.buttonSecondaryBackground,
    required this.buttonSecondaryLabel,
    required this.buttonSecondaryBorder,
    required this.buttonSecondaryHover,
    required this.buttonSecondaryPressed,
    required this.buttonGhostLabel,
    required this.buttonGhostHover,
    required this.buttonGhostPressed,
    required this.buttonDestructiveBackground,
    required this.buttonDestructiveLabel,
    required this.buttonDestructiveHover,
    required this.buttonDestructivePressed,
    required this.disabledBackground,
    required this.disabledForeground,
    required this.inputLabel,
    required this.inputPlaceholder,
    required this.inputHelper,
    required this.inputBorderDefault,
    required this.inputBorderFocused,
    required this.inputBorderError,
    required this.inputBorderDisabled,
    required this.error,
    required this.success,
    required this.warning,
    required this.info,
    required this.badgeSuccessText,
    required this.badgeSuccessBackground,
    required this.badgePendingText,
    required this.badgePendingBackground,
    required this.badgeErrorText,
    required this.badgeErrorBackground,
    required this.badgeInfoText,
    required this.badgeInfoBackground,
    required this.badgeNeutralText,
    required this.badgeNeutralBackground,
    required this.badgeSubmittedText,
    required this.badgeSubmittedBackground,
    required this.badgeInReviewText,
    required this.badgeInReviewBackground,
    required this.badgeApprovedText,
    required this.badgeApprovedBackground,
    required this.badgeEscalatedText,
    required this.badgeEscalatedBackground,
    required this.badgeOnHoldText,
    required this.badgeOnHoldBackground,
    required this.tooltipBackground,
    required this.tooltipText,
  });

  /// Primary text.
  final Color textPrimary;

  /// Secondary text.
  final Color textSecondary;

  /// Tertiary text.
  final Color textTertiary;

  /// Root page surface.
  final Color surfacePage;

  /// Card and overlay surface.
  final Color surfaceCard;

  /// Hover surface.
  final Color surfaceHover;

  /// Control fill surface.
  final Color surfacePrimary;

  /// Default border.
  final Color borderDefault;

  /// Decorative border.
  final Color borderDecorative;

  /// Focus ring.
  final Color focusRing;

  /// Focus halo.
  final Color focusHalo;

  /// Primary button background.
  final Color buttonPrimaryBackground;

  /// Primary button label.
  final Color buttonPrimaryLabel;

  /// Primary button hover background.
  final Color buttonPrimaryHover;

  /// Primary button pressed background.
  final Color buttonPrimaryPressed;

  /// Secondary button background.
  final Color buttonSecondaryBackground;

  /// Secondary button label.
  final Color buttonSecondaryLabel;

  /// Secondary button border.
  final Color buttonSecondaryBorder;

  /// Secondary button hover background.
  final Color buttonSecondaryHover;

  /// Secondary button pressed background.
  final Color buttonSecondaryPressed;

  /// Ghost button label.
  final Color buttonGhostLabel;

  /// Ghost button hover background.
  final Color buttonGhostHover;

  /// Ghost button pressed background.
  final Color buttonGhostPressed;

  /// Destructive button background.
  final Color buttonDestructiveBackground;

  /// Destructive button label.
  final Color buttonDestructiveLabel;

  /// Destructive button hover background.
  final Color buttonDestructiveHover;

  /// Destructive button pressed background.
  final Color buttonDestructivePressed;

  /// Disabled fill.
  final Color disabledBackground;

  /// Disabled foreground.
  final Color disabledForeground;

  /// Input label.
  final Color inputLabel;

  /// Input placeholder.
  final Color inputPlaceholder;

  /// Input helper text.
  final Color inputHelper;

  /// Input default border.
  final Color inputBorderDefault;

  /// Input focus border.
  final Color inputBorderFocused;

  /// Input error border.
  final Color inputBorderError;

  /// Input disabled border.
  final Color inputBorderDisabled;

  /// Error color.
  final Color error;

  /// Success color.
  final Color success;

  /// Warning color.
  final Color warning;

  /// Info color.
  final Color info;

  /// Success badge text.
  final Color badgeSuccessText;

  /// Success badge background.
  final Color badgeSuccessBackground;

  /// Pending badge text.
  final Color badgePendingText;

  /// Pending badge background.
  final Color badgePendingBackground;

  /// Error badge text.
  final Color badgeErrorText;

  /// Error badge background.
  final Color badgeErrorBackground;

  /// Info badge text.
  final Color badgeInfoText;

  /// Info badge background.
  final Color badgeInfoBackground;

  /// Neutral badge text.
  final Color badgeNeutralText;

  /// Neutral badge background.
  final Color badgeNeutralBackground;

  /// Submitted badge text.
  final Color badgeSubmittedText;

  /// Submitted badge background.
  final Color badgeSubmittedBackground;

  /// In review badge text.
  final Color badgeInReviewText;

  /// In review badge background.
  final Color badgeInReviewBackground;

  /// Approved badge text.
  final Color badgeApprovedText;

  /// Approved badge background.
  final Color badgeApprovedBackground;

  /// Escalated badge text.
  final Color badgeEscalatedText;

  /// Escalated badge background.
  final Color badgeEscalatedBackground;

  /// On hold badge text.
  final Color badgeOnHoldText;

  /// On hold badge background.
  final Color badgeOnHoldBackground;

  /// Tooltip surface.
  final Color tooltipBackground;

  /// Tooltip text.
  final Color tooltipText;

  /// Light color mode.
  factory SldsColorTokens.light() => const SldsColorTokens(
        textPrimary: Color(0xff111111),
        textSecondary: Color(0xff676c73),
        textTertiary: Color(0xffb8bdc4),
        surfacePage: Color(0xfffafafb),
        surfaceCard: Color(0xffffffff),
        surfaceHover: Color(0xfff5f6f8),
        surfacePrimary: Color(0xfffdfdfd),
        borderDefault: Color(0xff8e949e),
        borderDecorative: Color(0xffdadde2),
        focusRing: Color(0xffffd740),
        focusHalo: Color(0xffffe880),
        buttonPrimaryBackground: Color(0xffffc700),
        buttonPrimaryLabel: Color(0xff111111),
        buttonPrimaryHover: Color(0xffe0ae00),
        buttonPrimaryPressed: Color(0xffe0ae00),
        buttonSecondaryBackground: Color(0xffffffff),
        buttonSecondaryLabel: Color(0xff111111),
        buttonSecondaryBorder: Color(0xffdadde2),
        buttonSecondaryHover: Color(0xfff5f6f8),
        buttonSecondaryPressed: Color(0xfff5f6f8),
        buttonGhostLabel: Color(0xff111111),
        buttonGhostHover: Color(0xfff5f6f8),
        buttonGhostPressed: Color(0xfff5f6f8),
        buttonDestructiveBackground: Color(0xffd32f2f),
        buttonDestructiveLabel: Color(0xffffffff),
        buttonDestructiveHover: Color(0xffb91c1c),
        buttonDestructivePressed: Color(0xffb91c1c),
        disabledBackground: Color(0xffeceef1),
        disabledForeground: Color(0xffb8bdc4),
        inputLabel: Color(0xff111111),
        inputPlaceholder: Color(0xffb8bdc4),
        inputHelper: Color(0xff676c73),
        inputBorderDefault: Color(0xff8e949e),
        inputBorderFocused: Color(0xffffc700),
        inputBorderError: Color(0xffd32f2f),
        inputBorderDisabled: Color(0xffeceef1),
        error: Color(0xffd32f2f),
        success: Color(0xff1faa63),
        warning: Color(0xffb38a00),
        info: Color(0xff0d6b7b),
        badgeSuccessText: Color(0xff1faa63),
        badgeSuccessBackground: Color(0xffe0f2ec),
        badgePendingText: Color(0xffb38a00),
        badgePendingBackground: Color(0xfffff8d6),
        badgeErrorText: Color(0xffd32f2f),
        badgeErrorBackground: Color(0xfffdecea),
        badgeInfoText: Color(0xff0d6b7b),
        badgeInfoBackground: Color(0xfff5f6f8),
        badgeNeutralText: Color(0xff676c73),
        badgeNeutralBackground: Color(0xfff5f6f8),
        badgeSubmittedText: Color(0xff0e9db0),
        badgeSubmittedBackground: Color(0xffd0f0f5),
        badgeInReviewText: Color(0xff1a56d6),
        badgeInReviewBackground: Color(0xffe3edff),
        badgeApprovedText: Color(0xff059669),
        badgeApprovedBackground: Color(0xffe0f2ec),
        badgeEscalatedText: Color(0xfff57c00),
        badgeEscalatedBackground: Color(0xfffef0e3),
        badgeOnHoldText: Color(0xff6747c7),
        badgeOnHoldBackground: Color(0xffede9ff),
        tooltipBackground: Color(0xff111111),
        tooltipText: Color(0xffffffff),
      );

  /// Dark color mode.
  factory SldsColorTokens.dark() => const SldsColorTokens(
        textPrimary: Color(0xffffffff),
        textSecondary: Color(0xffb8bdc4),
        textTertiary: Color(0xff676c73),
        surfacePage: Color(0xff111111),
        surfaceCard: Color(0xff212529),
        surfaceHover: Color(0xff212529),
        surfacePrimary: Color(0xff212529),
        borderDefault: Color(0xff3f4548),
        borderDecorative: Color(0xff374151),
        focusRing: Color(0xffffd740),
        focusHalo: Color(0xffffe880),
        buttonPrimaryBackground: Color(0xffffc700),
        buttonPrimaryLabel: Color(0xff111111),
        buttonPrimaryHover: Color(0xffffd740),
        buttonPrimaryPressed: Color(0xffffd740),
        buttonSecondaryBackground: Color(0xff212529),
        buttonSecondaryLabel: Color(0xffffffff),
        buttonSecondaryBorder: Color(0xff374151),
        buttonSecondaryHover: Color(0xff212529),
        buttonSecondaryPressed: Color(0xff1f2937),
        buttonGhostLabel: Color(0xffffffff),
        buttonGhostHover: Color(0xff212529),
        buttonGhostPressed: Color(0xff1f2937),
        buttonDestructiveBackground: Color(0xffd32f2f),
        buttonDestructiveLabel: Color(0xffffffff),
        buttonDestructiveHover: Color(0xffb91c1c),
        buttonDestructivePressed: Color(0xffb91c1c),
        disabledBackground: Color(0xff212529),
        disabledForeground: Color(0xff676c73),
        inputLabel: Color(0xffffffff),
        inputPlaceholder: Color(0xff676c73),
        inputHelper: Color(0xffb8bdc4),
        inputBorderDefault: Color(0xff3f4548),
        inputBorderFocused: Color(0xffffc700),
        inputBorderError: Color(0xfff47272),
        inputBorderDisabled: Color(0xff3f4548),
        error: Color(0xfff47272),
        success: Color(0xff5dc896),
        warning: Color(0xffffe880),
        info: Color(0xff7dd8e8),
        badgeSuccessText: Color(0xff5dc896),
        badgeSuccessBackground: Color(0xff062b1a),
        badgePendingText: Color(0xffffe880),
        badgePendingBackground: Color(0xff2e2200),
        badgeErrorText: Color(0xfff47272),
        badgeErrorBackground: Color(0xff330d0d),
        badgeInfoText: Color(0xff7dd8e8),
        badgeInfoBackground: Color(0xff061f24),
        badgeNeutralText: Color(0xffb8bdc4),
        badgeNeutralBackground: Color(0xff212529),
        badgeSubmittedText: Color(0xff67d2e1),
        badgeSubmittedBackground: Color(0xff0a1733),
        badgeInReviewText: Color(0xff93c5fd),
        badgeInReviewBackground: Color(0xff0a1733),
        badgeApprovedText: Color(0xff34d399),
        badgeApprovedBackground: Color(0xff064e3b),
        badgeEscalatedText: Color(0xfffb923c),
        badgeEscalatedBackground: Color(0xff2e1800),
        badgeOnHoldText: Color(0xffa78bfa),
        badgeOnHoldBackground: Color(0xff1a0f38),
        tooltipBackground: Color(0xffffffff),
        tooltipText: Color(0xff111111),
      );

  /// High contrast color mode.
  factory SldsColorTokens.highContrast() => const SldsColorTokens(
        textPrimary: Color(0xff000000),
        textSecondary: Color(0xff000000),
        textTertiary: Color(0xff000000),
        surfacePage: Color(0xffffffff),
        surfaceCard: Color(0xffffffff),
        surfaceHover: Color(0xffe8e8e8),
        surfacePrimary: Color(0xffffffff),
        borderDefault: Color(0xff000000),
        borderDecorative: Color(0xff000000),
        focusRing: Color(0xff000000),
        focusHalo: Color(0xff000000),
        buttonPrimaryBackground: Color(0xffffc700),
        buttonPrimaryLabel: Color(0xff000000),
        buttonPrimaryHover: Color(0xffe0ae00),
        buttonPrimaryPressed: Color(0xffb38a00),
        buttonSecondaryBackground: Color(0xffffffff),
        buttonSecondaryLabel: Color(0xff000000),
        buttonSecondaryBorder: Color(0xff000000),
        buttonSecondaryHover: Color(0xffe8e8e8),
        buttonSecondaryPressed: Color(0xffd0d0d0),
        buttonGhostLabel: Color(0xff000000),
        buttonGhostHover: Color(0xffe8e8e8),
        buttonGhostPressed: Color(0xffd0d0d0),
        buttonDestructiveBackground: Color(0xffb91c1c),
        buttonDestructiveLabel: Color(0xffffffff),
        buttonDestructiveHover: Color(0xff991b1b),
        buttonDestructivePressed: Color(0xff7f1d1d),
        disabledBackground: Color(0xfff0f0f0),
        disabledForeground: Color(0xff595959),
        inputLabel: Color(0xff000000),
        inputPlaceholder: Color(0xff595959),
        inputHelper: Color(0xff000000),
        inputBorderDefault: Color(0xff000000),
        inputBorderFocused: Color(0xff000000),
        inputBorderError: Color(0xff000000),
        inputBorderDisabled: Color(0xff595959),
        error: Color(0xffb91c1c),
        success: Color(0xff065f46),
        warning: Color(0xff503d00),
        info: Color(0xff0f4855),
        badgeSuccessText: Color(0xff065f46),
        badgeSuccessBackground: Color(0xffffffff),
        badgePendingText: Color(0xff503d00),
        badgePendingBackground: Color(0xffffffff),
        badgeErrorText: Color(0xffb91c1c),
        badgeErrorBackground: Color(0xffffffff),
        badgeInfoText: Color(0xff0f4855),
        badgeInfoBackground: Color(0xffffffff),
        badgeNeutralText: Color(0xff000000),
        badgeNeutralBackground: Color(0xffffffff),
        badgeSubmittedText: Color(0xff0f4855),
        badgeSubmittedBackground: Color(0xffffffff),
        badgeInReviewText: Color(0xff1e3a8a),
        badgeInReviewBackground: Color(0xffffffff),
        badgeApprovedText: Color(0xff065f46),
        badgeApprovedBackground: Color(0xffffffff),
        badgeEscalatedText: Color(0xff7c2d12),
        badgeEscalatedBackground: Color(0xffffffff),
        badgeOnHoldText: Color(0xff4c1d95),
        badgeOnHoldBackground: Color(0xffffffff),
        tooltipBackground: Color(0xff000000),
        tooltipText: Color(0xffffffff),
      );
}

/// SLDS dimension tokens.
class SldsDimensionTokens {
  /// Creates dimension tokens.
  const SldsDimensionTokens();

  /// No spacing.
  double get space0 => 0;

  /// 1px spacing.
  double get space1 => 1;

  /// 2px spacing.
  double get space2 => 2;

  /// 4px spacing.
  double get space4 => 4;

  /// 6px spacing.
  double get space6 => 6;

  /// 8px spacing.
  double get space8 => 8;

  /// 12px spacing.
  double get space12 => 12;

  /// 16px spacing.
  double get space16 => 16;

  /// 20px spacing.
  double get space20 => 20;

  /// 24px spacing.
  double get space24 => 24;

  /// 32px spacing.
  double get space32 => 32;

  /// Medium radius.
  double get radiusMd => 4;

  /// XL radius.
  double get radiusXl => 8;

  /// 2XL radius.
  double get radius2xl => 12;

  /// 3XL radius.
  double get radius3xl => 16;

  /// Full radius.
  double get radiusFull => 9999;

  /// Small button height.
  double get buttonHeightSmall => 28;

  /// Medium button height.
  double get buttonHeightMedium => 36;

  /// Large button height.
  double get buttonHeightLarge => 48;

  /// Extra large button height.
  double get buttonHeightExtraLarge => 56;

  /// Figma input width.
  double get inputWidth => 361;

  /// Figma input height.
  double get inputHeight => 52;

  /// Figma text area content height.
  double get textAreaHeight => 128;

  /// Default checkbox size.
  double get checkboxDefault => 16;

  /// Large checkbox size.
  double get checkboxLarge => 24;

  /// Default radio size.
  double get radioDefault => 16;

  /// Large radio size.
  double get radioLarge => 20;

  /// Toggle width.
  double get toggleWidth => 50.4;

  /// Toggle height.
  double get toggleHeight => 28;

  /// Toggle thumb size.
  double get toggleThumb => 22.4;

  /// Card width.
  double get cardWidth => 343;

  /// Card height.
  double get cardHeight => 200;

  /// Card image height.
  double get cardImageHeight => 160;

  /// Dialog width.
  double get dialogWidth => 300;

  /// Snackbar width.
  double get snackbarWidth => 361;

  /// Figma tab strip width.
  double get tabStripWidth => 451;

  /// Minimum tab badge width.
  double get tabBadgeMinWidth => 16;

  /// Default tab badge width.
  double get tabBadgeWidth => 24;

  /// Figma list item width.
  double get listItemWidth => 400;

  /// List leading slot size.
  double get listSlotSize => 40;

  /// Figma accordion width.
  double get accordionWidth => 400;

  /// Figma progress bar width.
  double get progressWidth => 339;

  /// Figma progress label width.
  double get progressLabelWidth => 40;

  /// Progress and step segment height.
  double get progressSegmentHeight => 6;

  /// Figma stepper width.
  double get stepperWidth => 393;

  /// 20px avatar size.
  double get avatarSize20 => 20;

  /// 24px avatar size.
  double get avatarSize24 => 24;

  /// 32px avatar size.
  double get avatarSize32 => 32;

  /// 40px avatar size.
  double get avatarSize40 => 40;

  /// 48px avatar size.
  double get avatarSize48 => 48;

  /// 56px avatar size.
  double get avatarSize56 => 56;

  /// Small avatar icon size.
  double get avatarIconSmall => 14;

  /// Medium avatar icon size.
  double get avatarIconMedium => 16;

  /// Large avatar icon size.
  double get avatarIconLarge => 24;

  /// Extra large avatar icon size.
  double get avatarIconExtraLarge => 28;

  /// Tooltip panel width.
  double get tooltipWidth => 320;

  /// Compact title-only tooltip width.
  double get tooltipTitleWidth => 72;

  /// Tooltip arrow width.
  double get tooltipArrowWidth => 28;

  /// Tooltip arrow height.
  double get tooltipArrowHeight => 6;

  /// Pagination item frame.
  double get paginationItemSize => 36;

  /// Navigation drawer width.
  double get navigationDrawerWidth => 320;

  /// Minimum accessible touch target size.
  double get tapTargetMin => 48;

  /// Transparent alpha channel.
  int get transparentAlpha => 0;

  /// Elevation alpha channel.
  int get elevationAlpha => 31;

  /// Raised alpha channel.
  int get raisedAlpha => 13;

  /// Standard control border width.
  double get controlBorderWidth => 1;

  /// Emphasized control border width.
  double get emphasizedBorderWidth => 1.5;

  /// Disabled input border width from Figma text input variants.
  double get inputDisabledBorderWidth => 1.6;

  /// Circular progress stroke width.
  double get progressStrokeWidth => 2;

  /// Focus ring spread radius.
  double get focusRingSpread => 3;

  /// Overlay elevation blur radius.
  double get elevationBlur => 15;

  /// Overlay elevation y-offset.
  double get elevationOffsetY => 10;

  /// Overlay elevation spread radius.
  double get elevationSpread => -3;

  /// Card elevation blur radius.
  double get cardShadowBlur => 8;

  /// Card elevation y-offset.
  double get cardShadowOffsetY => 2;

  /// Dropdown open menu width.
  double get dropdownMenuWidth => 362;

  /// Medium icon button frame.
  double get iconButtonMedium => 36;

  /// Medium icon size.
  double get iconSizeMedium => 20;

  /// Snackbar shadow blur radius.
  double get snackbarShadowBlur => 7.5;
}

/// SLDS typography tokens.
class SldsTypographyTokens {
  /// Creates typography tokens.
  const SldsTypographyTokens();

  /// Font stack primary family name.
  String get fontFamily => 'Google Sans';

  /// Mobile body 1 style.
  TextStyle get body1 => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 15,
        height: 20 / 15,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      );

  /// Desktop body 2 style.
  TextStyle get body2 => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 14,
        height: 22 / 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      );

  /// Caption style.
  TextStyle get caption1 => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      );

  /// Snackbar caption style.
  TextStyle get snackbarCaption => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 12,
        height: 18 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.2,
      );

  /// Mobile title style.
  TextStyle get title1 => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 17,
        height: 24 / 17,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      );

  /// Mobile heading 2 style.
  TextStyle get heading2 => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 22,
        height: 32 / 22,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      );

  /// Mobile heading 3 style.
  TextStyle get heading3 => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 26,
        height: 36 / 26,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
      );

  /// Desktop title style.
  TextStyle get desktopTitle1 => const TextStyle(
        fontFamily: 'Google Sans',
        fontSize: 18,
        height: 28 / 18,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      );
}

/// SLDS motion tokens.
class SldsMotionTokens {
  /// Creates motion tokens.
  const SldsMotionTokens({required this.reducedMotion});

  /// Whether reduced motion is active.
  final bool reducedMotion;

  /// Fast transition duration.
  Duration get fast =>
      reducedMotion ? Duration.zero : const Duration(milliseconds: 120);

  /// Normal transition duration.
  Duration get normal =>
      reducedMotion ? Duration.zero : const Duration(milliseconds: 180);
}

/// Combined SLDS token set for a mode.
class SldsTokenSet {
  /// Creates a token set.
  const SldsTokenSet({
    required this.colors,
    this.dimensions = const SldsDimensionTokens(),
    this.typography = const SldsTypographyTokens(),
    required this.motion,
  });

  /// Color tokens.
  final SldsColorTokens colors;

  /// Dimension tokens.
  final SldsDimensionTokens dimensions;

  /// Typography tokens.
  final SldsTypographyTokens typography;

  /// Motion tokens.
  final SldsMotionTokens motion;

  /// Light mode token set.
  factory SldsTokenSet.light({bool reducedMotion = false}) => SldsTokenSet(
        colors: SldsColorTokens.light(),
        motion: SldsMotionTokens(reducedMotion: reducedMotion),
      );

  /// Dark mode token set.
  factory SldsTokenSet.dark({bool reducedMotion = false}) => SldsTokenSet(
        colors: SldsColorTokens.dark(),
        motion: SldsMotionTokens(reducedMotion: reducedMotion),
      );

  /// High contrast token set.
  factory SldsTokenSet.highContrast({bool reducedMotion = false}) =>
      SldsTokenSet(
        colors: SldsColorTokens.highContrast(),
        motion: SldsMotionTokens(reducedMotion: reducedMotion),
      );
}
