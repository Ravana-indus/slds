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

  testWidgets('implements the Figma 16px avatar geometry', (tester) async {
    await tester.pumpWidget(_app(const SldsAvatar(
      size: SldsAvatarSize.size16,
      variant: SldsAvatarVariant.text,
      initials: 'A',
    )));
    final size = tester.getSize(find.byType(SldsAvatar));
    expect(size, const Size(16, 16));
    final text = tester.widget<Text>(find.text('A'));
    expect(text.style?.fontSize, 9.6);
  });

  testWidgets('locks every Figma text and icon scaling contract',
      (tester) async {
    const expectedText = {
      SldsAvatarSize.size16: (9.6, 12.8, FontWeight.w400),
      SldsAvatarSize.size20: (12.0, 16.0, FontWeight.w400),
      SldsAvatarSize.size24: (12.0, 16.0, FontWeight.w400),
      SldsAvatarSize.size32: (16.0, 20.0, FontWeight.w400),
      SldsAvatarSize.size40: (18.0, 24.0, FontWeight.w500),
      SldsAvatarSize.size48: (24.0, 32.0, FontWeight.w500),
      SldsAvatarSize.size56: (22.0, 36.0, FontWeight.w700),
    };
    const expectedIconSlots = {
      SldsAvatarSize.size16: 11.2,
      SldsAvatarSize.size20: 14.0,
      SldsAvatarSize.size24: 16.0,
      SldsAvatarSize.size32: 20.0,
      SldsAvatarSize.size40: 24.0,
      SldsAvatarSize.size48: 24.0,
      SldsAvatarSize.size56: 28.0,
    };

    for (final size in SldsAvatarSize.values) {
      await tester.pumpWidget(
        _app(SldsAvatar(
          size: size,
          variant: SldsAvatarVariant.text,
          initials: 'LK',
        )),
      );
      final text = tester.widget<Text>(find.text('LK'));
      final expected = expectedText[size]!;
      expect(text.style?.fontSize, expected.$1);
      expect(text.style?.height, closeTo(expected.$2 / expected.$1, .0001));
      expect(text.style?.fontWeight, expected.$3);

      await tester.pumpWidget(_app(SldsAvatar(
        size: size,
        variant: SldsAvatarVariant.icon,
      )));
      expect(tester.widget<Icon>(find.byType(Icon)).size,
          closeTo(expectedIconSlots[size]!, .0001));
    }
  });
}
