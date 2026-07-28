import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_flyout.dart';

/// Layouts supplied by the Figma Flyout Mobile component set `1018:33957`.
enum SldsFlyoutMobileType { defaultState, expanded, basic }

/// Figma-backed mobile Flyout.
///
/// [rows] are the top-level navigation actions. When expanded, [sections]
/// supplies the caller-owned product/service content below the active row.
class SldsFlyoutMobile extends StatelessWidget {
  /// Creates a mobile Flyout.
  const SldsFlyoutMobile({
    super.key,
    required this.type,
    required this.rows,
    this.sections = const [],
    this.width,
    this.semanticLabel,
  });

  /// Figma Default, Expanded, or Basic property.
  final SldsFlyoutMobileType type;

  /// Localized top-level navigation actions.
  final List<SldsFlyoutItem> rows;

  /// Caller-owned expanded destinations.
  final List<SldsFlyoutSection> sections;

  /// Optional reference-width override, constrained by the parent.
  final double? width;

  /// Optional accessible region label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      final desired = width ?? 345.0;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      final expanded = type != SldsFlyoutMobileType.defaultState;
      return Semantics(
        container: true,
        label: semanticLabel,
        child: Container(
          width: resolved,
          padding: EdgeInsets.only(
            top: tokens.dimensions.space8,
            bottom: tokens.dimensions.space24,
          ),
          decoration: BoxDecoration(
            color: tokens.colors.surfaceCard,
            borderRadius: BorderRadius.circular(tokens.dimensions.radius2xl),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            for (var index = 0; index < rows.length; index++) ...[
              _Row(item: rows[index], expanded: expanded && index == 0),
              if (expanded && index == 0)
                _ExpandedContent(
                    sections: sections,
                    basic: type == SldsFlyoutMobileType.basic),
            ],
          ]),
        ),
      );
    });
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.item, required this.expanded});
  final SldsFlyoutItem item;
  final bool expanded;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      button: true,
      container: true,
      label: item.semanticLabel ?? item.title,
      child: InkWell(
        onTap: item.onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: tokens.dimensions.space24,
            vertical: tokens.dimensions.space12,
          ),
          child: Row(children: [
            Expanded(
                child:
                    Text(item.title, style: tokens.typography.desktopTitle1)),
            SizedBox(width: 20, height: 20, child: Center(child: item.icon)),
          ]),
        ),
      ),
    );
  }
}

class _ExpandedContent extends StatelessWidget {
  const _ExpandedContent({required this.sections, required this.basic});
  final List<SldsFlyoutSection> sections;
  final bool basic;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        tokens.dimensions.space24,
        tokens.dimensions.space16,
        tokens.dimensions.space24,
        tokens.dimensions.space16,
      ),
      color: basic ? tokens.colors.surfaceHover : tokens.colors.surfaceCard,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final section in sections) ...[
          if (section.title != null)
            Text(section.title!,
                style: tokens.typography.caption1
                    .copyWith(color: tokens.colors.textTertiary)),
          if (section.title != null)
            SizedBox(height: tokens.dimensions.space16),
          for (final item in section.items) ...[
            Semantics(
              button: true,
              container: true,
              label: item.semanticLabel ?? item.title,
              child: InkWell(
                onTap: item.onPressed,
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: tokens.dimensions.space6),
                  child: Row(children: [
                    if (item.icon != null) ...[
                      SizedBox(
                          width: 36,
                          height: 36,
                          child: Center(child: item.icon)),
                      SizedBox(width: tokens.dimensions.space12),
                    ],
                    Expanded(
                        child:
                            Text(item.title, style: tokens.typography.body1)),
                  ]),
                ),
              ),
            ),
            SizedBox(height: tokens.dimensions.space12),
          ],
        ],
      ]),
    );
  }
}
