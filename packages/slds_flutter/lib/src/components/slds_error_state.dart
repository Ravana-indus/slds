import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Figma Error State variants.
enum SldsErrorStateType {
  maintenance,
  pageNotFound,
  pageNotWorking,
  unauthorized
}

/// A localized error-state composition from Figma node `408:3103`.
class SldsErrorState extends StatelessWidget {
  /// Creates an error state.
  const SldsErrorState({
    super.key,
    required this.type,
    required this.illustration,
    required this.title,
    required this.description,
    this.action,
    this.semanticLabel,
  });

  /// Figma error-state type.
  final SldsErrorStateType type;

  /// Caller-provided 216×180 illustration slot.
  final Widget illustration;

  /// Localized title.
  final String title;

  /// Localized supporting description.
  final String description;

  /// Optional navigation/recovery action.
  final Widget? action;

  /// Optional accessible name for the complete state.
  final String? semanticLabel;

  String? get _code => switch (type) {
        SldsErrorStateType.pageNotFound => '404',
        SldsErrorStateType.pageNotWorking => '500',
        SldsErrorStateType.unauthorized => '401',
        SldsErrorStateType.maintenance => null,
      };

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return Semantics(
      label: semanticLabel ?? '$title. $description',
      container: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 393),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 216,
                      height: 180,
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: illustration,
                        ),
                      ),
                    ),
                    if (_code != null)
                      Text(
                        _code!,
                        style: tokens.typography.mobileDisplay1.copyWith(
                          color: tokens.colors.textTertiary,
                        ),
                      ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: tokens.typography.title1.copyWith(
                        color: tokens.colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: tokens.typography.mobileCaption2.copyWith(
                        color: tokens.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (action != null) ...[
                const SizedBox(height: 24),
                Center(child: action),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
