import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS snackbar.
class SldsSnackbar extends StatelessWidget {
  /// Creates an SLDS snackbar.
  const SldsSnackbar({
    super.key,
    required this.title,
    this.description,
    this.actionLabel,
    this.onAction,
    this.state,
    this.width,
  });

  /// Snackbar title.
  final String title;

  /// Optional description.
  final String? description;

  /// Optional action label.
  final String? actionLabel;

  /// Optional action callback.
  final VoidCallback? onAction;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Optional width. The parent constraint always remains the final bound.
  /// When omitted in an unbounded context, falls back to [SldsDimensionTokens.snackbarWidth].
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
        blurRadius: tokens.dimensions.snackbarShadowBlur,
        offset: Offset(
          tokens.dimensions.space0,
          tokens.dimensions.elevationOffsetY,
        ),
      ),
    ];
    return Semantics(
      liveRegion: true,
      label: description == null ? title : '$title. $description',
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: width ?? tokens.dimensions.snackbarWidth,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: border == null ? 68 : 70),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: tokens.dimensions.space16,
                vertical: tokens.dimensions.space12,
              ),
              decoration: BoxDecoration(
                // Figma fills the snackbar with the raised grey surface.
                color: disabled
                    ? tokens.colors.disabledBackground
                    : tokens.colors.surfaceRaised,
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radius2xl),
                border: border == null ? null : Border.all(color: border),
                boxShadow: shadows,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          locale: Localizations.maybeLocaleOf(context),
                          style: tokens.typography.body2
                              .copyWith(color: titleColor),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (description != null) ...[
                          SizedBox(height: tokens.dimensions.space4),
                          Text(
                            description!,
                            locale: Localizations.maybeLocaleOf(context),
                            style: tokens.typography.snackbarCaption.copyWith(
                              color: tokens.colors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (actionLabel != null) ...[
                    SizedBox(width: tokens.dimensions.space16),
                    SldsButton.label(
                      label: actionLabel!,
                      size: SldsButtonSize.medium,
                      onPressed: onAction,
                    ),
                  ],
                ],
              ),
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
