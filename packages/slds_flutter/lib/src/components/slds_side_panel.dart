import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Side Panel layout for contextual application work.
class SldsSidePanel extends StatelessWidget {
  /// Creates a side panel.
  const SldsSidePanel({
    super.key,
    required this.title,
    required this.child,
    this.onClose,
    this.closeSemanticLabel,
    this.footerActions = const [],
    this.semanticLabel,
    this.bodyHeight,
  });

  /// Localized panel heading.
  final String title;

  /// Main panel content.
  final Widget child;

  /// Optional close callback.
  final VoidCallback? onClose;

  /// Localized close-control label.
  final String? closeSemanticLabel;

  /// Caller-owned footer actions, ordered left to right.
  final List<Widget> footerActions;

  /// Optional accessible panel name.
  final String? semanticLabel;

  /// Optional body height. The Figma reference uses 900px; leave null for an
  /// application-sized panel that grows with its content.
  final double? bodyHeight;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      const referenceWidth = 400.0;
      final width = constraints.hasBoundedWidth
          ? referenceWidth.clamp(0.0, constraints.maxWidth).toDouble()
          : referenceWidth;
      return Semantics(
        label: semanticLabel ?? title,
        container: true,
        child: SizedBox(
          width: width,
          child: Container(
            // Figma draws a left edge border where the panel meets the page.
            decoration: BoxDecoration(
              color: tokens.colors.surfaceCard,
              border: Border(
                left: BorderSide(color: tokens.colors.borderDefault),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 76,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: tokens.typography.sidePanelTitle.copyWith(
                              color: tokens.colors.textPrimary,
                            ),
                          ),
                        ),
                        if (onClose != null)
                          Semantics(
                            button: true,
                            label: closeSemanticLabel,
                            child: IconButton(
                              icon: const Icon(Icons.close),
                              iconSize: 20,
                              onPressed: onClose,
                              style: IconButton.styleFrom(
                                minimumSize: const Size(36, 36),
                                maximumSize: const Size(36, 36),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                padding: EdgeInsets.zero,
                              ),
                              constraints: const BoxConstraints.tightFor(
                                  width: 36, height: 36),
                              padding: EdgeInsets.zero,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: bodyHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 20),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: DefaultTextStyle.merge(
                        style: tokens.typography.sidePanelBody.copyWith(
                          color: tokens.colors.textPrimary,
                        ),
                        child: child,
                      ),
                    ),
                  ),
                ),
                if (footerActions.isNotEmpty)
                  SizedBox(
                    height: 76,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 20),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.end,
                        children: footerActions,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
