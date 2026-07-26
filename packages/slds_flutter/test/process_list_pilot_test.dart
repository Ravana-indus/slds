import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders localized Figma status workflow', (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(
                body: SizedBox(
                    width: 320,
                    child: SldsProcessList(steps: const [
                      SldsProcessStep(
                          title: 'සූදානම්', status: SldsProcessStatus.success),
                      SldsProcessStep(
                          title: 'சமர்ப்பிக்கவும்',
                          status: SldsProcessStatus.pending),
                      SldsProcessStep(
                          title: 'Review', status: SldsProcessStatus.neutral)
                    ]))))));
    expect(find.text('සූදානම්'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
