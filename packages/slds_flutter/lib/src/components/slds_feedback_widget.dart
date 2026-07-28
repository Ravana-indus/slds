import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';

/// Two-option page-feedback action from Figma `1117:1619`.
class SldsFeedbackWidget extends StatelessWidget {
  /// Creates an SLDS Feedback Widget.
  const SldsFeedbackWidget({
    super.key,
    required this.question,
    required this.positiveLabel,
    required this.negativeLabel,
    required this.onPositive,
    required this.onNegative,
    this.width,
  });
  final String question;
  final String positiveLabel;
  final String negativeLabel;
  final VoidCallback onPositive;
  final VoidCallback onNegative;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    const referenceWidth = 404.0;
    return LayoutBuilder(builder: (context, constraints) {
      final desired = width ?? referenceWidth;
      final resolved = constraints.hasBoundedWidth
          ? desired.clamp(0.0, constraints.maxWidth).toDouble()
          : desired;
      final stacked = resolved < 220;
      final positive = _FeedbackButton(
          label: positiveLabel, primary: true, onPressed: onPositive);
      final negative = _FeedbackButton(
          label: negativeLabel, primary: false, onPressed: onNegative);
      return Material(
        color: tokens.colors.surfaceCard,
        borderRadius: BorderRadius.circular(tokens.dimensions.radius3xl),
        child: SizedBox(
          width: resolved,
          child: Padding(
            padding: EdgeInsets.all(tokens.dimensions.space16),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    question,
                    style: tokens.typography.desktopTitle1,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: tokens.dimensions.space16),
                  if (stacked) ...[
                    positive,
                    SizedBox(height: tokens.dimensions.space12),
                    negative,
                  ] else
                    SizedBox(
                      height: 36,
                      child: Row(children: [
                        Expanded(child: positive),
                        SizedBox(width: tokens.dimensions.space12),
                        Expanded(child: negative)
                      ]),
                    ),
                ]),
          ),
        ),
      );
    });
  }
}

class _FeedbackButton extends StatelessWidget {
  const _FeedbackButton(
      {required this.label, required this.primary, required this.onPressed});
  final String label;
  final bool primary;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return SizedBox(
      height: tokens.dimensions.buttonHeightMedium,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: primary
              ? tokens.colors.buttonPrimaryLabel
              : tokens.colors.buttonSecondaryLabel,
          backgroundColor: primary
              ? tokens.colors.buttonPrimaryBackground
              : tokens.colors.buttonSecondaryBackground,
          side: primary
              ? BorderSide.none
              : BorderSide(color: tokens.colors.buttonSecondaryBorder),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(tokens.dimensions.radiusXl)),
          padding: EdgeInsets.all(tokens.dimensions.space8),
        ),
        child: Text(label, style: tokens.typography.body1),
      ),
    );
  }
}
