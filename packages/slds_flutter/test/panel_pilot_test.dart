import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders the Figma completion panel at a mobile-safe width',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(
          body: SizedBox(
            width: 320,
            child: SldsPanel(
              title: 'Application Complete',
              message: 'Your submission was successful.',
              referenceLabel: 'Your Reference Number',
              reference: 'HDJ2-123F-99XA',
              actionLabel: 'Go to Homepage',
              onAction: () {},
            ),
          ),
        ),
      ),
    ));
    expect(find.text('Application Complete'), findsOneWidget);
    expect(find.text('HDJ2-123F-99XA'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
