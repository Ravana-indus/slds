import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma visual states for Bottom Navigation Element `342:254`.
enum SldsBottomTabState { defaultState, active, pressed }

/// Controlled item for [SldsBottomTabBar].
class SldsBottomTabItem {
  /// Creates a bottom-tab item.
  const SldsBottomTabItem({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.badgeLabel,
    this.semanticLabel,
  });

  /// Localized visible label.
  final String label;

  /// Caller-owned icon; SLDS does not substitute a source icon asset.
  final Widget icon;

  /// Activates this destination.
  final VoidCallback onPressed;

  /// Optional localized badge content, capped visually by the Figma slot.
  final String? badgeLabel;

  /// Optional accessible destination name.
  final String? semanticLabel;
}

/// Five-segment mobile navigation bar from Figma `342:584`.
///
/// The bar accepts two to five destinations. It fills the parent width, while
/// 393dp remains only the Figma reference geometry for an unbounded catalog.
class SldsBottomTabBar extends StatelessWidget {
  /// Creates a bottom tab bar.
  const SldsBottomTabBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    this.pressedIndex,
    this.width,
  }) : assert(items.length >= 2 && items.length <= 5);

  /// Destinations in visual order.
  final List<SldsBottomTabItem> items;

  /// Controlled active destination index.
  final int selectedIndex;

  /// Optional documentation/test pressed treatment index.
  final int? pressedIndex;

  /// Optional Figma reference width override, bounded by the parent.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      const referenceWidth = 393.0;
      final desired = width ?? referenceWidth;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return Semantics(
        container: true,
        child: Align(
          alignment: Alignment.topCenter,
          child: Material(
            color: tokens.colors.headerBackground,
            child: Container(
              width: resolved,
              height: 64,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: tokens.colors.headerBorder),
                ),
              ),
              child: Row(
                children: [
                  for (var index = 0; index < items.length; index++)
                    Expanded(
                      child: _BottomTab(
                        item: items[index],
                        state: pressedIndex == index
                            ? SldsBottomTabState.pressed
                            : selectedIndex == index
                                ? SldsBottomTabState.active
                                : SldsBottomTabState.defaultState,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _BottomTab extends StatefulWidget {
  const _BottomTab({required this.item, required this.state});
  final SldsBottomTabItem item;
  final SldsBottomTabState state;

  @override
  State<_BottomTab> createState() => _BottomTabState();
}

class _BottomTabState extends State<_BottomTab> {
  var _pressed = false;
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final visualState = _pressed ? SldsBottomTabState.pressed : widget.state;
    final active = visualState == SldsBottomTabState.active;
    final pressed = visualState == SldsBottomTabState.pressed;
    final foreground =
        active ? tokens.colors.textPrimary : tokens.colors.textSecondary;
    return Semantics(
      button: true,
      selected: active,
      label: widget.item.semanticLabel ?? widget.item.label,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.item.onPressed();
              return null;
            },
          ),
        },
        child: GestureDetector(
          excludeFromSemantics: true,
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => setState(() => _pressed = true),
          onTapCancel: () => setState(() => _pressed = false),
          onTapUp: (_) => setState(() => _pressed = false),
          onTap: widget.item.onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Stack(clipBehavior: Clip.none, children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: active
                        ? tokens.colors.buttonPrimaryBackground
                        : pressed
                            ? tokens.colors.surfaceCard
                            : Colors.transparent,
                    borderRadius: BorderRadius.circular(
                      tokens.dimensions.radius3xl,
                    ),
                    boxShadow: _focused
                        ? [
                            BoxShadow(
                              color: tokens.colors.focusRing,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child: SizedBox(
                    width: 56,
                    height: 32,
                    child: Center(
                      child: IconTheme.merge(
                        data: IconThemeData(color: foreground, size: 24),
                        child: SizedBox.square(
                          dimension: 24,
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: widget.item.icon,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (widget.item.badgeLabel != null)
                  Positioned(
                    top: 1.6,
                    right: 14,
                    child: Container(
                      constraints:
                          const BoxConstraints(minWidth: 16, maxWidth: 34),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: tokens.colors.notificationBadgeBackground,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        widget.item.badgeLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: tokens.typography.caption1.copyWith(
                          color: tokens.colors.surfaceCard,
                        ),
                      ),
                    ),
                  ),
              ]),
              Text(
                widget.item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: tokens.typography.bottomNavigationLabel
                    .copyWith(color: foreground),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
