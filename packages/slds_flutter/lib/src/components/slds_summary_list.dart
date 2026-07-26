import 'package:flutter/material.dart';
import '../theme/slds_theme.dart';
import '../tokens/slds_tokens.dart';

class SldsSummaryItem {
  const SldsSummaryItem({required this.label, this.value, this.trailing});
  final String label;
  final String? value;
  final Widget? trailing;
}

class SldsSummaryList extends StatelessWidget {
  const SldsSummaryList({super.key, required this.items, this.semanticLabel});
  final List<SldsSummaryItem> items;
  final String? semanticLabel;
  @override
  Widget build(BuildContext context) {
    final t = context.slds;
    return Semantics(
        label: semanticLabel,
        child: Container(
            decoration: BoxDecoration(
                border: Border.all(color: t.colors.borderDecorative),
                borderRadius: BorderRadius.circular(12)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              for (var i = 0; i < items.length; i++) ...[
                _row(t, items[i]),
                if (i < items.length - 1)
                  Divider(height: 1, color: t.colors.borderDecorative)
              ]
            ])));
  }

  Widget _row(SldsTokenSet t, SldsSummaryItem item) => SizedBox(
      height: 72,
      child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item.label,
                    style: t.typography.body2
                        .copyWith(color: t.colors.textSecondary)),
                if (item.trailing != null)
                  item.trailing!
                else if (item.value != null)
                  Text(item.value!, style: t.typography.body1)
              ])));
}
