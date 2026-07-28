import 'package:flutter/material.dart';

import '../theme/slds_theme.dart';
import 'slds_focus.dart';

/// Figma-backed keyboard skip link for bypassing repeated navigation.
class SldsSkipLink extends StatelessWidget {
  /// Creates a Skip Link.
  const SldsSkipLink({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailing,
    this.width,
  });

  /// Localized target label.
  final String label;

  /// Moves keyboard focus to the intended landmark.
  final VoidCallback? onPressed;

  /// Optional caller-owned Figma-approved trailing icon.
  final Widget? trailing;

  /// Optional width; the 264px Figma reference is used by default.
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.slds;
    return LayoutBuilder(
      builder: (context, constraints) {
        final desired = width ?? 264.0;
        final resolved = constraints.hasBoundedWidth
            ? desired.clamp(0.0, constraints.maxWidth).toDouble()
            : desired;
        return FocusableActionDetector(
          enabled: onPressed != null,
          child: Builder(builder: (context) {
            final focused = Focus.of(context).hasFocus;
            return Semantics(
              button: true,
              label: label,
              enabled: onPressed != null,
              child: Container(
                width: resolved,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  border:
                      Border.all(color: tokens.colors.textPrimary, width: 2),
                  borderRadius:
                      BorderRadius.circular(tokens.dimensions.radius3xl),
                  boxShadow: focused ? sldsFocusRing(tokens) : null,
                ),
                child: Material(
                  color: tokens.colors.buttonPrimaryBackground,
                  borderRadius:
                      BorderRadius.circular(tokens.dimensions.radius2xl),
                  child: InkWell(
                    onTap: onPressed,
                    borderRadius:
                        BorderRadius.circular(tokens.dimensions.radius2xl),
                    child: SizedBox(
                      height: 48,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: tokens.dimensions.space16),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                  child: Text(label,
                                      overflow: TextOverflow.ellipsis,
                                      style: tokens.typography.title1)),
                              if (trailing != null) ...[
                                const SizedBox(width: 6),
                                SizedBox.square(
                                  dimension: 20,
                                  child: FittedBox(
                                    fit: BoxFit.contain,
                                    child: trailing!,
                                  ),
                                )
                              ] else
                                const _SldsSkipLinkTrailIcon(),
                            ]),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

/// Figma ArrowSquareRight vector for the default trailing slot.
class _SldsSkipLinkTrailIcon extends StatelessWidget {
  const _SldsSkipLinkTrailIcon();

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size.square(20),
        painter: _SldsSkipLinkTrailPainter(
            IconTheme.of(context).color ?? Colors.white),
      );
}

class _SldsSkipLinkTrailPainter extends CustomPainter {
  const _SldsSkipLinkTrailPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;
    final square = RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.5, 2.5, 15, 15),
      const Radius.circular(1),
    );
    canvas.drawRRect(square, paint);
    canvas.drawLine(const Offset(6, 10), const Offset(14, 10), paint);
    canvas.drawLine(const Offset(10.5, 6.5), const Offset(14, 10), paint);
    canvas.drawLine(const Offset(10.5, 13.5), const Offset(14, 10), paint);
  }

  @override
  bool shouldRepaint(_SldsSkipLinkTrailPainter oldDelegate) =>
      oldDelegate.color != color;
}
