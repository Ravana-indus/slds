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
    this.showSlot = true,
    this.badge,
    this.showBadge = true,
    this.trailing,
    this.visualState = SldsServiceCardVisualState.defaultState,
    this.onTap,
    this.semanticLabel,
  });

  final String title;
  final String? description;
  final Widget? slot;
  final bool showSlot;
  final SldsBadge? badge;
  final bool showBadge;
  final Widget? trailing;
  final SldsServiceCardVisualState visualState;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final background = switch (visualState) {
      SldsServiceCardVisualState.defaultState => tokens.colors.listBackground,
      SldsServiceCardVisualState.hover => tokens.colors.listBackgroundHover,
      SldsServiceCardVisualState.selected => tokens.colors.disabledBackground,
      SldsServiceCardVisualState.active => tokens.colors.disabledBackground,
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
            if (showSlot && slot != null) ...[
              SizedBox.square(
                dimension: 40,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: tokens.colors.surfaceCard,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: IconTheme.merge(
                      data: IconThemeData(
                        size: 28,
                        color: tokens.colors.serviceCardIcon,
                      ),
                      child: slot!,
                    ),
                  ),
                ),
              ),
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
                      style: tokens.typography.compactLabel
                          .copyWith(color: tokens.colors.textPrimary)),
                  if (description != null)
                    Text(description!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tokens.typography.body2
                            .copyWith(color: tokens.colors.textSecondary)),
                ])),
            if (showBadge && badge != null) ...[
              const SizedBox(width: 8),
              badge!
            ],
            if (trailing != null) ...[
              const SizedBox(width: 8),
              IconTheme.merge(
                data: IconThemeData(color: tokens.colors.textPrimary, size: 20),
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: SizedBox.square(dimension: 20, child: trailing!),
                ),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}
