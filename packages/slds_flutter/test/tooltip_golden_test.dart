import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Tooltip keeps the frozen Figma variant geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 298));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: RepaintBoundary(
            key: const Key('figma-tooltip'),
            child: ColoredBox(
              color: const Color(0xfffafafb),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SldsTooltip(
                      title: 'Tooltip Title',
                      description: 'Enter the description text',
                      detail: '1 of 5',
                      actionLabel: 'Action',
                      onAction: () {},
                      variant: SldsTooltipVariant.action,
                    ),
                    const SizedBox(height: 17),
                    const SldsTooltip(
                      title: 'Tooltip Title',
                      description: 'Enter the description text',
                    ),
                    const SizedBox(height: 17),
                    const SldsTooltip(
                        title: 'Title', variant: SldsTooltipVariant.title),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ));
    await expectLater(find.byKey(const Key('figma-tooltip')),
        matchesGoldenFile('goldens/tooltip_matrix.png'));
  });
}
