import 'package:flutter/material.dart';
import '../theme/slds_theme.dart';

enum SldsInsetVariant { pending, success, error }

class SldsInset extends StatelessWidget {
  const SldsInset(
      {super.key,
      required this.child,
      this.variant = SldsInsetVariant.pending,
      this.leading,
      this.semanticLabel});
  final Widget child;
  final SldsInsetVariant variant;
  final Widget? leading;
  final String? semanticLabel;
  @override
  Widget build(BuildContext context) {
    final t = context.slds;
    final p = switch (variant) {
      SldsInsetVariant.pending => (
          t.colors.badgePendingBackground,
          t.colors.badgePendingText,
          Icons.warning_amber_outlined
        ),
      SldsInsetVariant.success => (
          t.colors.badgeSuccessBackground,
          t.colors.success,
          Icons.check_circle_outline
        ),
      SldsInsetVariant.error => (
          t.colors.badgeErrorBackground,
          t.colors.error,
          Icons.warning_amber_rounded
        )
    };
    return Semantics(
        label: semanticLabel,
        child: Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            decoration: BoxDecoration(
                color: p.$1,
                border: Border(left: BorderSide(color: p.$2, width: 6))),
            child: Row(children: [
              leading ?? Icon(p.$3, size: 16, color: p.$2),
              const SizedBox(width: 8),
              Expanded(
                  child: DefaultTextStyle(
                      style: t.typography.body2
                          .copyWith(color: t.colors.textPrimary),
                      child: child))
            ])));
  }
}
