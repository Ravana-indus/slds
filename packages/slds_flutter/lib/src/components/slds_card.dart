import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// SLDS card variants.
enum SldsCardVariant {
  /// Bordered card.
  defaultCard,

  /// Elevated card.
  elevated,
}

/// Figma-backed SLDS card.
class SldsCard extends StatelessWidget {
  /// Creates an SLDS card.
  const SldsCard({
    super.key,
    required this.child,
    this.image,
    this.actions,
    this.variant = SldsCardVariant.defaultCard,
    this.padding,
    this.width,
    this.height,
    this.state,
  });

  /// Card content.
  final Widget child;

  /// Optional image area displayed above content.
  final Widget? image;

  /// Optional actions area displayed below content.
  final Widget? actions;

  /// Card variant.
  final SldsCardVariant variant;

  /// Optional token-bound external padding override.
  final EdgeInsetsGeometry? padding;

  /// Optional width.
  final double? width;

  /// Optional minimum height.
  final double? height;

  /// Optional forced visual state.
  final SldsComponentState? state;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final elevated = variant == SldsCardVariant.elevated;
    final disabled = state == SldsComponentState.disabled ||
        state == SldsComponentState.loading;
    final background = disabled
        ? tokens.colors.disabledBackground
        : state == SldsComponentState.hover
            ? tokens.colors.surfaceHover
            : tokens.colors.surfaceCard;
    final border = _borderColor(context, state);
    final shadow = <BoxShadow>[
      if (state == SldsComponentState.focus) ...sldsFocusRing(tokens),
      if (elevated)
        BoxShadow(
          color: tokens.colors.shadowColor.withAlpha(
            tokens.dimensions.elevationAlpha,
          ),
          blurRadius: tokens.dimensions.cardShadowBlur,
          offset: Offset(
            tokens.dimensions.space0,
            tokens.dimensions.cardShadowOffsetY,
          ),
        ),
    ];
    final hasStructuredSlots = image != null || actions != null;
    return Container(
      width: width ?? tokens.dimensions.cardWidth,
      constraints: BoxConstraints(
        minHeight: height ?? tokens.dimensions.cardHeight,
      ),
      padding: hasStructuredSlots
          ? null
          : padding ?? EdgeInsets.all(tokens.dimensions.space16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
        border: border == null ? null : Border.all(color: border),
        boxShadow: shadow.isEmpty ? null : shadow,
      ),
      child: hasStructuredSlots
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (image != null)
                  SizedBox(
                    height: tokens.dimensions.cardImageHeight,
                    width: double.infinity,
                    child: image,
                  ),
                Padding(
                  padding: padding ?? EdgeInsets.all(tokens.dimensions.space16),
                  child: child,
                ),
                if (actions != null)
                  Padding(
                    padding: EdgeInsets.only(
                      left: tokens.dimensions.space12,
                      right: tokens.dimensions.space12,
                      top: tokens.dimensions.space8,
                      bottom: tokens.dimensions.space12,
                    ),
                    child: actions,
                  ),
              ],
            )
          : child,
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
        return variant == SldsCardVariant.elevated
            ? null
            : colors.borderDecorative;
    }
  }
}
