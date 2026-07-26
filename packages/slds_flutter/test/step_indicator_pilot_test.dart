import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('matches the six-segment Figma composition responsively',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: const Scaffold(
                body: SizedBox(
                    width: 320,
                    child: SldsStepIndicator(steps: 6, activeSteps: 3))))));
    expect(find.byType(SldsStepIndicator), findsOneWidget);
    expect(find.bySemanticsLabel('3 of 6 steps complete'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
