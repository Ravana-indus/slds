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
    this.icon,
  });

  /// Warning copy. It wraps on narrow layouts instead of preserving Figma's
  /// 760dp desktop reference width.
  final String message;

  /// Optional accessible name; defaults to the warning copy.
  final String? semanticLabel;

  /// Optional legacy icon override. Defaults to the Figma WarningCircle asset.
  final IconData? icon;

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
              icon == null
                  ? SldsWarningCircleIcon(color: tokens.colors.error)
                  : Icon(icon, color: tokens.colors.error, size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: tokens.typography.desktopTitle1.copyWith(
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

/// Source-shaped 28px WarningCircle vector used by Warning Text.
class SldsWarningCircleIcon extends StatelessWidget {
  /// Creates a WarningCircle icon using [color].
  const SldsWarningCircleIcon({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size.square(28),
        painter: _SldsWarningCirclePainter(color),
      );
}

class _SldsWarningCirclePainter extends CustomPainter {
  const _SldsWarningCirclePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 28;
    final paint = Paint()..color = color;
    final center = size.center(Offset.zero);
    canvas.drawCircle(center, 11.375 * scale, paint);
    final glyph = Paint()
      ..color = Colors.white
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2 * scale;
    canvas.drawLine(
      Offset(center.dx, center.dy - 5 * scale),
      Offset(center.dx, center.dy + 2 * scale),
      glyph,
    );
    canvas.drawCircle(
        Offset(center.dx, center.dy + 6 * scale), 1.25 * scale, glyph);
  }

  @override
  bool shouldRepaint(_SldsWarningCirclePainter oldDelegate) =>
      oldDelegate.color != color;
}
