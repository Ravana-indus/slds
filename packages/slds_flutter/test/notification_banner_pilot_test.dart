import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma banner variant and performs its actions',
      (tester) async {
    for (final variant in SldsNotificationBannerVariant.values) {
      var actionCalls = 0;
      var dismissCalls = 0;
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SizedBox(
              width: 320,
              child: SldsNotificationBanner(
                message: 'සේවාව යාවත්කාලීන කර ඇත.',
                variant: variant,
                actionLabel: 'View',
                onAction: () => actionCalls++,
                onDismiss: () => dismissCalls++,
              ),
            ),
          ),
        ),
      ));
      await tester.tap(find.text('View'));
      await tester.tap(find.byIcon(Icons.close));
      expect(actionCalls, 1);
      expect(dismissCalls, 1);
      expect(tester.takeException(), isNull);
    }
  });
}
