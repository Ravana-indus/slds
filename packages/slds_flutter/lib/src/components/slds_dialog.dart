import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS dialog body.
class SldsDialog extends StatelessWidget {
  /// Creates an SLDS dialog.
  const SldsDialog({
    super.key,
    required this.title,
    required this.message,
    this.primaryAction,
    this.secondaryAction,
    this.state,
  });

  /// Dialog title.
  final String title;

  /// Dialog message.
  final String message;

  /// Primary action.
  final Widget? primaryAction;

  /// Secondary action.
  final Widget? secondaryAction;

  /// Optional forced visual state.
  final SldsComponentState? state;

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
        color: tokens.colors.textPrimary.withAlpha(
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
      child: Container(
        width: tokens.dimensions.dialogWidth,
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
            ),
            SizedBox(height: tokens.dimensions.space4),
            Text(
              message,
              locale: Localizations.maybeLocaleOf(context),
              style: tokens.typography.body2.copyWith(
                color: tokens.colors.textSecondary,
              ),
            ),
            SizedBox(height: tokens.dimensions.space20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (secondaryAction != null) secondaryAction!,
                if (secondaryAction != null && primaryAction != null)
                  SizedBox(width: tokens.dimensions.space8),
                primaryAction ??
                    SldsButton(
                      size: SldsButtonSize.medium,
                      onPressed: () {},
                      child: const Text('Continue'),
                    ),
              ],
            ),
          ],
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
