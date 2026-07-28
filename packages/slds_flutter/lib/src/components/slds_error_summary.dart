import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_action_components.dart';

/// A single actionable error entry in [SldsErrorSummary].
class SldsErrorSummaryItem {
  /// Creates an error summary entry.
  const SldsErrorSummaryItem({required this.label, this.onPressed});

  /// Visible, underlined link text, for example "Enter your NIC Number
  /// correctly".
  final String label;

  /// Called when the user activates the link, typically to focus the
  /// offending field.
  final VoidCallback? onPressed;
}

/// Figma-backed error summary card (`543:6335`).
///
/// Lists validation failures as tappable links that jump to their field.
/// The application owns focus routing via [SldsErrorSummaryItem.onPressed].
class SldsErrorSummary extends StatelessWidget {
  /// Creates an error summary.
  const SldsErrorSummary({
    super.key,
    required this.title,
    required this.items,
    this.width,
    this.semanticLabel,
  }) : assert(items.length > 0, 'An error summary needs at least one item.');

  /// Heading, for example "There is a problem".
  final String title;

  /// Ordered list of field errors.
  final List<SldsErrorSummaryItem> items;

  /// Optional fixed layout width. Figma's source instance is 361px wide.
  final double? width;

  /// Overrides the group name exposed to assistive technology.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final colors = tokens.colors;
    final dimensions = tokens.dimensions;

    return LayoutBuilder(builder: (context, constraints) {
      const referenceWidth = 361.0;
      final desired = width ?? referenceWidth;
      final resolvedWidth = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      return Semantics(
        container: true,
        liveRegion: true,
        label: semanticLabel ?? title,
        child: Container(
          width: resolvedWidth,
          padding: EdgeInsets.symmetric(
            horizontal: dimensions.space16,
            vertical: dimensions.space12,
          ),
          decoration: BoxDecoration(
            color: colors.surfacePage,
            border: Border.all(
              color: colors.inputBorderError,
              width: dimensions.emphasizedBorderWidth,
            ),
            borderRadius: BorderRadius.circular(dimensions.radius2xl),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                locale: Localizations.maybeLocaleOf(context),
                style: tokens.typography.title1
                    .copyWith(color: colors.inputLabel),
              ),
              SizedBox(height: dimensions.space8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var index = 0; index < items.length; index++) ...[
                    if (index > 0) SizedBox(height: dimensions.space4),
                    SldsLinkButton(
                      label: items[index].label,
                      onPressed: items[index].onPressed,
                      variant: SldsLinkButtonVariant.destructive,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
