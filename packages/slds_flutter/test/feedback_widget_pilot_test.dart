import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
