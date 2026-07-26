import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// A localized, independently clearable group in [SldsFilterSideBar].
class SldsFilterSideBarSection {
  /// Creates a sidebar section.
  const SldsFilterSideBarSection({
    required this.label,
    required this.child,
    this.clearLabel,
    this.onClear,
  });

  /// Localized section heading.
  final String label;

  /// Filter control supplied by the application.
  final Widget child;

  /// Localized clear-action label. Omit with [onClear] for sections without it.
  final String? clearLabel;

  /// Clears only this section's controlled value.
  final VoidCallback? onClear;
}

/// Responsive, slot-based filter side bar from Figma `1164:7120`.
///
/// The sidebar intentionally owns only structure. Its calendar, dropdowns,
/// option sets, slider and toggle are supplied as live, controlled children so
/// no English content or screen-specific state becomes locked in the package.
class SldsFilterSideBar extends StatelessWidget {
  /// Creates a filter side bar.
  const SldsFilterSideBar({
    super.key,
    required this.title,
    required this.sections,
    this.width,
  });

  /// Localized sidebar heading.
  final String title;

  /// Sections in Figma visual order.
  final List<SldsFilterSideBarSection> sections;

  /// Optional width; constrained by the parent and 392dp Figma reference.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      const referenceWidth = 392.0;
      final desired = width ?? referenceWidth;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return Material(
        color: tokens.colors.surfaceCard,
        child: SizedBox(
          width: resolved,
          child: Padding(
            padding: EdgeInsets.all(tokens.dimensions.space32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(title, style: tokens.typography.heading4),
                SizedBox(height: tokens.dimensions.space8),
                for (var index = 0; index < sections.length; index++) ...[
                  if (index > 0)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: tokens.dimensions.space20,
                      ),
                      child: Divider(color: tokens.colors.borderDefault),
                    ),
                  _FilterSideBarSection(section: sections[index]),
                ],
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _FilterSideBarSection extends StatelessWidget {
  const _FilterSideBarSection({required this.section});
  final SldsFilterSideBarSection section;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(child: Text(section.label, style: tokens.typography.title1)),
        if (section.onClear != null && section.clearLabel != null)
          TextButton(
            onPressed: section.onClear,
            style: TextButton.styleFrom(
              foregroundColor: tokens.colors.textPrimary,
              minimumSize: const Size(0, 24),
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(section.clearLabel!, style: tokens.typography.body1),
          ),
      ]),
      SizedBox(height: tokens.dimensions.space20),
      section.child,
    ]);
  }
}
