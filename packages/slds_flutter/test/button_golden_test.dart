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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      for (final size in SldsButtonSize.values)
                        Column(
                          children: [
                            for (final state in SldsButtonState.values)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  for (final variant
                                      in SldsButtonVariant.values)
                                    SizedBox(
                                      width: 200,
                                      child: Center(
                                        child: SldsButton.label(
                                          label: 'Button',
                                          onPressed: () {},
                                          variant: variant,
                                          size: size,
                                          visualState: state,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                          ],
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
