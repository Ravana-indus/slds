import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Icon Button Figma matrix keeps the reference geometry', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(358, 1788));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-icon-button-matrix'),
              child: SizedBox(
                width: 358,
                height: 1788,
                child: ColoredBox(
                  color: const Color(0xfff7f7f7),
                  child: Stack(
                    children: [
                      for (final placement in _placements)
                        Positioned(
                          left: placement.left,
                          top: placement.top,
                          child: SldsIconButton(
                            icon: const ExcludeSemantics(child: _AddIcon()),
                            semanticLabel: 'Add item',
                            onPressed: () {},
                            variant: placement.variant,
                            size: placement.size,
                            visualState: placement.state,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const Key('figma-icon-button-matrix')),
      matchesGoldenFile('goldens/icon_button_matrix.png'),
    );
  });
}

class _Placement {
  const _Placement({
    required this.left,
    required this.top,
    required this.variant,
    required this.size,
    required this.state,
  });

  final double left;
  final double top;
  final SldsButtonVariant variant;
  final SldsButtonSize size;
  final SldsButtonState state;
}

final _placements = [
  for (final sizeLayout in _sizeLayouts)
    for (var stateIndex = 0;
        stateIndex < SldsButtonState.values.length;
        stateIndex++)
      for (var variantIndex = 0;
          variantIndex < SldsButtonVariant.values.length;
          variantIndex++)
        _Placement(
          left: 16.0 + (90.0 * variantIndex),
          top: sizeLayout.start + (sizeLayout.step * stateIndex),
          variant: SldsButtonVariant.values[variantIndex],
          size: sizeLayout.size,
          state: SldsButtonState.values[stateIndex],
        ),
];

class _SizeLayout {
  const _SizeLayout(this.size, this.start, this.step);

  final SldsButtonSize size;
  final double start;
  final double step;
}

const _sizeLayouts = [
  _SizeLayout(SldsButtonSize.extraLarge, 16, 80),
  _SizeLayout(SldsButtonSize.large, 560, 72),
  _SizeLayout(SldsButtonSize.medium, 1056, 60),
  _SizeLayout(SldsButtonSize.small, 1472, 52),
];

class _AddIcon extends StatelessWidget {
  const _AddIcon();

  @override
  Widget build(BuildContext context) {
    final size = IconTheme.of(context).size ?? 20;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _AddIconPainter(IconTheme.of(context).color ?? Colors.black),
      ),
    );
  }
}

class _AddIconPainter extends CustomPainter {
  const _AddIconPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square;
    final center = Offset(size.width / 2, size.height / 2);
    final extent = size.shortestSide * .35;
    canvas
      ..drawLine(Offset(center.dx - extent, center.dy),
          Offset(center.dx + extent, center.dy), paint)
      ..drawLine(Offset(center.dx, center.dy - extent),
          Offset(center.dx, center.dy + extent), paint);
  }

  @override
  bool shouldRepaint(_AddIconPainter oldDelegate) => oldDelegate.color != color;
}
