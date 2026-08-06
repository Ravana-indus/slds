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
      child: Align(
        alignment: Alignment.topLeft,
        child: LayoutBuilder(builder: (context, constraints) {
          // 393 is the Figma mobile reference width, not a floor: clamp to the
          // parent so the spinner fits narrower phones.
          const referenceWidth = 393.0;
          final width = constraints.hasBoundedWidth
              ? referenceWidth.clamp(0.0, constraints.maxWidth).toDouble()
              : referenceWidth;
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: width,
              minWidth: width,
              minHeight: MediaQuery.textScalerOf(context).scale(98),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 72,
                    child: CustomPaint(
                      painter:
                          _SldsLoadingMarkPainter(tokens.colors.textSecondary),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: tokens.typography.body1.copyWith(
                      color: tokens.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _SldsLoadingMarkPainter extends CustomPainter {
  const _SldsLoadingMarkPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    final scale = size.width / 32;
    final cx = size.width / 2;
    canvas.drawLine(Offset(cx - 5 * scale, 8 * scale),
        Offset(cx + 2 * scale, 15 * scale), paint);
    canvas.drawLine(Offset(cx - 9 * scale, 21 * scale),
        Offset(cx + scale, 21 * scale), paint);
    canvas.drawLine(Offset(cx - 5 * scale, 34 * scale),
        Offset(cx + 2 * scale, 27 * scale), paint);
  }

  @override
  bool shouldRepaint(_SldsLoadingMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}
