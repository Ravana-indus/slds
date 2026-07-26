import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('matches ten Figma levels within a narrow parent constraint',
      (tester) async {
    for (var value = 0; value <= 100; value += 10) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 220,
              child: SldsProgressBar(value: value),
            ),
          ),
        ),
      ));
      expect(find.text('$value%'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
