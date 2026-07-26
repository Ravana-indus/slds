import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  test('a brand overrides one semantic color without rebuilding the palette',
      () {
    final base = SldsTokenSet.light();
    final brand = base.copyWith(
      colors: base.colors.copyWith(
        buttonPrimaryBackground: const Color(0xff0057b8),
      ),
    );

    expect(brand.colors.buttonPrimaryBackground, const Color(0xff0057b8));
    expect(brand.colors.inputBorderError, base.colors.inputBorderError);
    expect(brand.colors.tooltipText, base.colors.tooltipText);
  });

  test('an app overrides spacing, typography, and motion independently', () {
    final base = SldsTokenSet.light();
    final custom = base.copyWith(
      dimensions: base.dimensions.copyWith(
        overrides: const {'space24': 28, 'inputWidth': 320},
      ),
      typography: base.typography.copyWith(fontFamily: 'Noto Sans Sinhala'),
      motion:
          base.motion.copyWith(fastDuration: const Duration(milliseconds: 80)),
    );

    expect(custom.dimensions.space24, 28);
    expect(custom.dimensions.inputWidth, 320);
    expect(custom.dimensions.space16, base.dimensions.space16);
    expect(custom.typography.body1.fontFamily, 'Noto Sans Sinhala');
    expect(custom.motion.fast, const Duration(milliseconds: 80));
  });

  testWidgets('a single app-level token override reaches component rendering', (
    tester,
  ) async {
    final base = SldsTokenSet.light();
    final brand = base.copyWith(
      colors: base.colors.copyWith(
        buttonPrimaryBackground: const Color(0xff0057b8),
      ),
    );
    await tester.pumpWidget(MaterialApp(
      home: SldsTheme(
        data: brand,
        child: Scaffold(
          body: SldsButton.label(label: 'Continue', onPressed: () {}),
        ),
      ),
    ));

    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.color, const Color(0xff0057b8));
  });
}
