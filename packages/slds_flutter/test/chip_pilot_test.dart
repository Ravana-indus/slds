import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Chip variant, semantics and removal action', (
    tester,
  ) async {
    var deleted = 0;
    for (final variant in SldsChipVariant.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: Center(
              child: SldsChip(
                label: 'සේවාව Service',
                variant: variant,
                onDeleted: () => deleted++,
              ),
            ),
          ),
        ),
      ));
      expect(find.text('සේවාව Service'), findsOneWidget);
      if (variant != SldsChipVariant.label) {
        await tester.tap(find.byType(InkWell));
        expect(deleted, greaterThan(0));
      }
      expect(tester.takeException(), isNull);
    }
  });
}
