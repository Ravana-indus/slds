import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma-supported visual states for [SldsHeader].
enum SldsHeaderState {
  /// Displays the page title between the navigation actions.
  defaultState,

  /// Replaces the title with a six-segment progress indicator.
  progress,
}

/// Per-instance overrides for [SldsHeader] visual tokens.
class SldsHeaderStyle {
  /// Creates local Header overrides.
  const SldsHeaderStyle({
    this.backgroundColor,
    this.borderColor,
    this.progressTrackColor,
  });

  /// Navigation bar surface.
  final Color? backgroundColor;

  /// Bottom divider color.
  final Color? borderColor;

  /// Incomplete progress segment color.
  final Color? progressTrackColor;
}

/// Figma-backed top navigation bar (`346:3816`).
///
/// The bar fills the width offered by its parent. On wide layouts it caps at
/// the Figma reference width; place it in an expanding parent for app chrome.
class SldsHeader extends StatelessWidget {
  /// Creates a top navigation bar.
  const SldsHeader({
    super.key,
    required this.pageTitle,
    this.state = SldsHeaderState.defaultState,
    this.leading = true,
    this.trailing = true,
    this.showProgressBar = true,
    this.onLeadingPressed,
    this.onTrailingPressed,
    this.leadingSemanticLabel,
    this.trailingSemanticLabel,
    this.progressSemanticValue,
    this.completedSteps = 3,
    this.totalSteps = 6,
    this.style,
  })  : assert(totalSteps > 0),
        assert(completedSteps >= 0),
        assert(completedSteps <= totalSteps);

  /// Page title shown in the default state.
  final String pageTitle;

  /// Whether the title or progress treatment is shown.
  final SldsHeaderState state;

  /// Shows the back action in the default state.
  final bool leading;

  /// Shows the menu action in either Figma state.
  final bool trailing;

  /// Figma's `Progress Bar` boolean for the progress state.
  final bool showProgressBar;

  /// Invoked by the leading action.
  final VoidCallback? onLeadingPressed;

  /// Invoked by the trailing action.
  final VoidCallback? onTrailingPressed;

  /// Accessible name for the leading action.
  final String? leadingSemanticLabel;

  /// Accessible name for the trailing action.
  final String? trailingSemanticLabel;

  /// Localized screen-reader progress value, such as `3 of 6 complete`.
  ///
  /// Supply this from the application's localization layer when using the
  /// Figma progress state; the package deliberately does not embed English.
  final String? progressSemanticValue;

  /// Number of completed progress segments.
  final int completedSteps;

  /// Total number of progress segments.
  final int totalSteps;

  /// Per-instance visual token overrides.
  final SldsHeaderStyle? style;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final dimensions = tokens.dimensions;
    final colors = tokens.colors;
    final hasLeading = leading;

    return Semantics(
      container: true,
      label: state == SldsHeaderState.defaultState ? pageTitle : null,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.hasBoundedWidth
              ? constraints.maxWidth.clamp(0.0, 393.0).toDouble()
              : 393.0;
          final headerHeight =
              state == SldsHeaderState.defaultState ? 72.0 : 64.0;
          return SizedBox(
            width: width,
            height: headerHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: style?.backgroundColor ?? colors.headerBackground,
                border: Border(
                  bottom: BorderSide(
                    color: style?.borderColor ?? colors.headerBorder,
                  ),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: dimensions.space8),
                child: Row(
                  children: [
                    if (hasLeading)
                      _HeaderAction(
                        icon: Icons.chevron_left,
                        semanticLabel: leadingSemanticLabel,
                        onPressed: onLeadingPressed,
                      ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: dimensions.space4,
                          vertical: dimensions.space8,
                        ),
                        child: state == SldsHeaderState.defaultState
                            ? Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  pageTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  locale: Localizations.maybeLocaleOf(context),
                                  style: tokens.typography.heading4.copyWith(
                                    color: colors.textPrimary,
                                    fontWeight: FontWeight.w700,
                                    height: 40 / 20,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              )
                            : showProgressBar
                                ? _ProgressSegments(
                                    completedSteps: completedSteps,
                                    totalSteps: totalSteps,
                                    trackColor: style?.progressTrackColor ??
                                        colors.headerProgressTrack,
                                    semanticValue: progressSemanticValue,
                                  )
                                : const SizedBox.shrink(),
                      ),
                    ),
                    if (trailing)
                      _HeaderAction(
                        icon: Icons.menu,
                        semanticLabel: trailingSemanticLabel,
                        onPressed: onTrailingPressed,
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    this.semanticLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String? semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.slds.colors;
    final enabled = onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      onTap: enabled ? onPressed : null,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor:
            enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              onPressed?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          excludeFromSemantics: true,
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 48,
            child: Center(
              child: Icon(
                icon,
                size: 24,
                color: enabled ? colors.textPrimary : colors.disabledForeground,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressSegments extends StatelessWidget {
  const _ProgressSegments({
    required this.completedSteps,
    required this.totalSteps,
    required this.trackColor,
    this.semanticValue,
  });

  final int completedSteps;
  final int totalSteps;
  final Color trackColor;
  final String? semanticValue;

  @override
  Widget build(BuildContext context) {
    final dimensions = context.slds.dimensions;
    final completedColor = context.slds.colors.buttonPrimaryBackground;
    return Semantics(
      value: semanticValue,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: dimensions.space16),
        child: Row(
          children: [
            for (var index = 0; index < totalSteps; index++) ...[
              if (index > 0) SizedBox(width: dimensions.space8),
              Expanded(
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: index < completedSteps ? completedColor : trackColor,
                    borderRadius: BorderRadius.circular(dimensions.radiusFull),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
