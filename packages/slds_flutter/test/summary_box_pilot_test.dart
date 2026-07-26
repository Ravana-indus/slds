import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders both Figma Summary Box variants within a phone width',
      (tester) async {
    for (final variant in SldsSummaryBoxVariant.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsSummaryBox(
                title: 'Important Notice',
                message: 'Bring your identification document.',
                variant: variant,
              ),
            ),
          ),
        ),
      ));
      expect(find.text('Important Notice'), findsOneWidget);
      expect(
        find.byIcon(Icons.warning_amber_outlined),
        variant == SldsSummaryBoxVariant.withIcon
            ? findsOneWidget
            : findsNothing,
      );
      expect(tester.takeException(), isNull);
    }
  });
}
