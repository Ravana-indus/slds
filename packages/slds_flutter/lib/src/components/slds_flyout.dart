import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// The layouts supplied by the Figma Flyout component set `1017:32937`.
///
/// The desktop Flyout and `SldsFlyoutMobile` are separate Figma component
/// sets with different variant axes — desktop offers double, single and basic
/// layouts, mobile offers default, expanded and basic — so they are not two
/// sizes of one component and are not merged behind a device flag.
enum SldsFlyoutType { defaultState, double, single, basic }

/// A caller-owned destination inside a Flyout section.
class SldsFlyoutItem {
  /// Creates a Flyout destination.
  const SldsFlyoutItem({
    required this.title,
    this.description,
    this.icon,
    this.onPressed,
    this.semanticLabel,
  });

  /// Localized destination label.
  final String title;

  /// Optional localized supporting text.
  final String? description;

  /// Caller-owned approved 20dp icon artwork.
  final Widget? icon;

  /// Called when this destination is activated.
  final VoidCallback? onPressed;

  /// Accessible name, defaulting to [title].
  final String? semanticLabel;
}

/// A titled collection of Flyout destinations.
class SldsFlyoutSection {
  /// Creates a Flyout section.
  const SldsFlyoutSection({this.title, required this.items});

  /// Optional localized caption used by the Default and Basic variants.
  final String? title;

  /// Destination actions in display order.
  final List<SldsFlyoutItem> items;
}

/// Figma-backed desktop Flyout.
///
/// The application supplies all content, icon artwork, and Basic-variant
/// background visual. The component preserves the reference geometry when
/// possible but wraps column content inside a narrower parent.
class SldsFlyout extends StatelessWidget {
  /// Creates a Flyout.
  const SldsFlyout({
    super.key,
    required this.type,
    required this.sections,
    this.background,
    this.width,
    this.semanticLabel,
  });

  /// Figma layout property.
  final SldsFlyoutType type;

  /// Caller-owned content groups.
  final List<SldsFlyoutSection> sections;

  /// Optional Figma background artwork or illustration behind the content card.
  final Widget? background;

  /// Optional reference-width override; always constrained by the parent.
  final double? width;

  /// Optional accessible name for the flyout region.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(
      builder: (context, constraints) {
        final referenceWidth = switch (type) {
          SldsFlyoutType.defaultState || SldsFlyoutType.double => 608.0,
          SldsFlyoutType.single => 320.0,
          SldsFlyoutType.basic => 728.0,
        };
        final referenceHeight = switch (type) {
          SldsFlyoutType.defaultState => 566.0,
          SldsFlyoutType.double => 307.0,
          SldsFlyoutType.single => 302.0,
          SldsFlyoutType.basic => 432.0,
        };
        final desired = width ?? referenceWidth;
        final resolved = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        final contentInsetTop = switch (type) {
          SldsFlyoutType.defaultState || SldsFlyoutType.basic => 42.0,
          SldsFlyoutType.double || SldsFlyoutType.single => 40.0,
        };
        final contentInsetBottom = type == SldsFlyoutType.double ? 37.0 : 32.0;
        return Semantics(
          container: true,
          label: semanticLabel,
          child: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: resolved,
              child: SizedBox(
                height: referenceHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (background != null) background!,
                    Positioned(
                      top: contentInsetTop,
                      left: tokens.dimensions.space32,
                      right: tokens.dimensions.space32,
                      bottom: contentInsetBottom,
                      child: _FlyoutCard(type: type, sections: sections),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FlyoutCard extends StatelessWidget {
  const _FlyoutCard({required this.type, required this.sections});

  final SldsFlyoutType type;
  final List<SldsFlyoutSection> sections;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final compact = type == SldsFlyoutType.single;
    final defaultLayout = type == SldsFlyoutType.defaultState;
    return Material(
      color: tokens.colors.surfaceCard,
      borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
      child: Container(
        padding: EdgeInsets.all(
          compact ? tokens.dimensions.space24 : tokens.dimensions.space32,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
          boxShadow: [
            BoxShadow(
              color: tokens.colors.shadowColor.withAlpha(20),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: defaultLayout
            ? _DefaultSections(sections: sections)
            : Wrap(
                spacing: tokens.dimensions.space32,
                runSpacing: tokens.dimensions.space24,
                children: [
                  for (final section in sections)
                    SizedBox(
                      width: compact ? double.infinity : 256,
                      child: _Section(section: section),
                    ),
                ],
              ),
      ),
    );
  }
}

class _DefaultSections extends StatelessWidget {
  const _DefaultSections({required this.sections});
  final List<SldsFlyoutSection> sections;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final heading = sections.firstOrNull?.title;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (heading != null) ...[
          Text(
            heading,
            style: tokens.typography.caption1.copyWith(
              color: tokens.colors.textTertiary,
            ),
          ),
          SizedBox(height: tokens.dimensions.space20),
        ],
        Wrap(
          spacing: tokens.dimensions.space32,
          runSpacing: tokens.dimensions.space24,
          children: [
            for (final section in sections)
              SizedBox(width: 256, child: _Section(section: section)),
          ],
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.section});
  final SldsFlyoutSection section;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (section.title != null) ...[
          Text(section.title!, style: tokens.typography.caption1),
          SizedBox(height: tokens.dimensions.space16),
        ],
        for (var index = 0; index < section.items.length; index++) ...[
          _Item(item: section.items[index]),
          if (index < section.items.length - 1)
            SizedBox(height: tokens.dimensions.space24),
        ],
      ],
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.item});
  final SldsFlyoutItem item;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final content = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (item.icon != null) ...[
          SizedBox(width: 36, height: 36, child: Center(child: item.icon)),
          SizedBox(width: tokens.dimensions.space16),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(item.title, style: tokens.typography.body1),
              if (item.description != null)
                Text(
                  item.description!,
                  style: tokens.typography.body2.copyWith(
                    color: tokens.colors.textSecondary,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
    return Semantics(
      button: true,
      container: true,
      explicitChildNodes: true,
      label: item.semanticLabel ?? item.title,
      child: InkWell(
        onTap: item.onPressed,
        borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: tokens.dimensions.space2),
          child: content,
        ),
      ),
    );
  }
}
