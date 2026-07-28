import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// The visual mode exposed by the Figma Sidebar Navigation component.
enum SldsSidebarNavigationType { expanded, collapsed }

/// A caller-owned navigation action shown in a sidebar section.
class SldsSidebarNavigationItem {
  /// Creates a sidebar navigation action.
  const SldsSidebarNavigationItem({
    required this.label,
    required this.icon,
    this.trailing,
    this.selected = false,
    this.onPressed,
    this.semanticLabel,
  });

  /// Visible label in the expanded variant.
  final String label;

  /// Leading icon. The host supplies the exact approved icon asset.
  final Widget icon;

  /// Optional trailing affordance, such as an expand/collapse icon.
  final Widget? trailing;

  /// Whether this action is the current destination.
  final bool selected;

  /// Called when the action is activated.
  final VoidCallback? onPressed;

  /// Localized accessible name, required for collapsed icon-only actions.
  final String? semanticLabel;
}

/// A titled group of sidebar navigation actions.
class SldsSidebarNavigationSection {
  /// Creates a titled sidebar navigation group.
  const SldsSidebarNavigationSection({this.title, required this.items});

  /// Optional localized section heading.
  final String? title;

  /// Actions in display order.
  final List<SldsSidebarNavigationItem> items;
}

/// Figma-backed desktop Sidebar Navigation, with expanded and collapsed modes.
class SldsSidebarNavigation extends StatelessWidget {
  /// Creates a Figma-backed Sidebar Navigation.
  const SldsSidebarNavigation({
    super.key,
    required this.type,
    required this.logo,
    required this.sections,
    this.title,
    this.search,
    this.account,
    this.showTooltips = true,
    this.width,
  });

  /// Figma expanded or collapsed layout.
  final SldsSidebarNavigationType type;

  /// Caller-owned logo artwork.
  final Widget logo;

  /// Localized service or organization title for the expanded mode.
  final String? title;

  /// Optional caller-owned search/action control.
  final Widget? search;

  /// Navigation groups.
  final List<SldsSidebarNavigationSection> sections;

  /// Optional caller-owned account footer.
  final Widget? account;

  /// Figma's `Tooltip` boolean. Tooltips apply to collapsed icon-only actions.
  final bool showTooltips;

  /// Optional desktop width override; parents constrain it on small screens.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(
      builder: (context, constraints) {
        final referenceWidth =
            type == SldsSidebarNavigationType.expanded ? 312.0 : 72.0;
        final desired = width ?? referenceWidth;
        final resolved = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        return Semantics(
          container: true,
          child: Container(
            width: resolved,
            padding: EdgeInsets.symmetric(
              horizontal: tokens.dimensions.space16,
              vertical: tokens.dimensions.space24,
            ),
            decoration: BoxDecoration(
              color: tokens.colors.surfaceCard,
              border: Border.all(color: tokens.colors.borderDecorative),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Header(type: type, logo: logo, title: title),
                if (search != null) ...[
                  SizedBox(height: tokens.dimensions.space24),
                  search!,
                ],
                SizedBox(height: tokens.dimensions.space24),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: sections.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: tokens.dimensions.space16),
                    itemBuilder: (_, index) => _Section(
                      type: type,
                      section: sections[index],
                      showTooltips: showTooltips,
                    ),
                  ),
                ),
                if (account != null) ...[
                  SizedBox(height: tokens.dimensions.space16),
                  account!,
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.type, required this.logo, this.title});
  final SldsSidebarNavigationType type;
  final Widget logo;
  final String? title;

  @override
  Widget build(BuildContext context) => type ==
          SldsSidebarNavigationType.collapsed
      ? Center(child: logo)
      : Row(children: [
          logo,
          if (title != null) ...[
            const SizedBox(width: 8),
            Expanded(child: Text(title!, style: context.slds.typography.title1))
          ]
        ]);
}

class _Section extends StatelessWidget {
  const _Section({
    required this.type,
    required this.section,
    required this.showTooltips,
  });
  final SldsSidebarNavigationType type;
  final SldsSidebarNavigationSection section;
  final bool showTooltips;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (type == SldsSidebarNavigationType.expanded && section.title != null)
          Padding(
            padding: EdgeInsets.all(tokens.dimensions.space8),
            child: Text(section.title!, style: tokens.typography.body2),
          ),
        for (final item in section.items) ...[
          _Item(type: type, item: item, showTooltips: showTooltips),
          SizedBox(height: tokens.dimensions.space4),
        ],
      ],
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    required this.type,
    required this.item,
    required this.showTooltips,
  });
  final SldsSidebarNavigationType type;
  final SldsSidebarNavigationItem item;
  final bool showTooltips;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final collapsed = type == SldsSidebarNavigationType.collapsed;
    final action = Semantics(
      button: true,
      selected: item.selected,
      label: item.semanticLabel ?? item.label,
      child: Material(
        color: item.selected
            ? tokens.colors.buttonPrimaryBackground
            : Colors.transparent,
        borderRadius: BorderRadius.circular(tokens.dimensions.radiusMd),
        child: InkWell(
          onTap: item.onPressed,
          borderRadius: BorderRadius.circular(tokens.dimensions.radiusMd),
          child: SizedBox(
            height: 36,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: collapsed ? 0 : tokens.dimensions.space12,
              ),
              child: Row(
                mainAxisAlignment: collapsed
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  SizedBox(
                      width: 36, height: 36, child: Center(child: item.icon)),
                  if (!collapsed) ...[
                    const SizedBox(width: 8),
                    Expanded(
                        child:
                            Text(item.label, style: tokens.typography.body2)),
                    if (item.trailing != null) item.trailing!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return collapsed && showTooltips
        ? Tooltip(message: item.semanticLabel ?? item.label, child: action)
        : action;
  }
}
