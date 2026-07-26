import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma-backed single-value Range Slider from node `1112:1635`.
class SldsRangeSlider extends StatelessWidget {
  /// Creates a range slider.
  const SldsRangeSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.semanticLabel,
  });

  /// Current value from 0 to 1.
  final double value;

  /// Receives the next normalized value.
  final ValueChanged<double>? onChanged;

  /// Disables slider interaction.
  final bool enabled;

  /// Accessible name.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final active = enabled && onChanged != null;
    final safeValue = value.clamp(0.0, 1.0);
    return Semantics(
      slider: true,
      enabled: active,
      label: semanticLabel,
      value: '${(safeValue * 100).round()}%',
      child: Opacity(
        opacity: active ? 1 : .4,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 608),
          child: SizedBox(
            height: 16,
            width: double.infinity,
            child: LayoutBuilder(builder: (context, constraints) {
              void update(Offset position) {
                if (!active || constraints.maxWidth <= 0) return;
                onChanged!(
                    (position.dx / constraints.maxWidth).clamp(0.0, 1.0));
              }

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown:
                    active ? (details) => update(details.localPosition) : null,
                onHorizontalDragUpdate:
                    active ? (details) => update(details.localPosition) : null,
                child: Stack(children: [
                  Positioned.fill(
                    top: 6,
                    bottom: 6,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: active
                            ? tokens.colors.borderDefault
                            : tokens.colors.disabledBackground,
                        borderRadius:
                            BorderRadius.circular(tokens.dimensions.radiusFull),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 6,
                    width: constraints.maxWidth * safeValue,
                    height: 4,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: tokens.colors.buttonPrimaryBackground,
                        borderRadius:
                            BorderRadius.circular(tokens.dimensions.radiusFull),
                      ),
                    ),
                  ),
                  Positioned(
                    left: (constraints.maxWidth * safeValue - 8)
                        .clamp(0.0, constraints.maxWidth - 16),
                    top: 0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: active
                            ? tokens.colors.buttonPrimaryBackground
                            : tokens.colors.disabledForeground,
                        shape: BoxShape.circle,
                      ),
                      child: const SizedBox.square(dimension: 16),
                    ),
                  ),
                ]),
              );
            }),
          ),
        ),
      ),
    );
  }
}
