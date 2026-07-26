import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_button.dart';

/// A success/completion panel matching the SLDS Panel Figma component.
///
/// The desktop Figma composition is 480 by 460dp. This widget preserves that
/// geometry when space permits, while narrowing naturally on small screens.
class SldsPanel extends StatelessWidget {
  /// Creates a completion panel.
  const SldsPanel({
    super.key,
    required this.title,
    required this.message,
    required this.referenceLabel,
    required this.reference,
    required this.actionLabel,
    this.onAction,
    this.icon = Icons.check_circle_outline,
    this.semanticLabel,
  });

  /// Completion heading.
  final String title;

  /// Supporting completion message.
  final String message;

  /// Caption for the reference value.
  final String referenceLabel;

  /// Reference or receipt number.
  final String reference;

  /// Primary action label.
  final String actionLabel;

  /// Invoked when the primary action is activated.
  final VoidCallback? onAction;

  /// Completion icon.
  final IconData icon;

  /// Optional accessible name for the panel.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(builder: (context, constraints) {
      final horizontalPadding = constraints.maxWidth <= 360 ? 16.0 : 32.0;
      return Semantics(
        label: semanticLabel ?? title,
        container: true,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Container(
            constraints: const BoxConstraints(minHeight: 460),
            padding: EdgeInsets.fromLTRB(
                horizontalPadding, 46, horizontalPadding, 32),
            decoration: BoxDecoration(
              color: tokens.colors.surfaceCard,
              borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
              boxShadow: [
                BoxShadow(
                  color: tokens.colors.textPrimary.withAlpha(31),
                  blurRadius: 15,
                  spreadRadius: -3,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Icon(icon, size: 80, color: tokens.colors.success),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: tokens.typography.heading3.copyWith(
                    color: tokens.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: tokens.typography.body2.copyWith(
                    color: tokens.colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: tokens.colors.surfaceHover,
                    border: Border.all(
                      color: tokens.colors.borderDefault,
                      style: BorderStyle.solid,
                    ),
                    borderRadius:
                        BorderRadius.circular(tokens.dimensions.radiusXl),
                  ),
                  child: Column(
                    children: [
                      Text(
                        referenceLabel,
                        style: tokens.typography.caption1.copyWith(
                          color: tokens.colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reference,
                        style: tokens.typography.body1.copyWith(
                          color: tokens.colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: SldsButton.label(
                    label: actionLabel,
                    size: SldsButtonSize.extraLarge,
                    onPressed: onAction,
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
