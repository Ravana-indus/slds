import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Centered loading indicator based on Figma Loading Spinner `459:1328`.
class SldsLoadingSpinner extends StatelessWidget {
  /// Creates a loading spinner.
  const SldsLoadingSpinner({
    super.key,
    required this.label,
    this.semanticLabel,
    this.value,
  });

  /// Localized status text displayed beneath the spinner.
  final String label;

  /// Optional accessible status. Defaults to [label].
  final String? semanticLabel;

  /// Optional determinate progress from 0 to 1.
  final double? value;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? label,
      liveRegion: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 393),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox.square(
                dimension: 72,
                child: CircularProgressIndicator(
                  value: value,
                  strokeWidth: 6,
                  color: tokens.colors.disabledForeground,
                  backgroundColor: tokens.colors.disabledBackground,
                  semanticsLabel: semanticLabel ?? label,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: tokens.typography.body1.copyWith(
                  color: tokens.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
