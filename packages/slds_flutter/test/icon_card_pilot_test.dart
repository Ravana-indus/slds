import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Icon Card variant safely', (tester) async {
    for (final variant in SldsIconCardVariant.values) {
      await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body: SizedBox(
                      width: 320,
                      child: SldsIconCard(
                          title: 'සේවාව Service',
                          description: 'විස්තර',
                          variant: variant,
                          isNew: true))))));
      expect(find.text('සේවාව Service'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
