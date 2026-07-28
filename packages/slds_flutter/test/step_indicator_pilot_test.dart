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

  testWidgets('locks the live 393px Stepper geometry', (tester) async {
    await tester.binding.setSurfaceSize(const Size(393, 200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: const Scaffold(
          body: SldsStepIndicator(steps: 6, activeSteps: 3),
        ),
      ),
    ));
    final segments = find.descendant(
      of: find.byType(SldsStepIndicator),
      matching: find.byType(Container),
    );
    expect(segments, findsNWidgets(6));
    for (var index = 0; index < 6; index++) {
      expect(tester.getSize(segments.at(index)), const Size(53.5, 6));
    }
  });
}
