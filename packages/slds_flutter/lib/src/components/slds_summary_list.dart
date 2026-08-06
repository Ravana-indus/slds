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
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < items.length; i++) ...[
            _row(context, t, items[i]),
            if (i < items.length - 1)
              Divider(height: 1, color: t.colors.disabledBackground)
          ]
        ]));
  }

  Widget _row(BuildContext context, SldsTokenSet t, SldsSummaryItem item) =>
      ConstrainedBox(
          constraints: BoxConstraints(
              minHeight: MediaQuery.textScalerOf(context).scale(72)),
          child: ColoredBox(
            color: t.colors.listBackground,
            child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(item.label,
                          style: t.typography.body2
                              .copyWith(color: t.colors.textSecondary)),
                      const SizedBox(height: 4),
                      if (item.trailing != null)
                        item.trailing!
                      else if (item.value != null)
                        Text(item.value!,
                            style: t.typography.body1
                                .copyWith(color: t.colors.textPrimary)),
                    ])),
          ));
}
