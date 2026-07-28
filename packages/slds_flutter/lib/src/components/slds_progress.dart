import 'package:flutter/widgets.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';
import 'slds_state.dart';

/// Figma-backed SLDS progress bar.
class SldsProgressBar extends StatelessWidget {
  /// Creates an SLDS progress bar.
  const SldsProgressBar({
    super.key,
    required this.value,
    this.showLabel = true,
    this.state,
    this.semanticLabel,
  });

  /// Progress value from 0 to 100.
  final int value;

  /// Whether to render the percentage label.
  final bool showLabel;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Screen reader label.
  final String? semanticLabel;

  static const int _segments = 10;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final style = _ProgressStyle.resolve(context, state);
    final clamped = value.clamp(0, 100).toInt();
    final filled = state == SldsComponentState.loading
        ? _segments
        : (clamped / _segments).ceil();

    return Semantics(
      label: semanticLabel,
      value: '$clamped%',
      child: Container(
        // Figma reference geometry is 339dp including the optional label;
        // application layouts may supply anything narrower.
        constraints: const BoxConstraints(maxWidth: 339),
        height: 20,
        decoration: BoxDecoration(
          boxShadow:
              state == SldsComponentState.focus ? sldsFocusRing(tokens) : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(tokens.dimensions.radiusFull),
                child: Row(
                  children: [
                    for (var index = 0; index < _segments; index++)
                      Expanded(
                        child: AnimatedContainer(
                          duration: tokens.motion.normal,
                          height: tokens.dimensions.progressSegmentHeight,
                          color: index < filled ? style.fill : style.track,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (showLabel) ...[
              SizedBox(width: tokens.dimensions.space12),
              SizedBox(
                width: tokens.dimensions.progressLabelWidth,
                child: Text(
                  '$clamped%',
                  style: tokens.typography.body1.copyWith(color: style.label),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Figma step indicator with equal rounded segments.
class SldsStepper extends StatelessWidget {
  /// Creates an SLDS step indicator.
  const SldsStepper({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.state,
    this.semanticLabel,
  });

  /// Total number of steps.
  final int totalSteps;

  /// Current completed step count.
  final int currentStep;

  /// Optional forced visual state.
  final SldsComponentState? state;

  /// Screen reader label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final style = _ProgressStyle.resolve(context, state);
    final safeTotal = totalSteps <= 0 ? 1 : totalSteps;
    final safeCurrent = currentStep.clamp(0, safeTotal).toInt();

    return Semantics(
      label: semanticLabel,
      value: '$safeCurrent of $safeTotal',
      child: Container(
        width: tokens.dimensions.stepperWidth,
        padding: EdgeInsets.symmetric(
          horizontal: tokens.dimensions.space16,
          vertical: tokens.dimensions.space4,
        ),
        decoration: BoxDecoration(
          boxShadow:
              state == SldsComponentState.focus ? sldsFocusRing(tokens) : null,
        ),
        child: Row(
          children: [
            for (var index = 0; index < safeTotal; index++) ...[
              if (index > 0) SizedBox(width: tokens.dimensions.space8),
              Expanded(
                child: AnimatedContainer(
                  duration: tokens.motion.normal,
                  height: tokens.dimensions.progressSegmentHeight,
                  decoration: BoxDecoration(
                    color: index < safeCurrent ? style.fill : style.track,
                    borderRadius: BorderRadius.circular(
                      tokens.dimensions.radiusFull,
                    ),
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

class _ProgressStyle {
  const _ProgressStyle({
    required this.fill,
    required this.track,
    required this.label,
  });

  final Color fill;
  final Color track;
  final Color label;

  static _ProgressStyle resolve(
      BuildContext context, SldsComponentState? state) {
    final c = context.slds.colors;
    switch (state) {
      case SldsComponentState.disabled:
        return _ProgressStyle(
          fill: c.disabledForeground,
          track: c.disabledBackground,
          label: c.disabledForeground,
        );
      case SldsComponentState.error:
        return _ProgressStyle(
            fill: c.error, track: c.badgeErrorBackground, label: c.error);
      case SldsComponentState.success:
        return _ProgressStyle(
            fill: c.success, track: c.badgeSuccessBackground, label: c.success);
      case SldsComponentState.loading:
        return _ProgressStyle(
          fill: c.warning,
          track: c.badgePendingBackground,
          label: c.warning,
        );
      case SldsComponentState.focus:
        return _ProgressStyle(
            fill: c.focusRing, track: c.surfaceHover, label: c.textPrimary);
      case SldsComponentState.active:
        return _ProgressStyle(
          fill: c.buttonPrimaryBackground,
          track: c.surfaceHover,
          label: c.textPrimary,
        );
      case SldsComponentState.hover:
      case SldsComponentState.empty:
        return _ProgressStyle(
            fill: c.info, track: c.surfaceHover, label: c.textSecondary);
      case SldsComponentState.defaultState:
      case null:
        return _ProgressStyle(
            fill: c.success, track: c.surfaceHover, label: c.textSecondary);
    }
  }
}
