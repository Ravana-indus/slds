import 'package:flutter/material.dart';
import '../theme/slds_theme.dart';

enum SldsSlotState { success, failed, pending, draft }

class SldsSlot extends StatelessWidget {
  const SldsSlot(
      {super.key,
      required this.child,
      this.state = SldsSlotState.success,
      this.semanticLabel});
  final Widget child;
  final SldsSlotState state;
  final String? semanticLabel;
  @override
  Widget build(BuildContext context) {
    final t = context.slds;
    final p = switch (state) {
      SldsSlotState.success => (
          t.colors.badgeSuccessBackground,
          t.colors.success
        ),
      SldsSlotState.failed => (t.colors.badgeErrorBackground, t.colors.error),
      SldsSlotState.pending => (
          t.colors.badgePendingBackground,
          t.colors.badgePendingText
        ),
      SldsSlotState.draft => (
          t.colors.badgeNeutralBackground,
          t.colors.textSecondary
        )
    };
    return Semantics(
        label: semanticLabel,
        child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: p.$1, borderRadius: BorderRadius.circular(8)),
            child: DefaultTextStyle(
                style: t.typography.title1.copyWith(color: p.$2),
                child: child)));
  }
}
