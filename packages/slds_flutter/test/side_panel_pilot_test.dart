import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
