import 'package:flutter/material.dart';
import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';

enum SldsProcessStatus { success, pending, neutral }

class SldsProcessStep {
  const SldsProcessStep(
      {required this.title,
      this.description,
      this.status = SldsProcessStatus.neutral});
  final String title;
  final String? description;
  final SldsProcessStatus status;
}

class SldsProcessList extends StatelessWidget {
  const SldsProcessList({super.key, required this.steps, this.semanticLabel});
  final List<SldsProcessStep> steps;
  final String? semanticLabel;
  @override
  Widget build(BuildContext context) {
    final t = context.slds;
    return Semantics(
        label: semanticLabel,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < steps.length; i++) ...[
            _row(t, i, steps[i]),
            if (i < steps.length - 1)
              Divider(height: 1, color: t.colors.disabledBackground)
          ]
        ]));
  }

  Widget _row(SldsTokenSet t, int i, SldsProcessStep step) {
    final pair = switch (step.status) {
      SldsProcessStatus.success => (
          t.colors.badgeSuccessBackground,
          t.colors.success
        ),
      SldsProcessStatus.pending => (
          t.colors.badgePendingBackground,
          t.colors.badgePendingText
        ),
      SldsProcessStatus.neutral => (
          t.colors.badgeNeutralBackground,
          t.colors.textSecondary
        )
    };
    return ColoredBox(
        color: t.colors.listBackground,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child:
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: pair.$1, borderRadius: BorderRadius.circular(8)),
                  child: Text('${i + 1}',
                      style: t.typography.title1.copyWith(color: pair.$2))),
              const SizedBox(width: 16),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(step.title,
                        style: t.typography.body1
                            .copyWith(color: t.colors.textPrimary)),
                    if (step.description != null) ...[
                      const SizedBox(height: 4),
                      Text(step.description!,
                          style: t.typography.body2
                              .copyWith(color: t.colors.textSecondary)),
                    ],
                  ]))
            ])));
  }
}
