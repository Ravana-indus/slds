import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Base Date Component states.
enum SldsDateCellState { defaultState, focused, selected, hover, disabled }

/// A 40dp date-grid day cell from Figma `1091:7673`.
class SldsDateCell extends StatelessWidget {
  /// Creates a date cell.
  const SldsDateCell({
    super.key,
    required this.label,
    this.state = SldsDateCellState.defaultState,
    this.leftPanel = false,
    this.rightPanel = false,
    this.onSelected,
    this.semanticLabel,
  });

  /// Localized day label.
  final String label;

  /// Figma visual state.
  final SldsDateCellState state;

  /// Shows left range-selection background.
  final bool leftPanel;

  /// Shows right range-selection background.
  final bool rightPanel;

  /// Invoked for enabled cells.
  final VoidCallback? onSelected;

  /// Optional accessible date name.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final disabled = state == SldsDateCellState.disabled;
    final rangeMiddle = leftPanel && rightPanel;
    final fill = switch (state) {
      SldsDateCellState.selected => tokens.colors.buttonPrimaryBackground,
      SldsDateCellState.hover => tokens.colors.buttonPrimaryHover,
      SldsDateCellState.focused => tokens.colors.badgePendingBackground,
      _ => rangeMiddle
          ? tokens.colors.badgePendingBackground
          : tokens.colors.surfaceCard,
    };
    final onGoldFill = state == SldsDateCellState.selected || rangeMiddle;
    final foreground = disabled
        ? tokens.colors.disabledForeground
        : onGoldFill
            ? tokens.colors.textStaticBlack
            : tokens.colors.textPrimary;
    return Semantics(
      container: true,
      excludeSemantics: true,
      button: !disabled && onSelected != null,
      enabled: !disabled,
      label: semanticLabel ?? label,
      onTap: disabled ? null : onSelected,
      child: SizedBox.square(
        dimension: 40,
        child: Stack(children: [
          if (leftPanel)
            Positioned.fill(
              right: 20,
              child: ColoredBox(color: tokens.colors.badgePendingBackground),
            ),
          if (rightPanel)
            Positioned.fill(
              left: 20,
              child: ColoredBox(color: tokens.colors.badgePendingBackground),
            ),
          Center(
            child: Material(
              color: fill,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: disabled ? null : onSelected,
                child: const SizedBox.square(dimension: 40),
              ),
            ),
          ),
          Center(
            child: IgnorePointer(
              child: Text(label,
                  style: tokens.typography.body2.copyWith(color: foreground)),
            ),
          ),
        ]),
      ),
    );
  }
}
