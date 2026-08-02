import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';
import 'slds_focus.dart';

/// Types supplied by Figma's Floating Action Button component set.
enum SldsFloatingActionButtonVariant { primary, secondary, destructive }

/// A 56px circular Figma Floating Action Button with a 24px caller-owned icon.
class SldsFloatingActionButton extends StatelessWidget {
  const SldsFloatingActionButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    this.onPressed,
    this.variant = SldsFloatingActionButtonVariant.primary,
    this.visualState,
  });

  final Widget icon;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final SldsFloatingActionButtonVariant variant;
  final SldsButtonState? visualState;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final state = visualState ?? SldsButtonState.defaultState;
    final interactive = onPressed != null &&
        state != SldsButtonState.disabled &&
        state != SldsButtonState.loading;
    final colors = tokens.colors;
    final pressed = state == SldsButtonState.pressed;
    final hover = state == SldsButtonState.hover;
    final (background, foreground, border) = switch (variant) {
      SldsFloatingActionButtonVariant.primary => (
          pressed
              ? colors.buttonPrimaryPressed
              : hover
                  ? colors.buttonPrimaryHover
                  : colors.buttonPrimaryBackground,
          colors.buttonPrimaryLabel,
          colors.buttonPrimaryBackground,
        ),
      SldsFloatingActionButtonVariant.secondary => (
          pressed
              ? colors.buttonSecondaryPressed
              : hover
                  ? colors.buttonSecondaryHover
                  : colors.buttonSecondaryBackground,
          colors.buttonSecondaryLabel,
          colors.buttonSecondaryBorder,
        ),
      SldsFloatingActionButtonVariant.destructive => (
          pressed
              ? colors.buttonDestructivePressed
              : hover
                  ? colors.buttonDestructiveHover
                  : colors.buttonDestructiveBackground,
          colors.buttonDestructiveLabel,
          colors.buttonDestructiveBackground,
        ),
    };
    // Loading retains the variant's visual treatment in Figma, while being
    // non-interactive. A missing callback or explicit disabled state uses the
    // disabled treatment instead.
    final disabledAppearance =
        state == SldsButtonState.disabled || onPressed == null;
    return Semantics(
      button: true,
      enabled: interactive,
      label: semanticLabel,
      child: InkWell(
        onTap: interactive ? onPressed : null,
        customBorder: const CircleBorder(),
        child: Container(
          width: tokens.dimensions.buttonHeightExtraLarge,
          height: tokens.dimensions.buttonHeightExtraLarge,
          decoration: BoxDecoration(
            color: disabledAppearance ? colors.disabledBackground : background,
            shape: BoxShape.circle,
            border: Border.all(
              color: disabledAppearance ? colors.disabledBackground : border,
            ),
            // Figma keeps an Elevation/3 drop shadow on the FAB at all times;
            // the focus ring stacks on top of it rather than replacing it.
            boxShadow: [
              if (state == SldsButtonState.focus) ...sldsFocusRing(tokens),
              BoxShadow(
                color: colors.shadowColor.withAlpha(
                  tokens.dimensions.elevationAlpha,
                ),
                blurRadius: tokens.dimensions.cardShadowBlur,
                offset: Offset(
                  tokens.dimensions.space0,
                  tokens.dimensions.cardShadowOffsetY,
                ),
              ),
            ],
          ),
          child: Center(
            child: state == SldsButtonState.loading
                ? SizedBox.square(
                    dimension: tokens.dimensions.space24,
                    child: CircularProgressIndicator(
                      strokeWidth: tokens.dimensions.progressStrokeWidth,
                      valueColor: AlwaysStoppedAnimation(
                        disabledAppearance
                            ? colors.disabledForeground
                            : foreground,
                      ),
                    ),
                  )
                : IconTheme.merge(
                    data: IconThemeData(
                      color: disabledAppearance
                          ? colors.disabledForeground
                          : foreground,
                      size: tokens.dimensions.space24,
                    ),
                    child: SizedBox.square(
                      dimension: tokens.dimensions.space24,
                      child: FittedBox(fit: BoxFit.contain, child: icon),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

enum SldsLinkButtonVariant { primary, destructive }

enum SldsLinkButtonState { defaultState, hover }

/// Figma's 16/20 text-only link button.
class SldsLinkButton extends StatelessWidget {
  const SldsLinkButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = SldsLinkButtonVariant.primary,
    this.visualState = SldsLinkButtonState.defaultState,
  });

  final String label;
  final VoidCallback? onPressed;
  final SldsLinkButtonVariant variant;
  final SldsLinkButtonState visualState;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final color = variant == SldsLinkButtonVariant.destructive
        ? tokens.colors.buttonDestructiveBackground
        : tokens.colors.textSecondary;
    return Semantics(
      button: true,
      link: true,
      enabled: onPressed != null,
      label: label,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          height: 24,
          child: Align(
            alignment: Alignment.centerLeft,
            // Figma's Link Button is always underlined; visualState only
            // documents the hover state for catalog/testing purposes.
            child: Text(
              label,
              style: tokens.typography.fieldLabel.copyWith(
                color: color,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum SldsButtonGroupVariant { textAndIcon, icon }

/// Figma Button Group. [children] is the caller-owned nested action slot.
class SldsButtonGroup extends StatelessWidget {
  const SldsButtonGroup({
    super.key,
    required this.children,
    this.variant = SldsButtonGroupVariant.textAndIcon,
  });

  final List<Widget> children;
  final SldsButtonGroupVariant variant;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final referenceWidth =
        variant == SldsButtonGroupVariant.textAndIcon ? 464.0 : 144.0;
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        width: constraints.hasBoundedWidth
            ? referenceWidth.clamp(0, constraints.maxWidth).toDouble()
            : referenceWidth,
        height: 36,
        // Figma's segmented group is square-cornered and uses the secondary
        // button border, not the decorative grey.
        decoration: BoxDecoration(
          border: Border.all(color: tokens.colors.buttonSecondaryBorder),
        ),
        child: Row(children: children),
      ),
    );
  }
}

/// Figma Bulk Action Bar with caller-owned primary and icon-action slots.
class SldsBulkActionBar extends StatelessWidget {
  const SldsBulkActionBar({
    super.key,
    required this.primaryAction,
    this.leadingIconAction,
    this.trailingIconAction,
  });

  final Widget primaryAction;
  final Widget? leadingIconAction;
  final Widget? trailingIconAction;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        width: constraints.hasBoundedWidth
            ? 846.0.clamp(0, constraints.maxWidth).toDouble()
            : 846,
        constraints: const BoxConstraints(minHeight: 52),
        padding: EdgeInsets.all(tokens.dimensions.space8),
        decoration: BoxDecoration(
          color: tokens.colors.surfaceCard,
          border: Border.all(color: tokens.colors.borderDecorative),
          borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        ),
        child: Wrap(
          spacing: tokens.dimensions.space16,
          runSpacing: tokens.dimensions.space8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (leadingIconAction != null) leadingIconAction!,
            primaryAction,
            if (trailingIconAction != null) trailingIconAction!,
          ],
        ),
      ),
    );
  }
}

/// Figma Action Menu with five named caller-owned action slots.
class SldsActionMenu extends StatelessWidget {
  const SldsActionMenu({
    super.key,
    this.destructiveAction,
    this.editingAction,
    this.stateChangingAction,
    this.navigationAction,
    this.workflowAction,
  });

  final Widget? destructiveAction;
  final Widget? editingAction;
  final Widget? stateChangingAction;
  final Widget? navigationAction;
  final Widget? workflowAction;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final actions = [
      destructiveAction,
      editingAction,
      stateChangingAction,
      navigationAction,
      workflowAction,
    ].whereType<Widget>().toList();
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        width: constraints.hasBoundedWidth
            ? 240.0.clamp(0, constraints.maxWidth).toDouble()
            : 240,
        constraints: const BoxConstraints(minHeight: 48),
        decoration: BoxDecoration(
          color: tokens.colors.surfaceHover,
          borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: actions),
      ),
    );
  }
}
