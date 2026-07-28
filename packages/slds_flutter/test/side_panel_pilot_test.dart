import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks the source typography and reference panel regions',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsSidePanel(
            title: 'Case Detail Panel',
            bodyHeight: 900,
            onClose: () {},
            footerActions: [
              SldsButton.label(
                label: 'Cancel',
                variant: SldsButtonVariant.secondary,
                onPressed: () {},
              ),
              SldsButton.label(label: 'Save Changes', onPressed: () {}),
            ],
            child: const Text('Source description'),
          ),
        ),
      ),
    ));

    final panel = find.byWidgetPredicate(
      (widget) => widget is SizedBox && widget.width == 400,
    );
    expect(tester.getSize(panel), const Size(400, 1052));
    final titleStyle =
        tester.widget<Text>(find.text('Case Detail Panel')).style!;
    expect(titleStyle.fontSize, 20);
    expect(titleStyle.height, closeTo(32 / 20, .0001));
    expect(titleStyle.fontWeight, FontWeight.w500);
    final descriptionStyle =
        DefaultTextStyle.of(tester.element(find.text('Source description')))
            .style;
    expect(descriptionStyle.fontSize, 16);
    expect(descriptionStyle.height, closeTo(26 / 16, .0001));
    expect(tester.getSize(find.byType(IconButton)), const Size(36, 36));
  });

  testWidgets('renders a responsive Figma side panel with close and actions',
      (tester) async {
    var closeCalls = 0;
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 320,
            child: SldsSidePanel(
              title: 'නඩු විස්තර',
              closeSemanticLabel: 'වසන්න',
              onClose: () => closeCalls++,
              footerActions: [
                SldsButton.label(label: 'සුරකින්න', onPressed: () {}),
              ],
              child: const Text('පැනල අන්තර්ගතය'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.byIcon(Icons.close));
    expect(closeCalls, 1);
    expect(find.text('පැනල අන්තර්ගතය'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
