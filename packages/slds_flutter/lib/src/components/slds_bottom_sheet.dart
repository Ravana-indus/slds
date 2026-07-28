import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Content layout for the SLDS Figma Bottom Sheet component.
///
/// Present this widget with Flutter's modal-bottom-sheet route or in an
/// application-owned overlay. Its content slot has Figma's 380px minimum
/// reference height and can grow for application content.
class SldsBottomSheet extends StatelessWidget {
  /// Creates a bottom sheet.
  const SldsBottomSheet({
    super.key,
    required this.title,
    required this.child,
    this.onBack,
    this.onClose,
    this.backSemanticLabel,
    this.closeSemanticLabel,
    this.semanticLabel,
  });

  /// Localized heading.
  final String title;

  /// Sheet content slot.
  final Widget child;

  /// Shows and activates the leading back control when supplied.
  final VoidCallback? onBack;

  /// Shows and activates the trailing close control when supplied.
  final VoidCallback? onClose;

  /// Localized accessible name for the back control.
  final String? backSemanticLabel;

  /// Localized accessible name for the close control.
  final String? closeSemanticLabel;

  /// Optional accessible name for the sheet.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? title,
      container: true,
      child: Align(
        alignment: Alignment.topLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 361),
          child: SizedBox(
            height: 480,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
              decoration: BoxDecoration(
                color: tokens.colors.surfaceCard,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(tokens.dimensions.radius4xl),
                ),
                boxShadow: [
                  BoxShadow(
                    color: tokens.colors.textPrimary.withAlpha(31),
                    blurRadius: 15,
                    spreadRadius: -3,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 36,
                        child: Row(
                          children: [
                            _SheetIconButton(
                              icon: Icons.arrow_back,
                              onPressed: onBack,
                              semanticLabel: backSemanticLabel,
                              reserveSpace: true,
                            ),
                            Expanded(
                              child: Text(
                                title,
                                textAlign: TextAlign.center,
                                style: tokens.typography.title1.copyWith(
                                  color: tokens.colors.textPrimary,
                                ),
                              ),
                            ),
                            _SheetIconButton(
                              icon: Icons.close,
                              onPressed: onClose,
                              semanticLabel: closeSemanticLabel,
                              reserveSpace: true,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 380,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: child,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: -17,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: tokens.colors.surfaceHover,
                          borderRadius: BorderRadius.circular(
                              tokens.dimensions.radiusFull),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetIconButton extends StatelessWidget {
  const _SheetIconButton({
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    required this.reserveSpace,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? semanticLabel;
  final bool reserveSpace;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    if (onPressed == null) {
      return reserveSpace
          ? const SizedBox.square(dimension: 36)
          : const SizedBox();
    }
    return SizedBox.square(
      dimension: 36,
      child: Semantics(
        button: true,
        label: semanticLabel,
        child: Material(
          color: tokens.colors.buttonSecondaryBackground,
          borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: tokens.colors.buttonSecondaryBorder),
                borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl),
              ),
              child: Center(
                child: SizedBox.square(
                  dimension: 20,
                  child: Icon(icon, size: 20, color: tokens.colors.textPrimary),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
