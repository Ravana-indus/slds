import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Service Card state responsively',
      (tester) async {
    for (final state in SldsServiceCardVisualState.values) {
      await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body: SizedBox(
                      width: 320,
                      child: SldsServiceCard(
                          title: 'සේවාව Service',
                          description: 'විස්තර',
                          visualState: state))))));
      expect(find.text('සේවාව Service'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
