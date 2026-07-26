import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Badge type with its accessible name', (
    tester,
  ) async {
    for (final type in SldsBadgeType.values) {
      await tester.pumpWidget(
        MaterialApp(
          home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(body: SldsBadge(label: type.name, type: type)),
          ),
        ),
      );
      expect(find.text(type.name), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
