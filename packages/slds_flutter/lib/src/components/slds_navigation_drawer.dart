import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_list.dart';
import 'slds_state.dart';

/// Navigation drawer item.
class SldsNavigationDrawerItem {
  /// Creates a navigation drawer item.
  const SldsNavigationDrawerItem({
    required this.label,
    this.description,
    this.icon,
    this.selected = false,
    this.onTap,
  });

  /// Label.
  final String label;

  /// Optional description.
  final String? description;

  /// Optional icon.
  final IconData? icon;

  /// Whether the item is selected.
  final bool selected;

  /// Tap callback.
  final VoidCallback? onTap;
}

/// SLDS navigation drawer inferred from the Navigation and List Figma patterns.
class SldsNavigationDrawer extends StatelessWidget {
  /// Creates an SLDS navigation drawer.
  const SldsNavigationDrawer({
    super.key,
    required this.title,
    required this.items,
    this.footer,
    this.state,
  });

  /// Drawer title.
  final String title;

  /// Drawer items.
  final List<SldsNavigationDrawerItem> items;

  /// Optional footer.
  final Widget? footer;

  /// Optional forced visual state.
  final SldsComponentState? state;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final disabled =
        sldsStateIsDisabled(state ?? SldsComponentState.defaultState);
    return Semantics(
      container: true,
      label: title,
      child: Container(
        width: tokens.dimensions.navigationDrawerWidth,
        padding: EdgeInsets.all(tokens.dimensions.space16),
        decoration: BoxDecoration(
          color: tokens.colors.surfaceCard,
          border: Border(
            right: BorderSide(color: tokens.colors.borderDecorative),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              locale: Localizations.maybeLocaleOf(context),
              style: tokens.typography.title1.copyWith(
                color: disabled
                    ? tokens.colors.disabledForeground
                    : tokens.colors.textPrimary,
              ),
            ),
            SizedBox(height: tokens.dimensions.space16),
            for (final item in items) ...[
              SldsListItem(
                title: item.label,
                description: item.description,
                leading: item.icon == null ? null : Icon(item.icon),
                trailing: item.selected ? const Icon(Icons.check) : null,
                onTap: disabled ? null : item.onTap,
                state: item.selected
                    ? SldsComponentState.active
                    : state ?? SldsComponentState.defaultState,
              ),
              SizedBox(height: tokens.dimensions.space4),
            ],
            if (footer != null) ...[
              const Spacer(),
              footer!,
            ],
          ],
        ),
      ),
    );
  }
}
