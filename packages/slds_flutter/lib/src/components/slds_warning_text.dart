import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Compact, inline error warning matching the SLDS Warning Text component.
///
/// Use this for an important, single-line warning in context. Use [SldsInset]
/// or an alert component when the message needs a larger treatment or actions.
class SldsWarningText extends StatelessWidget {
  /// Creates warning text.
  const SldsWarningText({
    super.key,
    required this.message,
    this.semanticLabel,
    this.icon = Icons.error,
  });

  /// Warning copy. It wraps on narrow layouts instead of preserving Figma's
  /// 760dp desktop reference width.
  final String message;

  /// Optional accessible name; defaults to the warning copy.
  final String? semanticLabel;

  /// Warning icon. This defaults to the Figma filled error circle.
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? message,
      liveRegion: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: tokens.colors.error, size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: tokens.typography.title1.copyWith(
                    color: tokens.colors.error,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
