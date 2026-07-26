import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:slds_flutter/slds_flutter.dart';

void main() {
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
