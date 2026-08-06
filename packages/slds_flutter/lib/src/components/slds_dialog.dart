import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma Dialog (`533:3910`, 300x178) — the plain two-action dialog.
///
/// This is one of three separate dialog components in the design source, kept
/// separate here because Figma defines them as distinct component sets with
/// different geometry and different property axes:
///
/// * [SldsDialog] — 300x178, title, message, up to two actions.
/// * `SldsAlertDialog` — 300x152 (`430:4660`), adds a decline action for
///   three-way choices.
/// * `SldsConfirmationDialog` — 462x192 (`1165:1272`), the wider desktop
///   confirmation with a required confirm action.
///
/// Use [showSldsDialog] to present any of them as a modal route.
class SldsDialog extends StatelessWidget {
  /// Creates an SLDS dialog.
  const SldsDialog({
    super.key,
    required this.title,
    required this.message,
    this.primaryAction,
    this.secondaryAction,
    this.state,
    this.width,
  });

  /// Dialog title.
  final String title;

  /// Dialog message.
  final String message;

  /// Primary action.
  final Widget? primaryAction;

  /// Secondary action.
  final Widget? secondaryAction;

  /// Legacy Alpha compatibility state. Do not use this in new code.
  @Deprecated('Dialogs derive state from their child actions.')
  final SldsComponentState? state;

  /// Optional width. The parent constraint always remains the final bound.
  /// When omitted in an unbounded context, falls back to [SldsDimensionTokens.dialogWidth].
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final disabled = state == SldsComponentState.disabled ||
        state == SldsComponentState.loading;
    final border = _borderColor(context, state);
    final titleColor = disabled
        ? tokens.colors.disabledForeground
        : state == SldsComponentState.error
            ? tokens.colors.error
            : state == SldsComponentState.success
                ? tokens.colors.success
                : tokens.colors.textPrimary;
    final shadows = <BoxShadow>[
      if (state == SldsComponentState.focus) ...sldsFocusRing(tokens),
      BoxShadow(
        color: tokens.colors.shadowColor.withAlpha(
          tokens.dimensions.elevationAlpha,
        ),
        blurRadius: tokens.dimensions.elevationBlur,
        offset: Offset(
          tokens.dimensions.space0,
          tokens.dimensions.elevationOffsetY,
        ),
        spreadRadius: tokens.dimensions.elevationSpread,
      ),
    ];
    return Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: title,
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: width ?? tokens.dimensions.dialogWidth,
          height: 178,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: tokens.dimensions.space16,
              vertical: tokens.dimensions.space12,
            ),
            decoration: BoxDecoration(
              color: disabled
                  ? tokens.colors.disabledBackground
                  : tokens.colors.surfaceCard,
              borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
              border: border == null ? null : Border.all(color: border),
              boxShadow: shadows,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  locale: Localizations.maybeLocaleOf(context),
                  style: tokens.typography.desktopTitle1.copyWith(
                    color: titleColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: tokens.dimensions.space4),
                Text(
                  message,
                  locale: Localizations.maybeLocaleOf(context),
                  style: tokens.typography.body2.copyWith(
                    color: tokens.colors.textSecondary,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                if (primaryAction != null || secondaryAction != null) ...[
                  SizedBox(height: tokens.dimensions.space20),
                  SizedBox(
                    height: 36,
                    width: double.infinity,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (secondaryAction != null) secondaryAction!,
                            if (secondaryAction != null &&
                                primaryAction != null)
                              SizedBox(width: tokens.dimensions.space8),
                            if (primaryAction != null) primaryAction!,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color? _borderColor(BuildContext context, SldsComponentState? state) {
    final colors = context.slds.colors;
    switch (state) {
      case SldsComponentState.error:
        return colors.error;
      case SldsComponentState.success:
        return colors.success;
      case SldsComponentState.focus:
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
