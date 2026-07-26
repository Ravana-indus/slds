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

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? title,
      container: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Container(
          width: double.infinity,
          color: tokens.colors.surfaceCard,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: tokens.colors.borderDefault)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: tokens.typography.heading4.copyWith(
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
                          constraints: const BoxConstraints.tightFor(
                              width: 36, height: 36),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Align(alignment: Alignment.topLeft, child: child),
              ),
              if (footerActions.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(color: tokens.colors.borderDefault)),
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.end,
                    children: footerActions,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
