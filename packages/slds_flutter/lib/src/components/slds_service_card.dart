import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_badge.dart';

/// Figma visual states for [SldsServiceCard].
enum SldsServiceCardVisualState { defaultState, hover, selected, active }

/// Responsive Figma-backed service row card.
class SldsServiceCard extends StatelessWidget {
  const SldsServiceCard({
    super.key,
    required this.title,
    this.description,
    this.slot,
    this.badge,
    this.visualState = SldsServiceCardVisualState.defaultState,
    this.onTap,
    this.semanticLabel,
  });

  final String title;
  final String? description;
  final Widget? slot;
  final SldsBadge? badge;
  final SldsServiceCardVisualState visualState;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final background = switch (visualState) {
      SldsServiceCardVisualState.defaultState => tokens.colors.surfaceHover,
      SldsServiceCardVisualState.hover => tokens.colors.surfaceHover,
      SldsServiceCardVisualState.selected => tokens.colors.surfaceHover,
      SldsServiceCardVisualState.active => tokens.colors.surfaceHover,
    };
    return Semantics(
      button: onTap != null,
      label: semanticLabel ?? title,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 58),
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          color: background,
          child: Row(children: [
            if (slot != null) ...[
              SizedBox.square(dimension: 40, child: slot),
              const SizedBox(width: 12)
            ],
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  Text(title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tokens.typography.body1
                          .copyWith(color: tokens.colors.textPrimary)),
                  if (description != null)
                    Text(description!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tokens.typography.body2
                            .copyWith(color: tokens.colors.textSecondary)),
                ])),
            if (badge != null) ...[const SizedBox(width: 8), badge!],
          ]),
        ),
      ),
    );
  }
}
