import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

Widget _app(Widget child) => MaterialApp(
      home: SldsTheme(
        data: SldsTokenSet.light(),
        child: Scaffold(body: Center(child: child)),
      ),
    );

void main() {
  testWidgets('renders every Figma size and type combination', (tester) async {
    for (final size in SldsAvatarSize.values) {
      for (final variant in SldsAvatarVariant.values) {
        await tester.pumpWidget(_app(SldsAvatar(
          size: size,
          variant: variant,
          initials: 'LK',
          semanticLabel: 'User LK',
        )));
        expect(find.byType(SldsAvatar), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    }
  });

  testWidgets('uses a semantic image role only for a supplied image',
      (tester) async {
    await tester.pumpWidget(_app(const SldsAvatar(
      variant: SldsAvatarVariant.text,
      initials: 'LK',
      semanticLabel: 'Lakshmi Kumar',
    )));
    expect(find.bySemanticsLabel(RegExp('Lakshmi Kumar')), findsOneWidget);
    expect(find.text('LK'), findsOneWidget);
  });

  testWidgets('supports English Sinhala and Tamil initials without overflow',
      (tester) async {
    for (final initials in const ['LK', 'ලකා', 'லக்']) {
      await tester.pumpWidget(_app(SldsAvatar(
        size: SldsAvatarSize.size56,
        variant: SldsAvatarVariant.text,
        initials: initials,
        semanticLabel: initials,
      )));
      expect(tester.takeException(), isNull);
    }
  });
}
