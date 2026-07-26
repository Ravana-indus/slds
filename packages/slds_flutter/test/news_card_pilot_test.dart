import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders both Figma News Card variants without a fixed width',
      (tester) async {
    for (final variant in SldsNewsCardVariant.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 300,
              child: SldsNewsCard(
                title: 'Economic Growth Strategy',
                description:
                    'A long-form localized description for the update.',
                variant: variant,
              ),
            ),
          ),
        ),
      ));
      expect(find.text('Economic Growth Strategy'), findsOneWidget);
      expect(
        find.text('A long-form localized description for the update.'),
        variant == SldsNewsCardVariant.withDescription
            ? findsOneWidget
            : findsNothing,
      );
      expect(tester.takeException(), isNull);
    }
  });
}
