import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks source geometry, typography, and two button slots',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SldsFeedbackWidget(
            question: 'Was this page helpful?',
            positiveLabel: 'Yes',
            negativeLabel: 'No',
            onPositive: () {},
            onNegative: () {},
          ),
        ),
      ),
    ));

    final widget = find.byType(SldsFeedbackWidget);
    expect(tester.getSize(widget), const Size(404, 112));
    final material = find.descendant(
      of: widget,
      matching: find.byType(Material),
    ).first;
    expect(tester.getSize(material), const Size(404, 112));
    final style =
        tester.widget<Text>(find.text('Was this page helpful?')).style!;
    expect(style.fontSize, 18);
    expect(style.height, closeTo(28 / 18, .0001));
    final buttons = find.byType(OutlinedButton);
    expect(buttons, findsNWidgets(2));
    expect(tester.getSize(buttons.first), const Size(180, 36));
    expect(tester.getSize(buttons.last), const Size(180, 36));
  });

  Widget buildWidget({VoidCallback? positive, VoidCallback? negative}) =>
      MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body: SldsFeedbackWidget(
                      question: 'Was this page helpful?',
                      positiveLabel: 'Yes',
                      negativeLabel: 'No',
                      onPositive: positive ?? () {},
                      onNegative: negative ?? () {}))));
  testWidgets('renders Figma feedback actions and invokes both callbacks',
      (tester) async {
    var yes = 0;
    var no = 0;
    await tester
        .pumpWidget(buildWidget(positive: () => yes++, negative: () => no++));
    await tester.tap(find.text('Yes'));
    await tester.tap(find.text('No'));
    expect(yes, 1);
    expect(no, 1);
  });
  testWidgets('stacks response actions without narrow-parent overflow',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(200, 400));
    await tester.pumpWidget(buildWidget());
    expect(tester.takeException(), isNull);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  });
}
