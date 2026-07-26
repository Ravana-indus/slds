import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('requires caller-supplied dialog action content and localizes it',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsDialog(
              title: 'Confirm request',
              message: 'තොරතුරු සුරකින්නද?',
              secondaryAction: SldsButton(
                label: 'නවත්වන්න',
                variant: SldsButtonVariant.secondary,
                size: SldsButtonSize.medium,
                onPressed: () {},
              ),
              primaryAction: SldsButton(
                label: 'தொடரவும்',
                size: SldsButtonSize.medium,
                onPressed: () {},
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('තොරතුරු සුරකින්නද?'), findsOneWidget);
    expect(find.text('නවත්වන්න'), findsOneWidget);
    expect(find.text('தொடரவும்'), findsOneWidget);
    expect(find.text('Continue'), findsNothing);
  });
}
