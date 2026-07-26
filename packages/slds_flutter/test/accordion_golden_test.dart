import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('Accordion keeps the frozen Figma component-set geometry',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(432, 268));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: RepaintBoundary(
            key: const Key('figma-accordion'),
            child: ColoredBox(
              color: const Color(0xfff7f7f7),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SldsAccordion(
                      title: 'Accordion Name',
                      child: Text('Content'),
                      visualState: SldsAccordionVisualState.collapsed,
                      onChanged: _noop,
                    ),
                    SizedBox(height: 24),
                    SldsAccordion(
                      title: 'Accordion Name',
                      child: SizedBox(
                        height: 88,
                        child: Text(
                          'Lorem ipsum dolor sit amet consectetur adipiscing elit Ut et massa mi. Aliquam in hendrerit urna.',
                          maxLines: 4,
                          overflow: TextOverflow.clip,
                        ),
                      ),
                      visualState: SldsAccordionVisualState.expanded,
                      onChanged: _noop,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ));
    await expectLater(find.byKey(const Key('figma-accordion')),
        matchesGoldenFile('goldens/accordion.png'));
  });
}

void _noop(bool _) {}
