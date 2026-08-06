import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

/// Project branding should be a token edit plus standard Material theming,
/// with no component changes and no forced SldsTheme wrapper.
void main() {
  testWidgets('components read tokens from MaterialApp.theme alone',
      (tester) async {
    const brandGold = Color(0xff8d153a);
    final branded = SldsTokenSet.light().copyWith(
      colors: SldsColorTokens.light().copyWith(
        buttonPrimaryBackground: brandGold,
      ),
    );

    await tester.pumpWidget(MaterialApp(
      theme: SldsThemeExtension.materialTheme(branded),
      home: Scaffold(
        body: Center(
          child: SldsButton.label(label: 'Continue', onPressed: () {}),
        ),
      ),
    ));

    // No SldsTheme in the tree — the token set arrives via the theme extension.
    expect(find.byType(SldsTheme), findsNothing);
    final container = tester
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .first;
    expect((container.decoration! as BoxDecoration).color, brandGold);
  });

  testWidgets('an explicit SldsTheme still wins over the theme extension',
      (tester) async {
    const fromExtension = Color(0xff111111);
    const fromWrapper = Color(0xff00ff00);

    await tester.pumpWidget(MaterialApp(
      theme: SldsThemeExtension.materialTheme(
        SldsTokenSet.light().copyWith(
          colors:
              SldsColorTokens.light().copyWith(buttonPrimaryBackground: fromExtension),
        ),
      ),
      home: SldsTheme(
        data: SldsTokenSet.light().copyWith(
          colors:
              SldsColorTokens.light().copyWith(buttonPrimaryBackground: fromWrapper),
        ),
        child: Scaffold(
          body: Center(
            child: SldsButton.label(label: 'Continue', onPressed: () {}),
          ),
        ),
      ),
    ));

    final container = tester
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .first;
    expect((container.decoration! as BoxDecoration).color, fromWrapper);
  });

  testWidgets('falls back to light tokens with no SLDS configuration at all',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SldsButton.label(label: 'Continue', onPressed: () {}),
        ),
      ),
    ));

    final container = tester
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .first;
    expect(
      (container.decoration! as BoxDecoration).color,
      SldsColorTokens.light().buttonPrimaryBackground,
    );
  });

  test('materialTheme derives Material defaults from SLDS tokens', () {
    final tokens = SldsTokenSet.light();
    final theme = SldsThemeExtension.materialTheme(tokens);

    expect(theme.sldsTokens, isNotNull);
    expect(theme.scaffoldBackgroundColor, tokens.colors.surfacePage);
    expect(theme.colorScheme.primary, tokens.colors.buttonPrimaryBackground);
    expect(theme.textSelectionTheme.cursorColor, tokens.colors.textPrimary);
    expect(theme.dividerColor, tokens.colors.borderDecorative);
  });

  test('a whole-palette swap needs no component edits', () {
    final dark = SldsThemeExtension.materialTheme(
      SldsTokenSet.dark(),
      brightness: Brightness.dark,
    );
    expect(dark.sldsTokens!.colors.textPrimary,
        SldsColorTokens.dark().textPrimary);
    expect(dark.scaffoldBackgroundColor, SldsColorTokens.dark().surfacePage);
  });
}
