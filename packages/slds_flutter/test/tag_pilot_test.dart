import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('renders every Figma Tag variant at the source text geometry',
      (tester) async {
    for (final variant in SldsTagVariant.values) {
      await tester.pumpWidget(
        MaterialApp(
          home: SldsTheme(
            data: SldsTokenSet.light(),
            child: Scaffold(body: SldsTag(label: 'Tag', variant: variant)),
          ),
        ),
      );
      final style = tester.widget<Text>(find.text('Tag')).style!;
      expect(style.fontSize, 12);
      expect(style.height, closeTo(16 / 12, .0001));
      final tag = tester.widget<Container>(find.byType(Container));
      expect(tester.getSize(find.byType(Container)).height, 20);
      final color = (tag.decoration! as BoxDecoration).color;
      final tokens = SldsTokenSet.light().colors;
      expect(
        color,
        switch (variant) {
          SldsTagVariant.approved => tokens.tagApproved,
          SldsTagVariant.notice => tokens.tagNotice,
          SldsTagVariant.information => tokens.badgeSubmittedText,
          SldsTagVariant.critical => tokens.buttonDestructiveBackground,
        },
      );
    }
  });

  testWidgets('legacy badge type maps into a Figma Tag variant',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: const Scaffold(
            body: SldsTag(label: 'Tag', type: SldsBadgeType.approved),
          ),
        ),
      ),
    );
    expect(find.text('Tag'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
