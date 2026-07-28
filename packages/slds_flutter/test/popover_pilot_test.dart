import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry and text styles for every variant',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 500));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const description =
        'A popover is a small overlay that appears above app content to show additional information or options without interrupting the workflow.';
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SldsPopover(
                  title: 'This is a Popover', description: description),
              const SldsPopover(
                title: 'This is a simple popover',
                variant: SldsPopoverVariant.minimal,
              ),
              SldsPopover(
                title: 'This is an advance popover',
                description: description,
                variant: SldsPopoverVariant.advance,
                secondaryAction: SldsButton.label(
                  label: 'Got it',
                  variant: SldsButtonVariant.secondary,
                  onPressed: () {},
                ),
                primaryAction:
                    SldsButton.label(label: 'Learn More', onPressed: () {}),
              ),
            ],
          ),
        ),
      ),
    ));

    final panels = find.byType(Container).evaluate().where((element) {
      final renderBox = element.renderObject as RenderBox;
      final size = renderBox.size;
      return size.width == 300 || size.width == 167;
    }).toList();
    expect(
        panels.map((element) => (element.renderObject as RenderBox).size),
        containsAll(
            [const Size(300, 108), const Size(167, 42), const Size(300, 164)]));
    final titleStyle =
        tester.widget<Text>(find.text('This is a Popover')).style!;
    expect(titleStyle.fontSize, 16);
    expect(titleStyle.height, closeTo(26 / 16, .0001));
    final minimalStyle =
        tester.widget<Text>(find.text('This is a simple popover')).style!;
    expect(minimalStyle.fontSize, 12);
    expect(minimalStyle.height, closeTo(18 / 12, .0001));
    expect(minimalStyle.letterSpacing, .2);
  });

  testWidgets('renders every Figma popover treatment in a narrow layout',
      (tester) async {
    for (final variant in SldsPopoverVariant.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 240,
              child: SldsPopover(
                title: 'වැදගත් පණිවිඩයක්',
                description: 'අමතර විස්තර මෙහි පෙන්වනු ඇත.',
                variant: variant,
                secondaryAction: SldsButton.label(
                  label: 'හරි',
                  variant: SldsButtonVariant.secondary,
                  onPressed: () {},
                ),
                primaryAction:
                    SldsButton.label(label: 'තව දැනගන්න', onPressed: () {}),
              ),
            ),
          ),
        ),
      ));
      expect(find.text('වැදගත් පණිවිඩයක්'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
