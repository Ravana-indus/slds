import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
  testWidgets('locks each Figma cell size and filled digit typography',
      (tester) async {
    const expected = {
      SldsOtpFieldSize.small: (Size(44, 60), 26.0, 28.0, FontWeight.w500, 0.0),
      SldsOtpFieldSize.medium: (
        Size(48, 68),
        22.0,
        36.0,
        FontWeight.w700,
        -0.5
      ),
      SldsOtpFieldSize.large: (Size(56, 80), 22.0, 36.0, FontWeight.w700, -0.5),
    };
    for (final size in SldsOtpFieldSize.values) {
      await tester.pumpWidget(MaterialApp(
        home: SldsTheme(
          data: SldsTokenSet.light(),
          child: Scaffold(
            body: SldsOtpField(
              size: size,
              visualState: SldsOtpFieldState.filled,
              initialValue: '8',
            ),
          ),
        ),
      ));
      final contract = expected[size]!;
      expect(tester.getSize(find.byType(SldsOtpField)), contract.$1);
      expect(find.text('8'), findsOneWidget);
      final style = tester.widget<TextField>(find.byType(TextField)).style!;
      expect(style.fontSize, contract.$2);
      expect(style.height, closeTo(contract.$3 / contract.$2, .0001));
      expect(style.fontWeight, contract.$4);
      expect(style.letterSpacing, contract.$5);
    }
  });

  testWidgets('renders all Figma OTP sizes and accepts one numeric digit',
      (tester) async {
    for (final size in SldsOtpFieldSize.values) {
      await tester.pumpWidget(MaterialApp(
          home: SldsTheme(
              data: SldsTokenSet.light(),
              child: Scaffold(
                  body:
                      SldsOtpField(size: size, semanticLabel: 'OTP digit')))));
      await tester.enterText(find.byType(TextField), '8');
      expect(find.text('8'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
