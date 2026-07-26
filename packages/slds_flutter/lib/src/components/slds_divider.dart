import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// The two arrangements supplied by the SLDS Figma Divider component set.
enum SldsDividerVariant { defaultLine, withButton }

/// A responsive, Figma-backed SLDS divider.
///
/// Use [withButton] when the separator exposes a caller-owned progressive
/// action. Its width always follows the available parent constraints.
class SldsDivider extends StatelessWidget {
  const SldsDivider({
    super.key,
    this.variant = SldsDividerVariant.defaultLine,
    this.label = 'Button',
    this.onPressed,
    this.semanticLabel,
  });

  final SldsDividerVariant variant;
  final String label;
  final VoidCallback? onPressed;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    final line = Expanded(
        child: Divider(
            height: 1, thickness: 1, color: tokens.colors.borderDecorative));
    if (variant == SldsDividerVariant.defaultLine) {
      return Semantics(
          label: semanticLabel,
          child: Divider(
              height: 1, thickness: 1, color: tokens.colors.borderDecorative));
    }
    return Semantics(
      label: semanticLabel ?? label,
      child: Row(children: [
        line,
        TextButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.add, size: 16),
          label: Text(label),
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 28),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            foregroundColor: tokens.colors.textPrimary,
            textStyle: tokens.typography.body2,
          ),
        ),
        line,
      ]),
    );
  }
}
