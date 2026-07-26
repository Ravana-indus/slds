import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders all Figma Inset variants', (tester) async {
    for (final variant in SldsInsetVariant.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsInset(
                variant: variant,
                child: const Text('සේවා alert'),
              ),
            ),
          ),
        ),
      ));
      expect(find.text('සේවා alert'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
