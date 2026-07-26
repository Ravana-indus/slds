import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma-backed segmented step indicator.
class SldsStepIndicator extends StatelessWidget {
  const SldsStepIndicator(
      {super.key,
      required this.steps,
      required this.activeSteps,
      this.semanticLabel});

  final int steps;
  final int activeSteps;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final count = steps.clamp(1, 100);
    final completed = activeSteps.clamp(0, count);
    return Semantics(
      label: semanticLabel ?? '$completed of $count steps complete',
      value: '$completed/$count',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(children: [
          for (var index = 0; index < count; index++) ...[
            if (index > 0) const SizedBox(width: 8),
            Expanded(
                child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                        color: index < completed
                            ? tokens.colors.buttonPrimaryBackground
                            : tokens.colors.surfaceCard,
                        borderRadius: BorderRadius.circular(9999)))),
          ],
        ]),
      ),
    );
  }
}
