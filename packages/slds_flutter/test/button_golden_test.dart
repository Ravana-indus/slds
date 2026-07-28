import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Button Figma matrix is fixed at the reference dimensions', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 1788));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: RepaintBoundary(
              key: const Key('figma-button-matrix'),
              child: SizedBox(
                width: 800,
                height: 1788,
                child: ColoredBox(
                  color: const Color(0xfff7f7f7),
                  child: Stack(
                    children: [
                      for (final placement in _placements)
                        Positioned(
                          left: placement.left,
                          top: placement.top,
                          child: SldsButton.label(
                            label: 'Button',
                            onPressed: () {},
                            variant: placement.variant,
                            size: placement.size,
                            visualState: placement.state,
                            leading: const ExcludeSemantics(
                              child: SldsButtonCaretIcon(
                                direction: SldsButtonCaretDirection.leading,
                              ),
                            ),
                            trailing: const ExcludeSemantics(
                              child: SldsButtonCaretIcon(
                                direction: SldsButtonCaretDirection.trailing,
                              ),
                            ),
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
      find.byKey(const Key('figma-button-matrix')),
      matchesGoldenFile('goldens/button_matrix.png'),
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
          left: 16.0 + (202.0 * variantIndex),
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
