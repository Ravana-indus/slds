import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// The two Figma layouts in Main Navigation component set `1017:32750`.
enum SldsMainNavigationType { desktop, mobile }

/// A caller-owned Main Navigation action.
///
/// Supply [trailing] with the approved icon asset when the destination opens a
/// flyout. No navigation label or icon is embedded in the library so apps can
/// localize their information architecture.
class SldsMainNavigationItem {
  /// Creates a Main Navigation action.
  const SldsMainNavigationItem({
    required this.label,
    this.trailing,
    this.onPressed,
    this.semanticLabel,
  });

  /// Localized destination label.
  final String label;

  /// Optional caller-owned trailing affordance, normally a 20dp caret.
  final Widget? trailing;

  /// Invoked by pointer, Enter, or Space activation.
  final VoidCallback? onPressed;

  /// Optional accessible name. Defaults to [label].
  final String? semanticLabel;
}

/// Figma-backed Main Navigation for desktop and mobile layouts.
///
/// The host owns the logo and all navigation labels/icons. This prevents
/// built-in English copy and lets the application use the exact approved SVG
/// artwork from its asset pipeline.
class SldsMainNavigation extends StatelessWidget {
  /// Creates Main Navigation.
  const SldsMainNavigation({
    super.key,
    required this.type,
    required this.logo,
    required this.title,
    this.items = const [],
    this.onMenuPressed,
    this.menuIcon,
    this.menuSemanticLabel,
    this.width,
  });

  /// Figma Desktop or Mobile layout.
  final SldsMainNavigationType type;

  /// Caller-owned approved 40dp logo artwork.
  final Widget logo;

  /// Localized ministry, service, or organization name.
  final String title;

  /// Desktop navigation options in display order.
  final List<SldsMainNavigationItem> items;

  /// Mobile trailing-menu action.
  final VoidCallback? onMenuPressed;

  /// Caller-owned approved 24dp mobile-menu icon.
  final Widget? menuIcon;

  /// Accessible mobile-menu action name.
  final String? menuSemanticLabel;

  /// Optional reference-width override. Parents still constrain it safely.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(
      builder: (context, constraints) {
        final referenceWidth =
            type == SldsMainNavigationType.desktop ? 1440.0 : 393.0;
        final desiredWidth = width ?? referenceWidth;
        final resolvedWidth = constraints.hasBoundedWidth
            ? desiredWidth.clamp(0.0, constraints.maxWidth).toDouble()
            : desiredWidth;
        final mobile = type == SldsMainNavigationType.mobile;
        return Semantics(
          container: true,
          child: Container(
            width: resolvedWidth,
            constraints: BoxConstraints(minHeight: mobile ? 64 : 80),
            padding: EdgeInsets.all(
                mobile ? tokens.dimensions.space8 : tokens.dimensions.space20),
            decoration: BoxDecoration(
              color: tokens.colors.headerBackground,
              border: mobile
                  ? Border(
                      bottom: BorderSide(color: tokens.colors.headerBorder))
                  : null,
            ),
            child: mobile
                ? _MobileContent(
                    logo: logo,
                    title: title,
                    onMenuPressed: onMenuPressed,
                    menuIcon: menuIcon,
                    menuSemanticLabel: menuSemanticLabel,
                  )
                : _DesktopContent(logo: logo, title: title, items: items),
          ),
        );
      },
    );
  }
}

class _DesktopContent extends StatelessWidget {
  const _DesktopContent({
    required this.logo,
    required this.title,
    required this.items,
  });

  final Widget logo;
  final String title;
  final List<SldsMainNavigationItem> items;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Row(
      children: [
        SizedBox(width: 40, height: 40, child: Center(child: logo)),
        SizedBox(width: tokens.dimensions.space16),
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: tokens.typography.desktopTitle1.copyWith(
              color: tokens.colors.textPrimary,
            ),
          ),
        ),
        if (items.isNotEmpty) ...[
          SizedBox(width: tokens.dimensions.space40),
          Flexible(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (var index = 0; index < items.length; index++) ...[
                      _DesktopItem(item: items[index]),
                      if (index < items.length - 1)
                        SizedBox(width: tokens.dimensions.space40),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _DesktopItem extends StatelessWidget {
  const _DesktopItem({required this.item});

  final SldsMainNavigationItem item;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      label: item.semanticLabel ?? item.label,
      child: TextButton(
        onPressed: item.onPressed,
        style: TextButton.styleFrom(
          minimumSize: Size.zero,
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: tokens.colors.textPrimary,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(item.label, style: tokens.typography.desktopTitle1),
            if (item.trailing != null) ...[
              SizedBox(width: tokens.dimensions.space4),
              SizedBox(
                  width: 20, height: 20, child: Center(child: item.trailing)),
            ],
          ],
        ),
      ),
    );
  }
}

class _MobileContent extends StatelessWidget {
  const _MobileContent({
    required this.logo,
    required this.title,
    required this.onMenuPressed,
    required this.menuIcon,
    required this.menuSemanticLabel,
  });

  final Widget logo;
  final String title;
  final VoidCallback? onMenuPressed;
  final Widget? menuIcon;
  final String? menuSemanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Row(
      children: [
        SizedBox(width: 40, height: 40, child: Center(child: logo)),
        SizedBox(width: tokens.dimensions.space12),
        Expanded(
          child: SizedBox(
            height: 48,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: tokens.typography.heading1.copyWith(
                  color: tokens.colors.textPrimary,
                ),
              ),
            ),
          ),
        ),
        Semantics(
          button: true,
          container: true,
          label: menuSemanticLabel,
          child: InkWell(
            onTap: onMenuPressed,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
            child: SizedBox(
              width: 48,
              height: 48,
              child: Center(child: menuIcon),
            ),
          ),
        ),
      ],
    );
  }
}
