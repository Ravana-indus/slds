import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Chip variant, semantics and removal action',
      (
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

  testWidgets('supports all four compact Figma combinations', (tester) async {
    for (final variant in SldsChipVariant.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsChip(
              label: 'Label',
              variant: variant,
              compact: true,
              leading: const Icon(Icons.add, size: 72),
              onDeleted: () {},
            ),
          ),
        ),
      ));
      final style = tester.widget<Text>(find.text('Label')).style!;
      expect(style.fontSize, 12);
      expect(style.height, closeTo(16 / 12, .0001));
      expect(tester.getSize(find.byType(Container)).height, 24);
      if (variant == SldsChipVariant.imageLabelRemove ||
          variant == SldsChipVariant.iconLabelRemove) {
        expect(find.byType(FittedBox), findsOneWidget);
      }
    }
  });
}
